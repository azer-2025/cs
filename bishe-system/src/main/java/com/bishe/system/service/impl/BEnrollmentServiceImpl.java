package com.bishe.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.bishe.system.domain.BEnrollment;
import com.bishe.system.mapper.BEnrollmentMapper;
import com.bishe.system.service.IBEnrollmentService;

/**
 * Enrollment Service Implementation
 */
@Service
public class BEnrollmentServiceImpl implements IBEnrollmentService 
{
    @Autowired
    private BEnrollmentMapper bEnrollmentMapper;

    /**
     * Select Enrollment By ID
     * 
     * @param enrollmentId Enrollment ID
     * @return Enrollment
     */
    @Override
    public BEnrollment selectBEnrollmentById(Long enrollmentId)
    {
        return bEnrollmentMapper.selectBEnrollmentById(enrollmentId);
    }

    /**
     * Select Enrollment List
     * 
     * @param bEnrollment Enrollment
     * @return Enrollment Collection
     */
    @Override
    public List<BEnrollment> selectBEnrollmentList(BEnrollment bEnrollment)
    {
        return bEnrollmentMapper.selectBEnrollmentList(bEnrollment);
    }

    /**
     * Insert Enrollment
     * 
     * @param bEnrollment Enrollment
     * @return Result
     */
    @Override
    public int insertBEnrollment(BEnrollment bEnrollment)
    {
        return bEnrollmentMapper.insertBEnrollment(bEnrollment);
    }

    /**
     * Update Enrollment
     * 
     * @param bEnrollment Enrollment
     * @return Result
     */
    @Override
    public int updateBEnrollment(BEnrollment bEnrollment)
    {
        return bEnrollmentMapper.updateBEnrollment(bEnrollment);
    }

    /**
     * Delete Enrollment By IDs
     * 
     * @param enrollmentIds Enrollment IDs
     * @return Result
     */
    @Override
    public int deleteBEnrollmentByIds(Long[] enrollmentIds)
    {
        return bEnrollmentMapper.deleteBEnrollmentByIds(enrollmentIds);
    }

    /**
     * Delete Enrollment By ID
     * 
     * @param enrollmentId Enrollment ID
     * @return Result
     */
    @Override
    public int deleteBEnrollmentById(Long enrollmentId)
    {
        return bEnrollmentMapper.deleteBEnrollmentById(enrollmentId);
    }
}
