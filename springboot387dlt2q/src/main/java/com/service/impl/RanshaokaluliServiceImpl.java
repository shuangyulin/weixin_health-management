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


import com.dao.RanshaokaluliDao;
import com.entity.RanshaokaluliEntity;
import com.service.RanshaokaluliService;
import com.entity.vo.RanshaokaluliVO;
import com.entity.view.RanshaokaluliView;

@Service("ranshaokaluliService")
public class RanshaokaluliServiceImpl extends ServiceImpl<RanshaokaluliDao, RanshaokaluliEntity> implements RanshaokaluliService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<RanshaokaluliEntity> page = this.selectPage(
                new Query<RanshaokaluliEntity>(params).getPage(),
                new EntityWrapper<RanshaokaluliEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<RanshaokaluliEntity> wrapper) {
		  Page<RanshaokaluliView> page =new Query<RanshaokaluliView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<RanshaokaluliVO> selectListVO(Wrapper<RanshaokaluliEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public RanshaokaluliVO selectVO(Wrapper<RanshaokaluliEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<RanshaokaluliView> selectListView(Wrapper<RanshaokaluliEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public RanshaokaluliView selectView(Wrapper<RanshaokaluliEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
