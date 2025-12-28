package com.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.*;
import java.lang.*;
import java.math.*;
import java.util.stream.Collectors;
import javax.servlet.http.HttpServletRequest;
import com.utils.ValidatorUtils;
import com.utils.DeSensUtil;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.annotation.IgnoreAuth;

import com.entity.ShiwureliangEntity;
import com.entity.view.ShiwureliangView;

import com.service.ShiwureliangService;
import com.service.TokenService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 食物热量
 * 后端接口
 * @author 
 * @email 
 * @date 2025-04-25 22:48:37
 */
@RestController
@RequestMapping("/shiwureliang")
public class ShiwureliangController {
    @Autowired
    private ShiwureliangService shiwureliangService;






    



    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,ShiwureliangEntity shiwureliang,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<ShiwureliangEntity> ew = new EntityWrapper<ShiwureliangEntity>();


        //查询结果
		PageUtils page = shiwureliangService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, shiwureliang), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }
    
    /**
     * 前台列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,ShiwureliangEntity shiwureliang, 
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<ShiwureliangEntity> ew = new EntityWrapper<ShiwureliangEntity>();

        //查询结果
		PageUtils page = shiwureliangService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, shiwureliang), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }



	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( ShiwureliangEntity shiwureliang){
       	EntityWrapper<ShiwureliangEntity> ew = new EntityWrapper<ShiwureliangEntity>();
      	ew.allEq(MPUtil.allEQMapPre( shiwureliang, "shiwureliang")); 
        return R.ok().put("data", shiwureliangService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(ShiwureliangEntity shiwureliang){
        EntityWrapper< ShiwureliangEntity> ew = new EntityWrapper< ShiwureliangEntity>();
 		ew.allEq(MPUtil.allEQMapPre( shiwureliang, "shiwureliang")); 
		ShiwureliangView shiwureliangView =  shiwureliangService.selectView(ew);
		return R.ok("查询食物热量成功").put("data", shiwureliangView);
    }
	
    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ShiwureliangEntity shiwureliang = shiwureliangService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(shiwureliang,deSens);
        return R.ok().put("data", shiwureliang);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ShiwureliangEntity shiwureliang = shiwureliangService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(shiwureliang,deSens);
        return R.ok().put("data", shiwureliang);
    }
    



    /**
     * 后台保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody ShiwureliangEntity shiwureliang, HttpServletRequest request){
        //ValidatorUtils.validateEntity(shiwureliang);
        shiwureliangService.insert(shiwureliang);
        return R.ok().put("data",shiwureliang.getId());
    }
    
    /**
     * 前台保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody ShiwureliangEntity shiwureliang, HttpServletRequest request){
        //ValidatorUtils.validateEntity(shiwureliang);
        shiwureliangService.insert(shiwureliang);
        return R.ok().put("data",shiwureliang.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody ShiwureliangEntity shiwureliang, HttpServletRequest request){
        //ValidatorUtils.validateEntity(shiwureliang);
        //全部更新
        shiwureliangService.updateById(shiwureliang);
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        shiwureliangService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    








}
