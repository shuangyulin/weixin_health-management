package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.ShiwureliangEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.ShiwureliangVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ShiwureliangView;


/**
 * 食物热量
 *
 * @author 
 * @email 
 * @date 2025-04-25 22:48:37
 */
public interface ShiwureliangService extends IService<ShiwureliangEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<ShiwureliangVO> selectListVO(Wrapper<ShiwureliangEntity> wrapper);
   	
   	ShiwureliangVO selectVO(@Param("ew") Wrapper<ShiwureliangEntity> wrapper);
   	
   	List<ShiwureliangView> selectListView(Wrapper<ShiwureliangEntity> wrapper);
   	
   	ShiwureliangView selectView(@Param("ew") Wrapper<ShiwureliangEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<ShiwureliangEntity> wrapper);

   	

}

