package com.bishe.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.bishe.common.annotation.Excel;
import com.bishe.common.core.domain.BaseEntity;

/**
 * Enrollment Object b_enrollment
 */
public class BEnrollment extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** Enrollment ID */
    private Long enrollmentId;

    /** Tournament ID */
    @Excel(name = "Tournament ID")
    private Long tournamentId;

    /** Team ID */
    @Excel(name = "Team ID")
    private Long teamId;

    /** Status */
    @Excel(name = "Status", readConverterExp = "0=Pending,1=Approved,2=Rejected")
    private String status;

    /** Enrollment Time */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "Enrollment Time", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date enrollmentTime;

    /** Player IDs (JSON or Comma Separated) */
    private String playerIds;

    public void setPlayerIds(String playerIds) { this.playerIds = playerIds; }
    public String getPlayerIds() { return playerIds; }

    public void setEnrollmentId(Long enrollmentId) 
    {
        this.enrollmentId = enrollmentId;
    }

    public Long getEnrollmentId() 
    {
        return enrollmentId;
    }
    public void setTournamentId(Long tournamentId) 
    {
        this.tournamentId = tournamentId;
    }

    public Long getTournamentId() 
    {
        return tournamentId;
    }
    public void setTeamId(Long teamId) 
    {
        this.teamId = teamId;
    }

    public Long getTeamId() 
    {
        return teamId;
    }
    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }
    public void setEnrollmentTime(Date enrollmentTime) 
    {
        this.enrollmentTime = enrollmentTime;
    }

    public Date getEnrollmentTime() 
    {
        return enrollmentTime;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("enrollmentId", getEnrollmentId())
            .append("tournamentId", getTournamentId())
            .append("teamId", getTeamId())
            .append("status", getStatus())
            .append("enrollmentTime", getEnrollmentTime())
            .append("remark", getRemark())
            .toString();
    }
}
