package com.bishe.system.mapper;

import java.util.List;
import com.bishe.system.domain.BMapBp;

/**
 * Map BP Record Mapper Interface
 */
public interface BMapBpMapper 
{
    /**
     * Select Map BP Record List
     * 
     * @param bMapBp Map BP Record
     * @return Map BP Record Collection
     */
    public List<BMapBp> selectBMapBpList(BMapBp bMapBp);

    /**
     * Insert Map BP Record
     * 
     * @param bMapBp Map BP Record
     * @return Result
     */
    public int insertBMapBp(BMapBp bMapBp);

    /**
     * Delete Map BP Record By ID
     * 
     * @param bpId BP ID
     * @return Result
     */
    public int deleteBMapBpById(Long bpId);
}
