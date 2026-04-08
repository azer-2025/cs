package com.bishe.system.service;

import java.util.List;
import com.bishe.system.domain.BCarousel;

/**
 * 轮播图Service接口
 */
public interface IBCarouselService 
{
    /**
     * 查询轮播图
     * 
     * @param carouselId 轮播图ID
     * @return 轮播图
     */
    public BCarousel selectBCarouselById(Long carouselId);

    /**
     * 查询轮播图列表
     * 
     * @param bCarousel 轮播图
     * @return 轮播图集合
     */
    public List<BCarousel> selectBCarouselList(BCarousel bCarousel);

    /**
     * 新增轮播图
     * 
     * @param bCarousel 轮播图
     * @return 结果
     */
    public int insertBCarousel(BCarousel bCarousel);

    /**
     * 修改轮播图
     * 
     * @param bCarousel 轮播图
     * @return 结果
     */
    public int updateBCarousel(BCarousel bCarousel);

    /**
     * 批量删除轮播图
     * 
     * @param carouselIds 需要删除的轮播图ID
     * @return 结果
     */
    public int deleteBCarouselByIds(Long[] carouselIds);

    /**
     * 删除轮播图信息
     * 
     * @param carouselId 轮播图ID
     * @return 结果
     */
    public int deleteBCarouselById(Long carouselId);
}
