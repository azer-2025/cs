package com.bishe.web.controller.tournament;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.bishe.common.annotation.Log;
import com.bishe.common.annotation.Anonymous;
import com.bishe.common.core.controller.BaseController;
import com.bishe.common.core.domain.AjaxResult;
import com.bishe.common.enums.BusinessType;
import com.bishe.system.domain.BCarousel;
import com.bishe.system.service.IBCarouselService;
import com.bishe.common.utils.poi.ExcelUtil;
import com.bishe.common.core.page.TableDataInfo;

/**
 * 轮播图Controller
 */
@RestController
@RequestMapping("/tournament/carousel")
public class BCarouselController extends BaseController
{
    @Autowired
    private IBCarouselService bCarouselService;

    /**
     * 查询轮播图列表
     */
    @Anonymous
    @GetMapping("/list")
    public TableDataInfo list(BCarousel bCarousel)
    {
        startPage();
        List<BCarousel> list = bCarouselService.selectBCarouselList(bCarousel);
        return getDataTable(list);
    }

    /**
     * 导出轮播图列表
     */
    @PreAuthorize("@ss.hasPermi('b:carousel:export')")
    @Log(title = "轮播图", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BCarousel bCarousel)
    {
        List<BCarousel> list = bCarouselService.selectBCarouselList(bCarousel);
        ExcelUtil<BCarousel> util = new ExcelUtil<BCarousel>(BCarousel.class);
        util.exportExcel(response, list, "轮播图数据");
    }

    /**
     * 获取轮播图详细信息
     */
    @PreAuthorize("@ss.hasPermi('b:carousel:query')")
    @GetMapping(value = "/{carouselId}")
    public AjaxResult getInfo(@PathVariable("carouselId") Long carouselId)
    {
        return success(bCarouselService.selectBCarouselById(carouselId));
    }

    /**
     * 新增轮播图
     */
    @PreAuthorize("@ss.hasPermi('b:carousel:add')")
    @Log(title = "轮播图", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BCarousel bCarousel)
    {
        bCarousel.setCreateBy(getUsername());
        return toAjax(bCarouselService.insertBCarousel(bCarousel));
    }

    /**
     * 修改轮播图
     */
    @PreAuthorize("@ss.hasPermi('b:carousel:edit')")
    @Log(title = "轮播图", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BCarousel bCarousel)
    {
        bCarousel.setUpdateBy(getUsername());
        return toAjax(bCarouselService.updateBCarousel(bCarousel));
    }

    /**
     * 删除轮播图
     */
    @PreAuthorize("@ss.hasPermi('b:carousel:remove')")
    @Log(title = "轮播图", businessType = BusinessType.DELETE)
	@DeleteMapping("/{carouselIds}")
    public AjaxResult remove(@PathVariable Long[] carouselIds)
    {
        return toAjax(bCarouselService.deleteBCarouselByIds(carouselIds));
    }
}
