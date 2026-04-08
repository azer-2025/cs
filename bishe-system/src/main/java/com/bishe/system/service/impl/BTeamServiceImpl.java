package com.bishe.system.service.impl;

import java.util.List;
import com.bishe.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.bishe.system.domain.BFrontUser;
import com.bishe.system.domain.BTeam;
import com.bishe.system.mapper.BTeamMapper;
import com.bishe.system.service.IBFrontUserService;
import com.bishe.system.service.IBTeamService;

/**
 * Team Service Implementation
 */
@Service
public class BTeamServiceImpl implements IBTeamService 
{
    @Autowired
    private BTeamMapper bTeamMapper;

    @Autowired
    private IBFrontUserService bFrontUserService;

    /**
     * Select Team By ID
     * 
     * @param teamId Team ID
     * @return Team
     */
    @Override
    public BTeam selectBTeamById(Long teamId)
    {
        return bTeamMapper.selectBTeamById(teamId);
    }

    /**
     * Select Team List
     * 
     * @param bTeam Team
     * @return Team Collection
     */
    @Override
    public List<BTeam> selectBTeamList(BTeam bTeam)
    {
        return bTeamMapper.selectBTeamList(bTeam);
    }

    /**
     * Insert Team
     * 
     * @param bTeam Team
     * @return Result
     */
    @Override
    public int insertBTeam(BTeam bTeam)
    {
        bTeam.setCreateTime(DateUtils.getNowDate());
        return bTeamMapper.insertBTeam(bTeam);
    }

    /**
     * Update Team
     * 
     * @param bTeam Team
     * @return Result
     */
    @Override
    public int updateBTeam(BTeam bTeam)
    {
        bTeam.setUpdateTime(DateUtils.getNowDate());
        return bTeamMapper.updateBTeam(bTeam);
    }

    /**
     * Delete Team By IDs
     * 
     * @param teamIds Team IDs
     * @return Result
     */
    @Override
    @Transactional
    public int deleteBTeamByIds(Long[] teamIds)
    {
        if (teamIds != null)
        {
            for (Long teamId : teamIds)
            {
                clearTeamMembers(teamId);
            }
        }
        return bTeamMapper.deleteBTeamByIds(teamIds);
    }

    /**
     * Delete Team By ID
     * 
     * @param teamId Team ID
     * @return Result
     */
    @Override
    @Transactional
    public int deleteBTeamById(Long teamId)
    {
        clearTeamMembers(teamId);
        return bTeamMapper.deleteBTeamById(teamId);
    }

    private void clearTeamMembers(Long teamId)
    {
        if (teamId == null)
        {
            return;
        }

        BFrontUser query = new BFrontUser();
        query.setTeamId(teamId);
        List<BFrontUser> members = bFrontUserService.selectBFrontUserList(query);
        for (BFrontUser member : members)
        {
            bFrontUserService.removeUserFromTeam(member.getUserId());
        }
    }
}
