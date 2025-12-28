package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.RanshaokaluliEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.RanshaokaluliVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.RanshaokaluliView;


/**
 * 燃烧卡路里
 *
 * @author 
 * @email 
 * @date 2025-04-25 22:48:37
 */
public interface RanshaokaluliService extends IService<RanshaokaluliEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<RanshaokaluliVO> selectListVO(Wrapper<RanshaokaluliEntity> wrapper);
   	
   	RanshaokaluliVO selectVO(@Param("ew") Wrapper<RanshaokaluliEntity> wrapper);
   	
   	List<RanshaokaluliView> selectListView(Wrapper<RanshaokaluliEntity> wrapper);
   	
   	RanshaokaluliView selectView(@Param("ew") Wrapper<RanshaokaluliEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<RanshaokaluliEntity> wrapper);

   	

}

