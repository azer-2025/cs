package com.bishe.system.mapper;

import java.util.List;
import com.bishe.system.domain.BMatch;

/**
 * Match Mapper Interface
 */
public interface BMatchMapper 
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
     * Delete Match By ID
     * 
     * @param matchId Match ID
     * @return Result
     */
    public int deleteBMatchById(Long matchId);

    /**
     * Delete Match By IDs
     * 
     * @param matchIds Match IDs
     * @return Result
     */
    public int deleteBMatchByIds(Long[] matchIds);

    /**
     * Delete Match By Tournament ID
     */
    public int deleteBMatchByTournamentId(Long tournamentId);
}
