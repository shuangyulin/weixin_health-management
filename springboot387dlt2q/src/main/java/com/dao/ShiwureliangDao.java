package com.dao;

import com.entity.ShiwureliangEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.ShiwureliangVO;
import com.entity.view.ShiwureliangView;


/**
 * 食物热量
 * 
 * @author 
 * @email 
 * @date 2025-04-25 22:48:37
 */
public interface ShiwureliangDao extends BaseMapper<ShiwureliangEntity> {
	
	List<ShiwureliangVO> selectListVO(@Param("ew") Wrapper<ShiwureliangEntity> wrapper);
	
	ShiwureliangVO selectVO(@Param("ew") Wrapper<ShiwureliangEntity> wrapper);
	
	List<ShiwureliangView> selectListView(@Param("ew") Wrapper<ShiwureliangEntity> wrapper);

	List<ShiwureliangView> selectListView(Pagination page,@Param("ew") Wrapper<ShiwureliangEntity> wrapper);

	
	ShiwureliangView selectView(@Param("ew") Wrapper<ShiwureliangEntity> wrapper);
	

}
