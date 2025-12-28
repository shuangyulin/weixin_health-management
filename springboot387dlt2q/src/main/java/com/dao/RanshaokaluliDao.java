package com.dao;

import com.entity.RanshaokaluliEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.RanshaokaluliVO;
import com.entity.view.RanshaokaluliView;


/**
 * 燃烧卡路里
 * 
 * @author 
 * @email 
 * @date 2025-04-25 22:48:37
 */
public interface RanshaokaluliDao extends BaseMapper<RanshaokaluliEntity> {
	
	List<RanshaokaluliVO> selectListVO(@Param("ew") Wrapper<RanshaokaluliEntity> wrapper);
	
	RanshaokaluliVO selectVO(@Param("ew") Wrapper<RanshaokaluliEntity> wrapper);
	
	List<RanshaokaluliView> selectListView(@Param("ew") Wrapper<RanshaokaluliEntity> wrapper);

	List<RanshaokaluliView> selectListView(Pagination page,@Param("ew") Wrapper<RanshaokaluliEntity> wrapper);

	
	RanshaokaluliView selectView(@Param("ew") Wrapper<RanshaokaluliEntity> wrapper);
	

}
