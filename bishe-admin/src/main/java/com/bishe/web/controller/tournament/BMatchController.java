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
import com.bishe.common.core.page.TableDataInfo;
import com.bishe.common.enums.BusinessType;
import com.bishe.common.utils.poi.ExcelUtil;
import com.bishe.system.domain.BMatch;
import com.bishe.system.service.IBMatchService;

/**
 * Match Controller
 */
@RestController
@RequestMapping("/tournament/match")
public class BMatchController extends BaseController
{
    @Autowired
    private IBMatchService bMatchService;

    /**
     * Get Match List
     */
    @Anonymous
    @GetMapping("/list")
    public TableDataInfo list(BMatch bMatch)
    {
        startPage();
        List<BMatch> list = bMatchService.selectBMatchList(bMatch);
        return getDataTable(list);
    }

    /**
     * Export Match List
     */
    @PreAuthorize("@ss.hasPermi('b:match:export')")
    @Log(title = "Match", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BMatch bMatch)
    {
        List<BMatch> list = bMatchService.selectBMatchList(bMatch);
        ExcelUtil<BMatch> util = new ExcelUtil<BMatch>(BMatch.class);
        util.exportExcel(response, list, "Match Data");
    }

    /**
     * Get My Match List
     */
    @Anonymous
    @GetMapping("/myMatches")
    public TableDataInfo myMatches(BMatch bMatch)
    {
        startPage();
        List<BMatch> list = bMatchService.selectBMatchList(bMatch);
        return getDataTable(list);
    }

    /**
     * Get Match Detail
     */
    @Anonymous
    @GetMapping(value = "/{matchId}")
    public AjaxResult getInfo(@PathVariable("matchId") Long matchId)
    {
        return success(bMatchService.selectBMatchById(matchId));
    }

    /**
     * Update Match Info (BP, Score, etc.)
     */
    @Anonymous
    @PutMapping("/updateInfo")
    public AjaxResult updateInfo(@RequestBody BMatch bMatch)
    {
        return toAjax(bMatchService.updateBMatch(bMatch));
    }

    /**
     * Ban Map
     */
    @Anonymous
    @PostMapping("/banMap")
    public AjaxResult banMap(@RequestBody BMatch bMatch)
    {
        return success(bMatchService.banMap(bMatch.getMatchId(), bMatch.getTeamId(), bMatch.getMapName()));
    }

    /**
     * Generate Bracket
     */
    @PreAuthorize("@ss.hasPermi('b:match:add')")
    @Log(title = "Match", businessType = BusinessType.INSERT)
    @PostMapping("/generate/{tournamentId}")
    public AjaxResult generate(@PathVariable("tournamentId") Long tournamentId)
    {
        bMatchService.generateBracket(tournamentId);
        return success();
    }

    /**
     * Generate Next Round
     */
    @PreAuthorize("@ss.hasPermi('b:match:add')")
    @Log(title = "Match", businessType = BusinessType.INSERT)
    @PostMapping("/generateNext/{tournamentId}")
    public AjaxResult generateNext(@PathVariable("tournamentId") Long tournamentId)
    {
        bMatchService.generateNextRound(tournamentId);
        return success();
    }

    /**
     * Add Match
     */
    @PreAuthorize("@ss.hasPermi('b:match:add')")
    @Log(title = "Match", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@Validated @RequestBody BMatch bMatch)
    {
        bMatch.setCreateBy(getUsername());
        return toAjax(bMatchService.insertBMatch(bMatch));
    }

    /**
     * Edit Match
     */
    @PreAuthorize("@ss.hasPermi('b:match:edit')")
    @Log(title = "Match", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@Validated @RequestBody BMatch bMatch)
    {
        bMatch.setUpdateBy(getUsername());
        return toAjax(bMatchService.updateBMatch(bMatch));
    }

    /**
     * Delete Match
     */
    @PreAuthorize("@ss.hasPermi('b:match:remove')")
    @Log(title = "Match", businessType = BusinessType.DELETE)
	@DeleteMapping("/{matchIds}")
    public AjaxResult remove(@PathVariable Long[] matchIds)
    {
        return toAjax(bMatchService.deleteBMatchByIds(matchIds));
    }
}
