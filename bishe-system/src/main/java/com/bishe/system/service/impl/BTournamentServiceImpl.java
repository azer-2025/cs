package com.bishe.system.service.impl;

import java.util.List;
import com.bishe.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.bishe.system.domain.BTournament;
import com.bishe.system.mapper.BTournamentMapper;
import com.bishe.system.service.IBTournamentService;

/**
 * Tournament Service Implementation
 */
@Service
public class BTournamentServiceImpl implements IBTournamentService 
{
    @Autowired
    private BTournamentMapper bTournamentMapper;

    /**
     * Select Tournament By ID
     * 
     * @param tournamentId Tournament ID
     * @return Tournament
     */
    @Override
    public BTournament selectBTournamentById(Long tournamentId)
    {
        return bTournamentMapper.selectBTournamentById(tournamentId);
    }

    /**
     * Select Tournament List
     * 
     * @param bTournament Tournament
     * @return Tournament Collection
     */
    @Override
    public List<BTournament> selectBTournamentList(BTournament bTournament)
    {
        return bTournamentMapper.selectBTournamentList(bTournament);
    }

    /**
     * Insert Tournament
     * 
     * @param bTournament Tournament
     * @return Result
     */
    @Override
    public int insertBTournament(BTournament bTournament)
    {
        bTournament.setCreateTime(DateUtils.getNowDate());
        return bTournamentMapper.insertBTournament(bTournament);
    }

    /**
     * Update Tournament
     * 
     * @param bTournament Tournament
     * @return Result
     */
    @Override
    public int updateBTournament(BTournament bTournament)
    {
        bTournament.setUpdateTime(DateUtils.getNowDate());
        return bTournamentMapper.updateBTournament(bTournament);
    }

    /**
     * Delete Tournament By IDs
     * 
     * @param tournamentIds Tournament IDs
     * @return Result
     */
    @Override
    public int deleteBTournamentByIds(Long[] tournamentIds)
    {
        return bTournamentMapper.deleteBTournamentByIds(tournamentIds);
    }

    /**
     * Delete Tournament By ID
     * 
     * @param tournamentId Tournament ID
     * @return Result
     */
    @Override
    public int deleteBTournamentById(Long tournamentId)
    {
        return bTournamentMapper.deleteBTournamentById(tournamentId);
    }
}
