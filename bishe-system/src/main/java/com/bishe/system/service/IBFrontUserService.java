package com.bishe.system.service;

import java.util.List;
import com.bishe.system.domain.BFrontUser;

/**
 * Front User Service Interface
 */
public interface IBFrontUserService 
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
     * Delete Front User By IDs
     * 
     * @param userIds User IDs
     * @return Result
     */
    public int deleteBFrontUserByIds(Long[] userIds);

    /**
     * Delete Front User By ID
     * 
     * @param userId User ID
     * @return Result
     */
    public int deleteBFrontUserById(Long userId);
    
    /**
     * Check username unique
     */
    public boolean checkUsernameUnique(BFrontUser user);

    /**
     * Select Front User By Username
     * 
     * @param username Username
     * @return User
     */
    public BFrontUser selectBFrontUserByUserName(String username);

    /**
     * Remove User From Team
     */
    public int removeUserFromTeam(Long userId);
}
