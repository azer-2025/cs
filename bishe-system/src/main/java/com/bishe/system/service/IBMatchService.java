package com.bishe.system.service;

import java.util.List;
import com.bishe.system.domain.BMatch;

/**
 * Match Service Interface
 */
public interface IBMatchService 
{
    /**
     * Select Match By ID
     * 
     * @param matchId Match ID
     * @return Match
     */
    public BMatch selectBMatchById(Long matchId);

    /**
     * Select Match List
     * 
     * @param bMatch Match
     * @return Match Collection
     */
    public List<BMatch> selectBMatchList(BMatch bMatch);

    /**
     * Insert Match
     * 
     * @param bMatch Match
     * @return Result
     */
    public int insertBMatch(BMatch bMatch);

    /**
     * Update Match
     * 
     * @param bMatch Match
     * @return Result
     */
    public int updateBMatch(BMatch bMatch);

    /**
     * Delete Match By IDs
     * 
     * @param matchIds Match IDs
     * @return Result
     */
    public int deleteBMatchByIds(Long[] matchIds);

    /**
     * Delete Match By ID
     * 
     * @param matchId Match ID
     * @return Result
     */
    public int deleteBMatchById(Long matchId);

    /**
     * Generate Bracket for Tournament
     */
    public void generateBracket(Long tournamentId);

    /**
     * Generate Next Round for Tournament
     */
    public void generateNextRound(Long tournamentId);

    /**
     * Handle Map Ban
     * 
     * @param matchId Match ID
     * @param teamId Team ID performing the ban
     * @param mapName Name of the map to ban
     * @return Updated Match Object
     */
    public BMatch banMap(Long matchId, Long teamId, String mapName);
}
