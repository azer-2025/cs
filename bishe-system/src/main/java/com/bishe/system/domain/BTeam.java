package com.bishe.system.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.bishe.common.annotation.Excel;
import com.bishe.common.core.domain.BaseEntity;

/**
 * Team Object b_team
 */
public class BTeam extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** Team ID */
    private Long teamId;

    /** Team Name */
    @Excel(name = "Team Name")
    private String teamName;

    /** Captain User ID */
    @Excel(name = "Captain User ID")
    private Long captainId;

    /** Invite Code */
    @Excel(name = "Invite Code")
    private String inviteCode;

    /** Logo URL */
    private String logoUrl;

    /** Description */
    private String description;

    /** Status */
    @Excel(name = "Status", readConverterExp = "0=Pending,1=Approved,2=Rejected")
    private String status;

    /** Max Players */
    private Integer maxPlayers;

    /** Member Count */
    private Long memberCount;

    /** Delete Flag */
    private String delFlag;

    public void setMemberCount(Long memberCount) { this.memberCount = memberCount; }
    public Long getMemberCount() { return memberCount; }

    public void setMaxPlayers(Integer maxPlayers) { this.maxPlayers = maxPlayers; }
    public Integer getMaxPlayers() { return maxPlayers; }

    public void setTeamId(Long teamId) 
    {
        this.teamId = teamId;
    }

    public Long getTeamId() 
    {
        return teamId;
    }
    public void setTeamName(String teamName) 
    {
        this.teamName = teamName;
    }

    public String getTeamName() 
    {
        return teamName;
    }
    public void setCaptainId(Long captainId) 
    {
        this.captainId = captainId;
    }

    public Long getCaptainId() 
    {
        return captainId;
    }
    public void setInviteCode(String inviteCode) 
    {
        this.inviteCode = inviteCode;
    }

    public String getInviteCode() 
    {
        return inviteCode;
    }
    public void setLogoUrl(String logoUrl) 
    {
        this.logoUrl = logoUrl;
    }

    public String getLogoUrl() 
    {
        return logoUrl;
    }
    public void setDescription(String description) 
    {
        this.description = description;
    }

    public String getDescription() 
    {
        return description;
    }
    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }
    public void setDelFlag(String delFlag) 
    {
        this.delFlag = delFlag;
    }

    public String getDelFlag() 
    {
        return delFlag;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("teamId", getTeamId())
            .append("teamName", getTeamName())
            .append("captainId", getCaptainId())
            .append("inviteCode", getInviteCode())
            .append("logoUrl", getLogoUrl())
            .append("description", getDescription())
            .append("status", getStatus())
            .append("maxPlayers", getMaxPlayers())
            .append("delFlag", getDelFlag())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
