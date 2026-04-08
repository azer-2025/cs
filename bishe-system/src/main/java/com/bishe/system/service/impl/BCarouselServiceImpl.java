package com.bishe.system.service.impl;

import java.util.List;
import com.bishe.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.bishe.system.mapper.BCarouselMapper;
import com.bishe.system.domain.BCarousel;
import com.bishe.system.service.IBCarouselService;

/**
 * 轮播图Service业务层处理
 */
@Service
public class BCarouselServiceImpl implements IBCarouselService 
{
    @Autowired
    private BCarouselMapper bCarouselMapper;

    /**
     * 查询轮播图
     * 
     * @param carouselId 轮播图ID
     * @return 轮播图
     */
    @Override
    public BCarousel selectBCarouselById(Long carouselId)
    {
        return bCarouselMapper.selectBCarouselById(carouselId);
    }

    /**
     * 查询轮播图列表
     * 
     * @param bCarousel 轮播图
     * @return 轮播图
     */
    @Override
    public List<BCarousel> selectBCarouselList(BCarousel bCarousel)
    {
        return bCarouselMapper.selectBCarouselList(bCarousel);
    }

    /**
     * 新增轮播图
     * 
     * @param bCarousel 轮播图
     * @return 结果
     */
    @Override
    public int insertBCarousel(BCarousel bCarousel)
    {
        bCarousel.setCreateTime(DateUtils.getNowDate());
        return bCarouselMapper.insertBCarousel(bCarousel);
    }

    /**
     * 修改轮播图
     * 
     * @param bCarousel 轮播图
     * @return 结果
     */
    @Override
    public int updateBCarousel(BCarousel bCarousel)
    {
        bCarousel.setUpdateTime(DateUtils.getNowDate());
        return bCarouselMapper.updateBCarousel(bCarousel);
    }

    /**
     * 批量删除轮播图
     * 
     * @param carouselIds 需要删除的轮播图ID
     * @return 结果
     */
    @Override
    public int deleteBCarouselByIds(Long[] carouselIds)
    {
        return bCarouselMapper.deleteBCarouselByIds(carouselIds);
    }

    /**
     * 删除轮播图信息
     * 
     * @param carouselId 轮播图ID
     * @return 结果
     */
    @Override
    public int deleteBCarouselById(Long carouselId)
    {
        return bCarouselMapper.deleteBCarouselById(carouselId);
    }
}
