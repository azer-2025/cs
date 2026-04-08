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
import com.bishe.system.domain.BTournament;
import com.bishe.system.service.IBTournamentService;

/**
 * Tournament Controller
 */
@RestController
@RequestMapping("/tournament/list")
public class BTournamentController extends BaseController
{
    @Autowired
    private IBTournamentService bTournamentService;

    /**
     * Get Tournament List
     */
    @Anonymous
    @GetMapping("/list")
    public TableDataInfo list(BTournament bTournament)
    {
        startPage();
        List<BTournament> list = bTournamentService.selectBTournamentList(bTournament);
        return getDataTable(list);
    }

    /**
     * Export Tournament List
     */
    @PreAuthorize("@ss.hasPermi('b:tournament:export')")
    @Log(title = "Tournament", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BTournament bTournament)
    {
        List<BTournament> list = bTournamentService.selectBTournamentList(bTournament);
        ExcelUtil<BTournament> util = new ExcelUtil<BTournament>(BTournament.class);
        util.exportExcel(response, list, "Tournament Data");
    }

    /**
     * Get Tournament Detail
     */
    @Anonymous
    @GetMapping(value = "/{tournamentId}")
    public AjaxResult getInfo(@PathVariable("tournamentId") Long tournamentId)
    {
        return success(bTournamentService.selectBTournamentById(tournamentId));
    }

    /**
     * Add Tournament
     */
    @PreAuthorize("@ss.hasPermi('b:tournament:add')")
    @Log(title = "Tournament", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@Validated @RequestBody BTournament bTournament)
    {
        bTournament.setCreateBy(getUsername());
        return toAjax(bTournamentService.insertBTournament(bTournament));
    }

    /**
     * Edit Tournament
     */
    @PreAuthorize("@ss.hasPermi('b:tournament:edit')")
    @Log(title = "Tournament", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@Validated @RequestBody BTournament bTournament)
    {
        bTournament.setUpdateBy(getUsername());
        return toAjax(bTournamentService.updateBTournament(bTournament));
    }

    /**
     * Delete Tournament
     */
    @PreAuthorize("@ss.hasPermi('b:tournament:remove')")
    @Log(title = "Tournament", businessType = BusinessType.DELETE)
	@DeleteMapping("/{tournamentIds}")
    public AjaxResult remove(@PathVariable Long[] tournamentIds)
    {
        return toAjax(bTournamentService.deleteBTournamentByIds(tournamentIds));
    }
}
