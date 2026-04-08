package com.bishe.web.controller.tournament;

import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletResponse;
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
import com.bishe.common.annotation.Log;
import com.bishe.common.core.controller.BaseController;
import com.bishe.common.core.domain.AjaxResult;
import com.bishe.common.core.page.TableDataInfo;
import com.bishe.common.enums.BusinessType;
import com.bishe.common.utils.SecurityUtils;
import com.bishe.common.utils.StringUtils;
import com.bishe.common.utils.poi.ExcelUtil;
import com.bishe.system.domain.BEnrollment;
import com.bishe.system.domain.BFrontUser;
import com.bishe.system.domain.BTeam;
import com.bishe.system.service.IBEnrollmentService;
import com.bishe.system.service.IBFrontUserService;
import com.bishe.system.service.IBTeamService;

/**
 * Enrollment Controller
 */
@RestController
@RequestMapping("/tournament/enrollment")
public class BEnrollmentController extends BaseController
{
    @Autowired
    private IBEnrollmentService bEnrollmentService;

    @Autowired
    private IBFrontUserService bFrontUserService;

    @Autowired
    private IBTeamService bTeamService;

    /**
     * Get Enrollment List
     */
    @PreAuthorize("@ss.hasPermi('b:enrollment:list')")
    @GetMapping("/list")
    public TableDataInfo list(BEnrollment bEnrollment)
    {
        startPage();
        List<BEnrollment> list = bEnrollmentService.selectBEnrollmentList(bEnrollment);
        return getDataTable(list);
    }

    /**
     * Export Enrollment List
     */
    @PreAuthorize("@ss.hasPermi('b:enrollment:export')")
    @Log(title = "Enrollment", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BEnrollment bEnrollment)
    {
        List<BEnrollment> list = bEnrollmentService.selectBEnrollmentList(bEnrollment);
        ExcelUtil<BEnrollment> util = new ExcelUtil<BEnrollment>(BEnrollment.class);
        util.exportExcel(response, list, "Enrollment Data");
    }

    /**
     * Get Enrollment Detail
     */
    @PreAuthorize("@ss.hasPermi('b:enrollment:query')")
    @GetMapping(value = "/{enrollmentId}")
    public AjaxResult getInfo(@PathVariable("enrollmentId") Long enrollmentId)
    {
        return success(bEnrollmentService.selectBEnrollmentById(enrollmentId));
    }

    /**
     * Add Enrollment
     */
    // @PreAuthorize("@ss.hasPermi('b:enrollment:add')") // Allow front user to call if logged in
    @Log(title = "Enrollment", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@Validated @RequestBody BEnrollment bEnrollment)
    {
        Long userId = SecurityUtils.getUserId();
        BFrontUser user = bFrontUserService.selectBFrontUserById(userId);
        
        if (user == null) {
            return error("用户不存在");
        }

        // 1. Check if user is captain
        if (!"1".equals(user.getIsCaptain())) {
            return error("只有战队队长才能报名");
        }
        
        // 2. Check team
        Long teamId = user.getTeamId();
        if (teamId == null) {
            return error("您还没有加入战队");
        }
        BTeam team = bTeamService.selectBTeamById(teamId);
        if (team == null) {
            return error("战队不存在");
        }
        
        // 3. Check player count in request (playerIds is JSON string of IDs)
        String playerIds = bEnrollment.getPlayerIds();
        if (StringUtils.isEmpty(playerIds)) {
            return error("请选择参赛队员");
        }
        // Simple check: split by comma if it's a CSV string, or just check length if JSON array
        // Assuming frontend sends comma separated IDs "1,2,3,4,5"
        String[] ids = playerIds.split(",");
        if (ids.length != 5) {
            return error("必须选择5名队员参赛");
        }

        // 4. Check if already enrolled for this tournament
        BEnrollment query = new BEnrollment();
        query.setTournamentId(bEnrollment.getTournamentId());
        query.setTeamId(teamId);
        List<BEnrollment> existing = bEnrollmentService.selectBEnrollmentList(query);
        if (existing.size() > 0) {
             return error("您的战队已经报名过该赛事");
        }

        bEnrollment.setTeamId(teamId);
        bEnrollment.setEnrollmentTime(new Date());
        bEnrollment.setStatus("0"); // Pending
        
        return toAjax(bEnrollmentService.insertBEnrollment(bEnrollment));
    }

    /**
     * Edit Enrollment
     */
    @PreAuthorize("@ss.hasPermi('b:enrollment:edit')")
    @Log(title = "Enrollment", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@Validated @RequestBody BEnrollment bEnrollment)
    {
        return toAjax(bEnrollmentService.updateBEnrollment(bEnrollment));
    }

    /**
     * Delete Enrollment
     */
    @PreAuthorize("@ss.hasPermi('b:enrollment:remove')")
    @Log(title = "Enrollment", businessType = BusinessType.DELETE)
	@DeleteMapping("/{enrollmentIds}")
    public AjaxResult remove(@PathVariable Long[] enrollmentIds)
    {
        return toAjax(bEnrollmentService.deleteBEnrollmentByIds(enrollmentIds));
    }
}
