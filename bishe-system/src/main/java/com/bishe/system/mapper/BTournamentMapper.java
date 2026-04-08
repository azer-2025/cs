package com.bishe.system.mapper;

import java.util.List;
import com.bishe.system.domain.BTournament;

/**
 * Tournament Mapper Interface
 */
public interface BTournamentMapper 
{
    /**
     * Select Tournament By ID
     * 
     * @param tournamentId Tournament ID
     * @return Tournament
     */
    public BTournament selectBTournamentById(Long tournamentId);

    /**
     * Select Tournament List
     * 
     * @param bTournament Tournament
     * @return Tournament Collection
     */
    public List<BTournament> selectBTournamentList(BTournament bTournament);

    /**
     * Insert Tournament
     * 
     * @param bTournament Tournament
     * @return Result
     */
    public int insertBTournament(BTournament bTournament);

    /**
     * Update Tournament
     * 
     * @param bTournament Tournament
     * @return Result
     */
    public int updateBTournament(BTournament bTournament);

    /**
     * Delete Tournament By ID
     * 
     * @param tournamentId Tournament ID
     * @return Result
     */
    public int deleteBTournamentById(Long tournamentId);

    /**
     * Delete Tournament By IDs
     * 
     * @param tournamentIds Tournament IDs
     * @return Result
     */
    public int deleteBTournamentByIds(Long[] tournamentIds);
}
