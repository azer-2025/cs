package com.bishe.system.service;

import java.util.List;
import com.bishe.system.domain.BEnrollment;

/**
 * Enrollment Service Interface
 */
public interface IBEnrollmentService 
{
    /**
     * Select Enrollment By ID
     * 
     * @param enrollmentId Enrollment ID
     * @return Enrollment
     */
    public BEnrollment selectBEnrollmentById(Long enrollmentId);

    /**
     * Select Enrollment List
     * 
     * @param bEnrollment Enrollment
     * @return Enrollment Collection
     */
    public List<BEnrollment> selectBEnrollmentList(BEnrollment bEnrollment);

    /**
     * Insert Enrollment
     * 
     * @param bEnrollment Enrollment
     * @return Result
     */
    public int insertBEnrollment(BEnrollment bEnrollment);

    /**
     * Update Enrollment
     * 
     * @param bEnrollment Enrollment
     * @return Result
     */
    public int updateBEnrollment(BEnrollment bEnrollment);

    /**
     * Delete Enrollment By IDs
     * 
     * @param enrollmentIds Enrollment IDs
     * @return Result
     */
    public int deleteBEnrollmentByIds(Long[] enrollmentIds);

    /**
     * Delete Enrollment By ID
     * 
     * @param enrollmentId Enrollment ID
     * @return Result
     */
    public int deleteBEnrollmentById(Long enrollmentId);
}
