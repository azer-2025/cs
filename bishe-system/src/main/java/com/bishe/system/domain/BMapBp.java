package com.bishe.system.domain;

import java.io.Serializable;
import java.util.Date;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.bishe.common.annotation.Excel;

/**
 * Map BP Record Object b_map_bp
 */
public class BMapBp implements Serializable
{
    private static final long serialVersionUID = 1L;

    /** BP ID */
    private Long bpId;

    /** Match ID */
    @Excel(name = "Match ID")
    private Long matchId;

    /** Team ID */
    @Excel(name = "Team ID")
    private Long teamId;

    /** Map Name */
    @Excel(name = "Map Name")
    private String mapName;

    /** Action (0:Ban 1:Pick) */
    @Excel(name = "Action", readConverterExp = "0=Ban,1=Pick")
    private String actionType;

    /** Order */
    @Excel(name = "Order")
    private Integer actionOrder;

    /** Created Time */
    @Excel(name = "Created Time", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;

    public void setBpId(Long bpId) 
    {
        this.bpId = bpId;
    }

    public Long getBpId() 
    {
        return bpId;
    }
    public void setMatchId(Long matchId) 
    {
        this.matchId = matchId;
    }

    public Long getMatchId() 
    {
        return matchId;
    }
    public void setTeamId(Long teamId) 
    {
        this.teamId = teamId;
    }

    public Long getTeamId() 
    {
        return teamId;
    }
    public void setMapName(String mapName) 
    {
        this.mapName = mapName;
    }

    public String getMapName() 
    {
        return mapName;
    }
    public void setActionType(String actionType) 
    {
        this.actionType = actionType;
    }

    public String getActionType() 
    {
        return actionType;
    }
    public void setActionOrder(Integer actionOrder) 
    {
        this.actionOrder = actionOrder;
    }

    public Integer getActionOrder() 
    {
        return actionOrder;
    }
    public void setCreateTime(Date createTime) 
    {
        this.createTime = createTime;
    }

    public Date getCreateTime() 
    {
        return createTime;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("bpId", getBpId())
            .append("matchId", getMatchId())
            .append("teamId", getTeamId())
            .append("mapName", getMapName())
            .append("actionType", getActionType())
            .append("actionOrder", getActionOrder())
            .append("createTime", getCreateTime())
            .toString();
    }
}
