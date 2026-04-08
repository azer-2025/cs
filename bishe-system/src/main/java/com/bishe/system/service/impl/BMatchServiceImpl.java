package com.bishe.system.service.impl;

import java.util.List;
import com.bishe.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.bishe.system.domain.BMatch;
import com.bishe.system.mapper.BMatchMapper;
import com.bishe.system.service.IBMatchService;

import com.bishe.system.domain.BEnrollment;
import com.bishe.system.service.IBEnrollmentService;
import com.bishe.system.mapper.BTournamentMapper;
import com.bishe.system.domain.BTournament;
import com.bishe.system.mapper.SysDictDataMapper;
import com.bishe.common.core.domain.entity.SysDictData;
import com.alibaba.fastjson2.JSON;
import com.alibaba.fastjson2.JSONObject;
import com.alibaba.fastjson2.JSONArray;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Map;
import java.util.HashMap;

/**
 * Match Service Implementation
 */
@Service
public class BMatchServiceImpl implements IBMatchService 
{
    @Autowired
    private BMatchMapper bMatchMapper;

    @Autowired
    private IBEnrollmentService bEnrollmentService;

    @Autowired
    private BTournamentMapper bTournamentMapper;

    @Autowired
    private SysDictDataMapper sysDictDataMapper;

    /**
     * Select Match By ID
     * 
     * @param matchId Match ID
     * @return Match
     */
    @Override
    public BMatch selectBMatchById(Long matchId)
    {
        return bMatchMapper.selectBMatchById(matchId);
    }

    /**
     * Select Match List
     * 
     * @param bMatch Match
     * @return Match Collection
     */
    @Override
    public List<BMatch> selectBMatchList(BMatch bMatch)
    {
        return bMatchMapper.selectBMatchList(bMatch);
    }

    /**
     * Insert Match
     * 
     * @param bMatch Match
     * @return Result
     */
    @Override
    public int insertBMatch(BMatch bMatch)
    {
        bMatch.setCreateTime(DateUtils.getNowDate());
        return bMatchMapper.insertBMatch(bMatch);
    }

    /**
     * Update Match
     * 
     * @param bMatch Match
     * @return Result
     */
    @Override
    public int updateBMatch(BMatch bMatch)
    {
        System.out.println(">>> updateBMatch: ID=" + bMatch.getMatchId() + ", Status=" + bMatch.getStatus());
        bMatch.setUpdateTime(DateUtils.getNowDate());
        int result = bMatchMapper.updateBMatch(bMatch);
        
        // Check if we need to generate next round
        if (result > 0 && "2".equals(bMatch.getStatus())) { // 2 = Finished
            System.out.println(">>> Match finished. Checking next round...");
            // Fetch full match details to get tournamentId and roundName
            BMatch currentMatch = bMatchMapper.selectBMatchById(bMatch.getMatchId());
            if (currentMatch != null) {
                checkAndGenerateNextRound(currentMatch);
            }
        }
        
        return result;
    }

    private void checkAndGenerateNextRound(BMatch currentMatch) {
        System.out.println(">>> checkAndGenerateNextRound: TourID=" + currentMatch.getTournamentId() + ", Round=" + currentMatch.getRoundName());
        BMatch query = new BMatch();
        query.setTournamentId(currentMatch.getTournamentId());
        query.setRoundName(currentMatch.getRoundName());
        List<BMatch> roundMatches = bMatchMapper.selectBMatchList(query);
        
        boolean allFinished = true;
        List<Long> winners = new ArrayList<>();
        
        // Sort matches by ID to ensure consistent pairing order
        Collections.sort(roundMatches, (m1, m2) -> m1.getMatchId().compareTo(m2.getMatchId()));
        
        System.out.println(">>> Found " + roundMatches.size() + " matches in this round.");
        for (BMatch m : roundMatches) {
            System.out.println("   > Match " + m.getMatchId() + " Status=" + m.getStatus() + " Winner=" + m.getWinnerId());
            if (!"2".equals(m.getStatus())) {
                allFinished = false;
                // Don't break immediately if we want to debug all matches, but strictly we can break.
                // Keeping break for performance, but printing log first.
                System.out.println("   > Match " + m.getMatchId() + " is NOT finished. Aborting next round generation.");
                break;
            }
            if (m.getWinnerId() != null) {
                winners.add(m.getWinnerId());
            }
        }
        
        System.out.println(">>> All finished? " + allFinished + ", Winners count: " + winners.size());

        if (allFinished && winners.size() >= 2) {
            String nextRoundName = getRoundNameForSize(winners.size());
            System.out.println(">>> Generating " + nextRoundName);
            
            // Check if next round already exists
            BMatch nextRoundQuery = new BMatch();
            nextRoundQuery.setTournamentId(currentMatch.getTournamentId());
            nextRoundQuery.setRoundName(nextRoundName);
            List<BMatch> nextRoundMatches = bMatchMapper.selectBMatchList(nextRoundQuery);
            
            if (nextRoundMatches.isEmpty()) {
                generateNextRound(currentMatch.getTournamentId(), nextRoundName, winners);
            } else {
                System.out.println(">>> " + nextRoundName + " already exists. Skipping.");
            }
        }
    }

    private String getRoundNameForSize(int numberOfTeams) {
        switch (numberOfTeams) {
            case 32:
                return "三十二分之一决赛";
            case 16:
                return "十六分之一决赛";
            case 8:
                return "四分之一决赛";
            case 4:
                return "半决赛";
            case 2:
                return "决赛";
            default:
                return "Round of " + numberOfTeams;
        }
    }

    private void generateNextRound(Long tournamentId, String nextRoundName, List<Long> winners) {
        for (int i = 0; i < winners.size(); i += 2) {
            BMatch match = new BMatch();
            match.setTournamentId(tournamentId);
            match.setRoundName(nextRoundName);
            match.setStatus("0"); // Scheduled
            match.setTeamAId(winners.get(i));
            
            if (i + 1 < winners.size()) {
                match.setTeamBId(winners.get(i + 1));
            } else {
                // Odd number of teams, last one gets a bye?
                // For now, leave Team B empty (bye)
            }
            match.setCreateTime(DateUtils.getNowDate());
            bMatchMapper.insertBMatch(match);
        }
    }

    private int getRoundRank(String roundName) {
        if ("决赛".equals(roundName)) return 1;
        if ("半决赛".equals(roundName)) return 2;
        if ("四分之一决赛".equals(roundName)) return 3;
        if ("八分之一决赛".equals(roundName)) return 4;
        if ("十六分之一决赛".equals(roundName)) return 5;
        if ("三十二分之一决赛".equals(roundName)) return 6;
        return 99;
    }

    @Override
    public void generateNextRound(Long tournamentId) {
        BMatch query = new BMatch();
        query.setTournamentId(tournamentId);
        List<BMatch> allMatches = bMatchMapper.selectBMatchList(query);
        
        if (allMatches.isEmpty()) {
            throw new RuntimeException("No matches found for this tournament.");
        }
        
        // 1. Identify the latest round based on Rank (smallest rank = deeper in tournament)
        String latestRoundName = null;
        int minRank = 100;
        
        for (BMatch m : allMatches) {
            int rank = getRoundRank(m.getRoundName());
            if (rank < minRank) {
                minRank = rank;
                latestRoundName = m.getRoundName();
            }
        }
        
        if (latestRoundName == null) {
             throw new RuntimeException("Could not determine the latest round.");
        }

        System.out.println(">>> generateNextRound: Latest round is " + latestRoundName + " (Rank " + minRank + ")");

        // 2. Check if this round is finished
            List<BMatch> roundMatches = new ArrayList<>();
            List<Long> winners = new ArrayList<>();
            boolean allFinished = true;
            
            for (BMatch m : allMatches) {
                if (latestRoundName.equals(m.getRoundName())) {
                    System.out.println("   > Checking Match ID: " + m.getMatchId() + ", Status: " + m.getStatus() + ", Winner: " + m.getWinnerId());
                    
                    // Self-healing: If winner is set but status is not finished, fix it.
                    if (m.getWinnerId() != null && !"2".equals(m.getStatus())) {
                        System.out.println("     !!! Fixing inconsistent status for Match " + m.getMatchId() + " !!!");
                        m.setStatus("2");
                        bMatchMapper.updateBMatch(m);
                    }
                    
                    roundMatches.add(m);
                    if (!"2".equals(m.getStatus())) {
                        System.out.println("     !!! Match NOT FINISHED !!!");
                        allFinished = false;
                    }
                    if (m.getWinnerId() != null) {
                        winners.add(m.getWinnerId());
                    }
                }
            }
            
            // Sort matches by ID
            Collections.sort(roundMatches, (m1, m2) -> m1.getMatchId().compareTo(m2.getMatchId()));
            // Re-collect winners in order of matches (top to bottom bracket)
            winners.clear();
            for (BMatch m : roundMatches) {
                 if (m.getWinnerId() != null) winners.add(m.getWinnerId());
            }
    
            if (!allFinished) {
                throw new RuntimeException("Current round (" + latestRoundName + ") is not fully finished.");
            }
            
            if (winners.size() < 2) {
                if (winners.size() == 1) {
                    BTournament tournament = bTournamentMapper.selectBTournamentById(tournamentId);
                    if (tournament != null) {
                        tournament.setStatus("3");
                        tournament.setEndTime(DateUtils.getNowDate());
                        bTournamentMapper.updateBTournament(tournament);
                    }
                    return;
                }
                throw new RuntimeException("Not enough winners to generate next round.");
            }
            
            String nextRoundName = getRoundNameForSize(winners.size());
            
            // Check if next round already exists (double check)
            for (BMatch m : allMatches) {
                if (nextRoundName.equals(m.getRoundName())) {
                     throw new RuntimeException("Next round (" + nextRoundName + ") already exists.");
                }
            }
            
            generateNextRound(tournamentId, nextRoundName, winners);
        }
    /**
     * Delete Match By IDs
     * 
     * @param matchIds Match IDs
     * @return Result
     */
    @Override
    public int deleteBMatchByIds(Long[] matchIds)
    {
        return bMatchMapper.deleteBMatchByIds(matchIds);
    }

    /**
     * Delete Match By ID
     * 
     * @param matchId Match ID
     * @return Result
     */
    @Override
    public int deleteBMatchById(Long matchId)
    {
        return bMatchMapper.deleteBMatchById(matchId);
    }

    @Override
    public void generateBracket(Long tournamentId) {
        // Check tournament status
        BTournament tournament = bTournamentMapper.selectBTournamentById(tournamentId);
        if (tournament == null) {
            throw new RuntimeException("赛事不存在");
        }
        
        String status = tournament.getStatus();
        if ("3".equals(status)) {
            throw new RuntimeException("赛事已结束，无法重新生成对阵");
        }
        if ("0".equals(status)) {
            throw new RuntimeException("赛事草稿状态无法生成对阵，请先发布赛事");
        }
        // Only allow 1 (Registration) and 2 (In Progress)
        if (!"1".equals(status) && !"2".equals(status)) {
            throw new RuntimeException("当前赛事状态不支持生成对阵");
        }

        // Clear existing matches
        bMatchMapper.deleteBMatchByTournamentId(tournamentId);

        // 1. Get all enrollments (Pending or Approved)
        BEnrollment query = new BEnrollment();
        query.setTournamentId(tournamentId);
        List<BEnrollment> enrollments = bEnrollmentService.selectBEnrollmentList(query);
        
        if (enrollments.isEmpty()) {
            throw new RuntimeException("没有找到报名战队，无法生成对阵");
        }
        
        // Validate team count (Power of 2: 4, 8, 16, 32)
        int size = enrollments.size();
        if (size != 4 && size != 8 && size != 16 && size != 32) {
             throw new RuntimeException("参赛队伍数量必须为 4, 8, 16, 32 支！当前数量：" + size);
        }

        // 2. Shuffle
        List<BEnrollment> shuffled = new ArrayList<>(enrollments);
        Collections.shuffle(shuffled);

        // 3. Create Matches (Round 1)
        String roundName = getRoundNameForSize(shuffled.size());
        
        for (int i = 0; i < shuffled.size(); i += 2) {
            BMatch match = new BMatch();
            match.setTournamentId(tournamentId);
            match.setRoundName(roundName);
            match.setStatus("0"); // Scheduled
            match.setTeamAId(shuffled.get(i).getTeamId());
            
            if (i + 1 < shuffled.size()) {
                match.setTeamBId(shuffled.get(i + 1).getTeamId());
            } else {
                // Bye round - auto win? Or just empty opponent.
                // match.setWinnerId(match.getTeamAId());
                // match.setStatus("2"); // Finished
                // Let's keep it scheduled but empty B
            }
            bMatchMapper.insertBMatch(match);
        }
    }

    @Override
    public BMatch banMap(Long matchId, Long teamId, String mapName) {
        System.out.println(">>> banMap called: matchId=" + matchId + ", teamId=" + teamId + ", mapName=" + mapName);
        BMatch match = bMatchMapper.selectBMatchById(matchId);
        if (match == null) {
            throw new RuntimeException("Match not found");
        }

        if (!"0".equals(match.getStatus()) && !"1".equals(match.getStatus())) {
             throw new RuntimeException("Match is not active");
        }

        // Initialize BP State if null
        JSONObject bpState;
        if (match.getBpState() == null || match.getBpState().isEmpty()) {
            System.out.println(">>> Initializing new BP State");
            bpState = new JSONObject();
            bpState.put("banned", new JSONArray());
            // Team A starts
            bpState.put("currentTurn", match.getTeamAId());
        } else {
            System.out.println(">>> Parsing existing BP State: " + match.getBpState());
            bpState = JSON.parseObject(match.getBpState());
        }

        // Validate Turn
        Long currentTurn = bpState.getLong("currentTurn");
        System.out.println(">>> Current Turn: " + currentTurn + ", Request Team: " + teamId);
        if (!teamId.equals(currentTurn)) {
            throw new RuntimeException("Not your turn!");
        }

        // Validate Map
        JSONArray banned = bpState.getJSONArray("banned");
        if (banned == null) {
            banned = new JSONArray();
        }
        if (banned.contains(mapName)) {
            throw new RuntimeException("Map already banned!");
        }

        // Add Ban
        banned.add(mapName);
        bpState.put("banned", banned);
        System.out.println(">>> New Banned List: " + banned.toString());

        // Switch Turn
        if (teamId.equals(match.getTeamAId())) {
            bpState.put("currentTurn", match.getTeamBId());
        } else {
            bpState.put("currentTurn", match.getTeamAId());
        }

        // Check if finished
        // Fetch pool from tournament
        BTournament tournament = bTournamentMapper.selectBTournamentById(match.getTournamentId());
        List<String> poolNames = new ArrayList<>();
        
        if (tournament != null && tournament.getMapPool() != null && !tournament.getMapPool().isEmpty()) {
            String[] poolIds = tournament.getMapPool().split(",");
            // Fetch dictionary to resolve IDs to Names
            SysDictData dictQuery = new SysDictData();
            dictQuery.setDictType("b_map_pool");
            List<SysDictData> dictList = sysDictDataMapper.selectDictDataList(dictQuery);
            Map<String, String> dictMap = new HashMap<>();
            for (SysDictData d : dictList) {
                dictMap.put(String.valueOf(d.getDictCode()), d.getDictValue());
            }
            
            for (String id : poolIds) {
                String trimmedId = id.trim();
                String resolvedName = dictMap.get(trimmedId);
                // If resolved, use name. If not (legacy data?), use ID as fallback.
                poolNames.add(resolvedName != null ? resolvedName : trimmedId);
            }
        } else {
             // Fallback
             poolNames.add("Mirage");
             poolNames.add("Inferno");
             poolNames.add("Overpass");
             poolNames.add("Nuke");
             poolNames.add("Vertigo");
             poolNames.add("Ancient");
             poolNames.add("Dust2");
        }
        
        // Count valid bans (bans that are in the pool)
        int validBans = 0;
        for (Object bannedMap : banned) {
            String b = (String) bannedMap;
            for (String p : poolNames) {
                if (p.equals(b)) {
                    validBans++;
                    break;
                }
            }
        }

        if (validBans >= poolNames.size() - 1) {
            // Find remaining map
            for (String m : poolNames) {
                if (!banned.contains(m)) {
                    match.setMapName(m);
                    match.setStatus("1"); // In Progress
                    // Clear turn to indicate finished
                    bpState.put("currentTurn", null);
                    break;
                }
            }
        }

        String newState = bpState.toJSONString();
        System.out.println(">>> Saving new BP State: " + newState);
        match.setBpState(newState);
        bMatchMapper.updateBMatch(match);
        
        return match;
    }
}
