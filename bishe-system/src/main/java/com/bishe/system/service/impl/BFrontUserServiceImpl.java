package com.bishe.system.service.impl;

import java.util.List;
import com.bishe.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.bishe.system.domain.BFrontUser;
import com.bishe.system.mapper.BFrontUserMapper;
import com.bishe.system.service.IBFrontUserService;
import com.bishe.common.constant.UserConstants;
import com.bishe.common.utils.StringUtils;

/**
 * Front User Service Implementation
 */
@Service
public class BFrontUserServiceImpl implements IBFrontUserService 
{
    @Autowired
    private BFrontUserMapper bFrontUserMapper;

    /**
     * Select Front User By ID
     * 
     * @param userId User ID
     * @return User
     */
    @Override
    public BFrontUser selectBFrontUserById(Long userId)
    {
        return bFrontUserMapper.selectBFrontUserById(userId);
    }

    /**
     * Select Front User List
     * 
     * @param bFrontUser User
     * @return User Collection
     */
    @Override
    public List<BFrontUser> selectBFrontUserList(BFrontUser bFrontUser)
    {
        return bFrontUserMapper.selectBFrontUserList(bFrontUser);
    }

    /**
     * Insert Front User
     * 
     * @param bFrontUser User
     * @return Result
     */
    @Override
    public int insertBFrontUser(BFrontUser bFrontUser)
    {
        bFrontUser.setCreateTime(DateUtils.getNowDate());
        return bFrontUserMapper.insertBFrontUser(bFrontUser);
    }

    /**
     * Update Front User
     * 
     * @param bFrontUser User
     * @return Result
     */
    @Override
    public int updateBFrontUser(BFrontUser bFrontUser)
    {
        bFrontUser.setUpdateTime(DateUtils.getNowDate());
        return bFrontUserMapper.updateBFrontUser(bFrontUser);
    }

    /**
     * Delete Front User By IDs
     * 
     * @param userIds User IDs
     * @return Result
     */
    @Override
    public int deleteBFrontUserByIds(Long[] userIds)
    {
        return bFrontUserMapper.deleteBFrontUserByIds(userIds);
    }

    /**
     * Delete Front User By ID
     * 
     * @param userId User ID
     * @return Result
     */
    @Override
    public int deleteBFrontUserById(Long userId)
    {
        return bFrontUserMapper.deleteBFrontUserById(userId);
    }
    
    @Override
    public boolean checkUsernameUnique(BFrontUser user)
    {
        Long userId = StringUtils.isNull(user.getUserId()) ? -1L : user.getUserId();
        BFrontUser info = bFrontUserMapper.checkUsernameUnique(user.getUsername());
        if (StringUtils.isNotNull(info) && info.getUserId().longValue() != userId.longValue())
        {
            return UserConstants.NOT_UNIQUE;
        }
        return UserConstants.UNIQUE;
    }

    @Override
    public BFrontUser selectBFrontUserByUserName(String username)
    {
        return bFrontUserMapper.checkUsernameUnique(username);
    }

    @Override
    public int removeUserFromTeam(Long userId)
    {
        return bFrontUserMapper.removeUserFromTeam(userId);
    }
}
