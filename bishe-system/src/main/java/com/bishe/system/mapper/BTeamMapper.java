package com.bishe.system.mapper;

import java.util.List;
import com.bishe.system.domain.BTeam;

/**
 * Team Mapper Interface
 */
public interface BTeamMapper 
{
    /**
     * Select Team By ID
     * 
     * @param teamId Team ID
     * @return Team
     */
    public BTeam selectBTeamById(Long teamId);

    /**
     * Select Team List
     * 
     * @param bTeam Team
     * @return Team Collection
     */
    public List<BTeam> selectBTeamList(BTeam bTeam);

    /**
     * Insert Team
     * 
     * @param bTeam Team
     * @return Result
     */
    public int insertBTeam(BTeam bTeam);

    /**
     * Update Team
     * 
     * @param bTeam Team
     * @return Result
     */
    public int updateBTeam(BTeam bTeam);

    /**
     * Delete Team By ID
     * 
     * @param teamId Team ID
     * @return Result
     */
    public int deleteBTeamById(Long teamId);

    /**
     * Delete Team By IDs
     * 
     * @param teamIds Team IDs
     * @return Result
     */
    public int deleteBTeamByIds(Long[] teamIds);
}
