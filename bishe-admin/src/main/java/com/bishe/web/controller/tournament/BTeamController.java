package com.bishe.web.controller.tournament;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.bishe.common.utils.SecurityUtils;
import com.bishe.common.utils.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.bishe.common.annotation.Anonymous;
import com.bishe.common.annotation.Log;
import com.bishe.common.core.controller.BaseController;
import com.bishe.common.core.domain.AjaxResult;
import com.bishe.common.core.page.TableDataInfo;
import com.bishe.common.enums.BusinessType;
import com.bishe.common.utils.poi.ExcelUtil;
import com.bishe.system.domain.BTeam;
import com.bishe.system.service.IBTeamService;

/**
 * Team Controller
 */
@RestController
@RequestMapping("/tournament/team")
public class BTeamController extends BaseController
{
    @Autowired
    private IBTeamService bTeamService;

    @Autowired
    private com.bishe.system.service.IBFrontUserService bFrontUserService;

    /**
     * Get Team List
     */
    @Anonymous
    @GetMapping("/list")
    public TableDataInfo list(BTeam bTeam)
    {
        startPage();
        List<BTeam> list = bTeamService.selectBTeamList(bTeam);
        return getDataTable(list);
    }

    /**
     * Export Team List
     */
    @PreAuthorize("@ss.hasPermi('b:team:export')")
    @Log(title = "Team", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BTeam bTeam)
    {
        List<BTeam> list = bTeamService.selectBTeamList(bTeam);
        ExcelUtil<BTeam> util = new ExcelUtil<BTeam>(BTeam.class);
        util.exportExcel(response, list, "Team Data");
    }

    /**
     * Get Team Detail
     */
    @Anonymous
    @GetMapping(value = "/{teamId}")
    public AjaxResult getInfo(@PathVariable("teamId") Long teamId)
    {
        return success(bTeamService.selectBTeamById(teamId));
    }

    /**
     * Get Team Members
     */
    @GetMapping("/{teamId}/members")
    public TableDataInfo getTeamMembers(@PathVariable("teamId") Long teamId)
    {
        com.bishe.system.domain.BFrontUser query = new com.bishe.system.domain.BFrontUser();
        query.setTeamId(teamId);
        List<com.bishe.system.domain.BFrontUser> list = bFrontUserService.selectBFrontUserList(query);
        // Clear sensitive info
        for (com.bishe.system.domain.BFrontUser user : list) {
            user.setPassword(null);
        }
        return getDataTable(list);
    }

    /**
     * Join Team via Invite Code
     */
    @Log(title = "Team", businessType = BusinessType.UPDATE)
    @PostMapping("/join")
    public AjaxResult joinTeam(@RequestBody BTeam bTeam)
    {
        String inviteCode = bTeam.getInviteCode();
        if (StringUtils.isEmpty(inviteCode)) {
            return error("邀请码不能为空");
        }

        Long userId = SecurityUtils.getUserId();
        com.bishe.system.domain.BFrontUser user = bFrontUserService.selectBFrontUserById(userId);
        if (user.getTeamId() != null) {
            return error("您已经在一个战队中，请先退出当前战队");
        }

        // Find team by invite code
        BTeam query = new BTeam();
        query.setInviteCode(inviteCode);
        List<BTeam> teams = bTeamService.selectBTeamList(query);

        if (teams.isEmpty()) {
            return error("邀请码无效或战队不存在");
        }

        BTeam team = teams.get(0);
        if (!"1".equals(team.getStatus())) {
            return error("该战队尚未审核通过，无法加入");
        }

        if (team.getMemberCount() != null && team.getMemberCount() >= team.getMaxPlayers()) {
            return error("战队人数已满 (" + team.getMaxPlayers() + "人)");
        }

        user.setTeamId(team.getTeamId());
        user.setIsCaptain("0");
        return toAjax(bFrontUserService.updateBFrontUser(user));
    }

    /**
     * Leave Team
     */
    @Log(title = "Team", businessType = BusinessType.UPDATE)
    @PostMapping("/leave")
    public AjaxResult leaveTeam()
    {
        Long userId = SecurityUtils.getUserId();
        com.bishe.system.domain.BFrontUser user = bFrontUserService.selectBFrontUserById(userId);

        if (user.getTeamId() == null) {
            return error("您尚未加入任何战队");
        }

        if ("1".equals(user.getIsCaptain())) {
            return error("队长无法直接退出战队，请先转让队长或解散战队");
        }

        return toAjax(bFrontUserService.removeUserFromTeam(userId));
    }

    /**
     * Kick Member
     */
    @Log(title = "Team", businessType = BusinessType.UPDATE)
    @PostMapping("/kick/{memberId}")
    public AjaxResult kickMember(@PathVariable("memberId") Long memberId)
    {
        Long userId = SecurityUtils.getUserId();
        com.bishe.system.domain.BFrontUser captain = bFrontUserService.selectBFrontUserById(userId);

        if (captain.getTeamId() == null || !"1".equals(captain.getIsCaptain())) {
            return error("只有队长有权限踢人");
        }

        com.bishe.system.domain.BFrontUser member = bFrontUserService.selectBFrontUserById(memberId);
        if (member == null) {
            return error("成员不存在");
        }

        if (!captain.getTeamId().equals(member.getTeamId())) {
            return error("该成员不在您的战队中");
        }

        if ("1".equals(member.getIsCaptain())) {
            return error("无法踢出自己");
        }

        return toAjax(bFrontUserService.removeUserFromTeam(memberId));
    }

    /**
     * Transfer Captain
     */
    @Log(title = "Team", businessType = BusinessType.UPDATE)
    @PostMapping("/transfer/{memberId}")
    public AjaxResult transferCaptain(@PathVariable("memberId") Long memberId)
    {
        Long userId = SecurityUtils.getUserId();
        com.bishe.system.domain.BFrontUser captain = bFrontUserService.selectBFrontUserById(userId);

        if (captain.getTeamId() == null || !"1".equals(captain.getIsCaptain())) {
            return error("只有队长有权限转让");
        }

        if (userId.equals(memberId)) {
            return error("无法转让给自己");
        }

        com.bishe.system.domain.BFrontUser member = bFrontUserService.selectBFrontUserById(memberId);
        if (member == null) {
            return error("成员不存在");
        }

        if (!captain.getTeamId().equals(member.getTeamId())) {
            return error("该成员不在您的战队中");
        }

        // Logic:
        // 1. Captain becomes member
        captain.setIsCaptain("0");
        bFrontUserService.updateBFrontUser(captain);

        // 2. Member becomes captain
        member.setIsCaptain("1");
        bFrontUserService.updateBFrontUser(member);

        // 3. Update Team table captain_id
        BTeam team = new BTeam();
        team.setTeamId(captain.getTeamId());
        team.setCaptainId(memberId);
        bTeamService.updateBTeam(team);

        return success();
    }

    /**
     * Add Team
     */
    @Log(title = "Team", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@Validated @RequestBody BTeam bTeam)
    {
        Long userId = SecurityUtils.getUserId();
        com.bishe.system.domain.BFrontUser user = bFrontUserService.selectBFrontUserById(userId);

        // 1. Check if user already has a team (Captain of non-rejected team)
        BTeam query = new BTeam();
        query.setCaptainId(userId);
        List<BTeam> myTeams = bTeamService.selectBTeamList(query);
        for (BTeam t : myTeams) {
            if (!"2".equals(t.getStatus())) { // Not Rejected
                return error("您已经创建了一个战队或有待审核的战队，无法重复创建");
            }
        }

        // 2. Check if user is a member of another team
        if (user != null && user.getTeamId() != null) {
            BTeam joinedTeam = bTeamService.selectBTeamById(user.getTeamId());
            // If team exists and is not rejected
            if (joinedTeam != null && !"2".equals(joinedTeam.getStatus())) {
                return error("您已经加入了一个战队，无法创建新战队");
            }
        }

        bTeam.setCaptainId(userId);
        bTeam.setCreateBy(getUsername());
        bTeam.setStatus("0"); // 0=Pending Audit

        if (bTeam.getMaxPlayers() == null) {
            bTeam.setMaxPlayers(5);
        }

        // Generate 10-digit random invite code
        String inviteCode = String.valueOf((long) ((Math.random() * 9 + 1) * 1000000000L));
        bTeam.setInviteCode(inviteCode);

        int rows = bTeamService.insertBTeam(bTeam);

        if (rows > 0 && user != null) {
            // Update user info
            user.setTeamId(bTeam.getTeamId());
            user.setIsCaptain("1");
            bFrontUserService.updateBFrontUser(user);
        }

        return toAjax(rows);
    }

    /**
     * Edit Team
     */
    @Log(title = "Team", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@Validated @RequestBody BTeam bTeam)
    {
        // Permission Check: Admin (has permission) OR Captain (owns team)
        boolean isPermitted = false;
        try {
            if (SecurityUtils.hasPermi("b:team:edit")) {
                isPermitted = true;
            }
        } catch (Exception e) {
            // Ignore if permission check fails (e.g. front user)
        }

        if (!isPermitted) {
            Long userId = SecurityUtils.getUserId();
            if (bTeam.getTeamId() == null) {
                return error("战队ID不能为空");
            }
            BTeam existingTeam = bTeamService.selectBTeamById(bTeam.getTeamId());
            if (existingTeam != null && userId.equals(existingTeam.getCaptainId())) {
                isPermitted = true;
            }
        }

        if (!isPermitted) {
            return error("没有权限修改该战队信息");
        }

        if (bTeam.getMaxPlayers() != null) {
            com.bishe.system.domain.BFrontUser queryUser = new com.bishe.system.domain.BFrontUser();
            queryUser.setTeamId(bTeam.getTeamId());
            List<com.bishe.system.domain.BFrontUser> members = bFrontUserService.selectBFrontUserList(queryUser);
            if (members.size() > bTeam.getMaxPlayers()) {
                return error("最大人数不能小于当前战队人数 (" + members.size() + "人)");
            }
        }
        bTeam.setUpdateBy(getUsername());
        return toAjax(bTeamService.updateBTeam(bTeam));
    }

    /**
     * Delete Team
     */
    @PreAuthorize("@ss.hasPermi('b:team:remove')")
    @Log(title = "Team", businessType = BusinessType.DELETE)
	@DeleteMapping("/{teamIds}")
    public AjaxResult remove(@PathVariable Long[] teamIds)
    {
        return toAjax(bTeamService.deleteBTeamByIds(teamIds));
    }
}
