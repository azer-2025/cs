package com.bishe.system.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.bishe.common.annotation.Excel;
import com.bishe.common.core.domain.BaseEntity;

/**
 * Front User Object b_front_user
 */
public class BFrontUser extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** User ID */
    private Long userId;

    /** Username */
    @Excel(name = "Username")
    private String username;

    /** Password */
    private String password;

    /** Real Name */
    @Excel(name = "Real Name")
    private String realName;

    /** Steam ID */
    @Excel(name = "Steam ID")
    private String steamId;

    /** Team ID */
    @Excel(name = "Team ID")
    private Long teamId;

    /** Is Captain */
    @Excel(name = "Is Captain", readConverterExp = "0=No,1=Yes")
    private String isCaptain;

    /** Email */
    @Excel(name = "Email")
    private String email;

    /** Phone */
    @Excel(name = "Phone")
    private String phonenumber;

    /** Avatar */
    private String avatar;

    /** Status */
    @Excel(name = "Status", readConverterExp = "0=Normal,1=Ban")
    private String status;

    /** Delete Flag */
    private String delFlag;

    public void setUserId(Long userId) 
    {
        this.userId = userId;
    }

    public Long getUserId() 
    {
        return userId;
    }
    public void setUsername(String username) 
    {
        this.username = username;
    }

    public String getUsername() 
    {
        return username;
    }
    public void setPassword(String password) 
    {
        this.password = password;
    }

    public String getPassword() 
    {
        return password;
    }
    public void setRealName(String realName) 
    {
        this.realName = realName;
    }

    public String getRealName() 
    {
        return realName;
    }
    public void setSteamId(String steamId) 
    {
        this.steamId = steamId;
    }

    public String getSteamId() 
    {
        return steamId;
    }
    public void setTeamId(Long teamId) 
    {
        this.teamId = teamId;
    }

    public Long getTeamId() 
    {
        return teamId;
    }
    public void setIsCaptain(String isCaptain) 
    {
        this.isCaptain = isCaptain;
    }

    public String getIsCaptain() 
    {
        return isCaptain;
    }
    public void setEmail(String email) 
    {
        this.email = email;
    }

    public String getEmail() 
    {
        return email;
    }
    public void setPhonenumber(String phonenumber) 
    {
        this.phonenumber = phonenumber;
    }

    public String getPhonenumber() 
    {
        return phonenumber;
    }
    public void setAvatar(String avatar) 
    {
        this.avatar = avatar;
    }

    public String getAvatar() 
    {
        return avatar;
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
            .append("userId", getUserId())
            .append("username", getUsername())
            .append("password", getPassword())
            .append("realName", getRealName())
            .append("steamId", getSteamId())
            .append("teamId", getTeamId())
            .append("isCaptain", getIsCaptain())
            .append("email", getEmail())
            .append("phonenumber", getPhonenumber())
            .append("avatar", getAvatar())
            .append("status", getStatus())
            .append("delFlag", getDelFlag())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}
