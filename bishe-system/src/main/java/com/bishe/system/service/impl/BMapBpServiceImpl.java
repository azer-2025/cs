package com.bishe.system.service.impl;

import java.util.List;
import com.bishe.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.bishe.system.domain.BMapBp;
import com.bishe.system.mapper.BMapBpMapper;
import com.bishe.system.service.IBMapBpService;

/**
 * Map BP Record Service Implementation
 */
@Service
public class BMapBpServiceImpl implements IBMapBpService 
{
    @Autowired
    private BMapBpMapper bMapBpMapper;

    /**
     * Select Map BP Record List
     * 
     * @param bMapBp Map BP Record
     * @return Map BP Record Collection
     */
    @Override
    public List<BMapBp> selectBMapBpList(BMapBp bMapBp)
    {
        return bMapBpMapper.selectBMapBpList(bMapBp);
    }

    /**
     * Insert Map BP Record
     * 
     * @param bMapBp Map BP Record
     * @return Result
     */
    @Override
    public int insertBMapBp(BMapBp bMapBp)
    {
        bMapBp.setCreateTime(DateUtils.getNowDate());
        return bMapBpMapper.insertBMapBp(bMapBp);
    }

    /**
     * Delete Map BP Record By ID
     * 
     * @param bpId BP ID
     * @return Result
     */
    @Override
    public int deleteBMapBpById(Long bpId)
    {
        return bMapBpMapper.deleteBMapBpById(bpId);
    }
}
