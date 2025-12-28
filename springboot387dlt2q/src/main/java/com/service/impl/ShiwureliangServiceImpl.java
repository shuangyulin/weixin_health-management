package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.ShiwureliangDao;
import com.entity.ShiwureliangEntity;
import com.service.ShiwureliangService;
import com.entity.vo.ShiwureliangVO;
import com.entity.view.ShiwureliangView;

@Service("shiwureliangService")
public class ShiwureliangServiceImpl extends ServiceImpl<ShiwureliangDao, ShiwureliangEntity> implements ShiwureliangService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ShiwureliangEntity> page = this.selectPage(
                new Query<ShiwureliangEntity>(params).getPage(),
                new EntityWrapper<ShiwureliangEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ShiwureliangEntity> wrapper) {
		  Page<ShiwureliangView> page =new Query<ShiwureliangView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<ShiwureliangVO> selectListVO(Wrapper<ShiwureliangEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public ShiwureliangVO selectVO(Wrapper<ShiwureliangEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<ShiwureliangView> selectListView(Wrapper<ShiwureliangEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ShiwureliangView selectView(Wrapper<ShiwureliangEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
