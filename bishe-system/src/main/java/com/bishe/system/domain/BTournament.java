package com.bishe.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.bishe.common.annotation.Excel;
import com.bishe.common.core.domain.BaseEntity;

/**
 * Tournament Object b_tournament
 */
public class BTournament extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** Tournament ID */
    private Long tournamentId;

    /** Tournament Name */
    @Excel(name = "Tournament Name")
    private String name;

    /** Description */
    private String description;

    /** Rules */
    private String rules;

    /** Prize Pool */
    @Excel(name = "Prize Pool")
    private String prizePool;

    /** Start Time */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "Start Time", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;

    /** End Time */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "End Time", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date endTime;

    /** Status */
    @Excel(name = "Status", readConverterExp = "0=Draft,1=Registration,2=Ongoing,3=Finished")
    private String status;

    /** Max Teams */
    @Excel(name = "Max Teams")
    private Integer maxTeams;

    /** Map Pool */
    private String mapPool;

    public void setTournamentId(Long tournamentId) 
    {
        this.tournamentId = tournamentId;
    }

    public Long getTournamentId() 
    {
        return tournamentId;
    }
    public void setName(String name) 
    {
        this.name = name;
    }

    public String getName() 
    {
        return name;
    }
    public void setDescription(String description) 
    {
        this.description = description;
    }

    public String getDescription() 
    {
        return description;
    }
    public void setRules(String rules) 
    {
        this.rules = rules;
    }

    public String getRules() 
    {
        return rules;
    }
    public void setPrizePool(String prizePool) 
    {
        this.prizePool = prizePool;
    }

    public String getPrizePool() 
    {
        return prizePool;
    }
    public void setStartTime(Date startTime) 
    {
        this.startTime = startTime;
    }

    public Date getStartTime() 
    {
        return startTime;
    }
    public void setEndTime(Date endTime) 
    {
        this.endTime = endTime;
    }

    public Date getEndTime() 
    {
        return endTime;
    }
    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }
    public void setMaxTeams(Integer maxTeams) 
    {
        this.maxTeams = maxTeams;
    }

    public Integer getMaxTeams() 
    {
        return maxTeams;
    }
    public void setMapPool(String mapPool) 
    {
        this.mapPool = mapPool;
    }

    public String getMapPool() 
    {
        return mapPool;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("tournamentId", getTournamentId())
            .append("name", getName())
            .append("description", getDescription())
            .append("rules", getRules())
            .append("prizePool", getPrizePool())
            .append("startTime", getStartTime())
            .append("endTime", getEndTime())
            .append("status", getStatus())
            .append("maxTeams", getMaxTeams())
            .append("mapPool", getMapPool())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
