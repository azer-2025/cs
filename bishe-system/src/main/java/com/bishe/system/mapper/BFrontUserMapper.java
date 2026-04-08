package com.bishe.system.mapper;

import java.util.List;
import com.bishe.system.domain.BFrontUser;

/**
 * Front User Mapper Interface
 */
public interface BFrontUserMapper 
{
    /**
     * Select Front User By ID
     * 
     * @param userId User ID
     * @return User
     */
    public BFrontUser selectBFrontUserById(Long userId);

    /**
     * Select Front User List
     * 
     * @param bFrontUser User
     * @return User Collection
     */
    public List<BFrontUser> selectBFrontUserList(BFrontUser bFrontUser);

    /**
     * Insert Front User
     * 
     * @param bFrontUser User
     * @return Result
     */
    public int insertBFrontUser(BFrontUser bFrontUser);

    /**
     * Update Front User
     * 
     * @param bFrontUser User
     * @return Result
     */
    public int updateBFrontUser(BFrontUser bFrontUser);

    /**
     * Delete Front User By ID
     * 
     * @param userId User ID
     * @return Result
     */
    public int deleteBFrontUserById(Long userId);

    /**
     * Delete Front User By IDs
     * 
     * @param userIds User IDs
     * @return Result
     */
    public int deleteBFrontUserByIds(Long[] userIds);
    
    /**
     * Check username unique
     */
    public BFrontUser checkUsernameUnique(String username);

    /**
     * Remove User From Team (Set team_id to null)
     */
    public int removeUserFromTeam(Long userId);
}
