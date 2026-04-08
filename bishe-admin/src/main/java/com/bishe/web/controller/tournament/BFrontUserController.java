package com.bishe.web.controller.tournament;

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
import com.bishe.common.annotation.Anonymous;
import com.bishe.common.annotation.Log;
import com.bishe.common.core.controller.BaseController;
import com.bishe.common.core.domain.AjaxResult;
import com.bishe.common.core.domain.entity.SysUser;
import com.bishe.common.core.domain.model.LoginUser;
import com.bishe.common.core.page.TableDataInfo;
import com.bishe.common.enums.BusinessType;
import com.bishe.common.utils.SecurityUtils;
import com.bishe.common.utils.StringUtils;
import com.bishe.common.utils.poi.ExcelUtil;
import com.bishe.framework.web.service.TokenService;
import com.bishe.system.domain.BFrontUser;
import com.bishe.system.domain.BTeam;
import com.bishe.system.service.IBFrontUserService;
import com.bishe.system.service.IBTeamService;
import java.util.HashSet;

/**
 * Front User Controller
 */
@RestController
@RequestMapping("/tournament/frontuser")
public class BFrontUserController extends BaseController
{
    @Autowired
    private IBFrontUserService bFrontUserService;

    @Autowired
    private TokenService tokenService;

    @Autowired
    private IBTeamService bTeamService;

    /**
     * Front User Login
     */
    @Anonymous
    @PostMapping("/login")
    public AjaxResult login(@RequestBody BFrontUser loginUser)
    {
        AjaxResult ajax = AjaxResult.success();
        BFrontUser user = bFrontUserService.selectBFrontUserByUserName(loginUser.getUsername());
        if (StringUtils.isNotNull(user) && SecurityUtils.matchesPassword(loginUser.getPassword(), user.getPassword()))
        {
            // Create a temporary SysUser to fit into LoginUser structure
            SysUser sysUser = new SysUser();
            sysUser.setUserId(user.getUserId());
            sysUser.setUserName(user.getUsername());
            sysUser.setPassword(user.getPassword());
            
            LoginUser loginUserDetail = new LoginUser(user.getUserId(), 100L, sysUser, new HashSet<>());
            String token = tokenService.createToken(loginUserDetail);
            ajax.put("token", token);
            return ajax;
        }
        return AjaxResult.error("登录失败，用户名或密码错误");
    }

    /**
     * Front User Register
     */
    @Anonymous
    @PostMapping("/register")
    public AjaxResult register(@RequestBody BFrontUser bFrontUser)
    {
        if (!bFrontUserService.checkUsernameUnique(bFrontUser))
        {
            return error("注册失败，用户名已存在");
        }
        bFrontUser.setPassword(SecurityUtils.encryptPassword(bFrontUser.getPassword()));
        return toAjax(bFrontUserService.insertBFrontUser(bFrontUser));
    }

    /**
     * Get Current User Profile
     */
    @GetMapping("/profile")
    public AjaxResult getProfile()
    {
        Long userId = SecurityUtils.getUserId();
        BFrontUser user = bFrontUserService.selectBFrontUserById(userId);
        if (user != null && user.getTeamId() != null)
        {
            BTeam team = bTeamService.selectBTeamById(user.getTeamId());
            if (team == null)
            {
                bFrontUserService.removeUserFromTeam(userId);
                user = bFrontUserService.selectBFrontUserById(userId);
            }
        }
        return success(user);
    }

    /**
     * Update Current User Profile
     */
    @PutMapping("/profile")
    public AjaxResult updateProfile(@RequestBody BFrontUser user)
    {
        Long userId = SecurityUtils.getUserId();
        user.setUserId(userId);
        
        // Prevent updating sensitive fields
        user.setPassword(null); 
        user.setUsername(null); // Username cannot be changed
        user.setIsCaptain(null);
        user.setTeamId(null);
        user.setStatus(null);
        user.setDelFlag(null);
        
        return toAjax(bFrontUserService.updateBFrontUser(user));
    }

    /**
     * Get Front User List
     */
    @PreAuthorize("@ss.hasPermi('b:frontuser:list')")
    @GetMapping("/list")
    public TableDataInfo list(BFrontUser bFrontUser)
    {
        startPage();
        List<BFrontUser> list = bFrontUserService.selectBFrontUserList(bFrontUser);
        return getDataTable(list);
    }

    /**
     * Export Front User List
     */
    @PreAuthorize("@ss.hasPermi('b:frontuser:export')")
    @Log(title = "Front User", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BFrontUser bFrontUser)
    {
        List<BFrontUser> list = bFrontUserService.selectBFrontUserList(bFrontUser);
        ExcelUtil<BFrontUser> util = new ExcelUtil<BFrontUser>(BFrontUser.class);
        util.exportExcel(response, list, "Front User Data");
    }

    /**
     * Get Front User Detail
     */
    @PreAuthorize("@ss.hasPermi('b:frontuser:query')")
    @GetMapping(value = "/{userId}")
    public AjaxResult getInfo(@PathVariable("userId") Long userId)
    {
        return success(bFrontUserService.selectBFrontUserById(userId));
    }

    /**
     * Add Front User
     */
    @PreAuthorize("@ss.hasPermi('b:frontuser:add')")
    @Log(title = "Front User", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@Validated @RequestBody BFrontUser bFrontUser)
    {
        if (!bFrontUserService.checkUsernameUnique(bFrontUser))
        {
            return error("新增用户失败，用户名已存在");
        }
        if (StringUtils.isNotEmpty(bFrontUser.getPassword()))
        {
            bFrontUser.setPassword(SecurityUtils.encryptPassword(bFrontUser.getPassword()));
        }
        bFrontUser.setCreateBy(getUsername());
        return toAjax(bFrontUserService.insertBFrontUser(bFrontUser));
    }

    /**
     * Edit Front User
     */
    @PreAuthorize("@ss.hasPermi('b:frontuser:edit')")
    @Log(title = "Front User", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@Validated @RequestBody BFrontUser bFrontUser)
    {
        if (!bFrontUserService.checkUsernameUnique(bFrontUser))
        {
            return error("修改用户失败，用户名已存在");
        }
        if (StringUtils.isNotEmpty(bFrontUser.getPassword()))
        {
            bFrontUser.setPassword(SecurityUtils.encryptPassword(bFrontUser.getPassword()));
        }
        bFrontUser.setUpdateBy(getUsername());
        return toAjax(bFrontUserService.updateBFrontUser(bFrontUser));
    }

    /**
     * Delete Front User
     */
    @PreAuthorize("@ss.hasPermi('b:frontuser:remove')")
    @Log(title = "Front User", businessType = BusinessType.DELETE)
	@DeleteMapping("/{userIds}")
    public AjaxResult remove(@PathVariable Long[] userIds)
    {
        return toAjax(bFrontUserService.deleteBFrontUserByIds(userIds));
    }
}
