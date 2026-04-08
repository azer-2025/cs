package com.bishe.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.bishe.common.annotation.Excel;
import com.bishe.common.core.domain.BaseEntity;

/**
 * Match Object b_match
 */
public class BMatch extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** Match ID */
    private Long matchId;

    /** Tournament ID */
    @Excel(name = "Tournament ID")
    private Long tournamentId;

    /** Team A ID */
    @Excel(name = "Team A ID")
    private Long teamAId;

    /** Team B ID */
    @Excel(name = "Team B ID")
    private Long teamBId;

    /** Score A */
    @Excel(name = "Score A")
    private Integer scoreA;

    /** Score B */
    @Excel(name = "Score B")
    private Integer scoreB;

    /** Winner Team ID */
    @Excel(name = "Winner Team ID")
    private Long winnerId;

    /** Match Time */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "Match Time", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date matchTime;

    /** Status */
    @Excel(name = "Status", readConverterExp = "0=Scheduled,1=InProgress,2=Finished,3=Dispute")
    private String status;

    /** Round Name */
    @Excel(name = "Round Name")
    private String roundName;

    /** Map Name */
    @Excel(name = "Map Name")
    private String mapName;

    /** BP State (JSON) */
    @Excel(name = "BP State")
    private String bpState;

    /** Proof URL */
    @Excel(name = "Proof URL")
    private String proofUrl;

    /** Team ID for filtering (not in DB) */
    private Long teamId;

    /** Team A Name */
    @Excel(name = "Team A Name")
    private String teamAName;

    /** Team B Name */
    @Excel(name = "Team B Name")
    private String teamBName;

    /** Tournament Name */
    @Excel(name = "Tournament Name")
    private String tournamentName;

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

    public String getTeamAName()
    {
        return teamAName;
    }

    public void setTeamAName(String teamAName)
    {
        this.teamAName = teamAName;
    }

    public String getTeamBName()
    {
        return teamBName;
    }

    public void setTeamBName(String teamBName)
    {
        this.teamBName = teamBName;
    }

    public String getTournamentName()
    {
        return tournamentName;
    }

    public void setTournamentName(String tournamentName)
    {
        this.tournamentName = tournamentName;
    }
    public void setTournamentId(Long tournamentId) 
    {
        this.tournamentId = tournamentId;
    }

    public Long getTournamentId() 
    {
        return tournamentId;
    }
    public void setTeamAId(Long teamAId) 
    {
        this.teamAId = teamAId;
    }

    public Long getTeamAId() 
    {
        return teamAId;
    }
    public void setTeamBId(Long teamBId) 
    {
        this.teamBId = teamBId;
    }

    public Long getTeamBId() 
    {
        return teamBId;
    }
    public void setScoreA(Integer scoreA) 
    {
        this.scoreA = scoreA;
    }

    public Integer getScoreA() 
    {
        return scoreA;
    }
    public void setScoreB(Integer scoreB) 
    {
        this.scoreB = scoreB;
    }

    public Integer getScoreB() 
    {
        return scoreB;
    }
    public void setWinnerId(Long winnerId) 
    {
        this.winnerId = winnerId;
    }

    public Long getWinnerId() 
    {
        return winnerId;
    }
    public void setMatchTime(Date matchTime) 
    {
        this.matchTime = matchTime;
    }

    public Date getMatchTime() 
    {
        return matchTime;
    }
    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }
    public void setRoundName(String roundName) 
    {
        this.roundName = roundName;
    }

    public String getRoundName() 
    {
        return roundName;
    }
    public void setMapName(String mapName) 
    {
        this.mapName = mapName;
    }

    public String getMapName() 
    {
        return mapName;
    }

    public void setBpState(String bpState) 
    {
        this.bpState = bpState;
    }

    public String getBpState() 
    {
        return bpState;
    }

    public void setProofUrl(String proofUrl) 
    {
        this.proofUrl = proofUrl;
    }

    public String getProofUrl() 
    {
        return proofUrl;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("matchId", getMatchId())
            .append("tournamentId", getTournamentId())
            .append("teamAId", getTeamAId())
            .append("teamBId", getTeamBId())
            .append("scoreA", getScoreA())
            .append("scoreB", getScoreB())
            .append("winnerId", getWinnerId())
            .append("matchTime", getMatchTime())
            .append("status", getStatus())
            .append("roundName", getRoundName())
            .append("mapName", getMapName())
            .append("proofUrl", getProofUrl())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
