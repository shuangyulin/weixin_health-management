package com.entity.view;

import com.entity.RanshaokaluliEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 燃烧卡路里
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2025-04-25 22:48:37
 */
@TableName("ranshaokaluli")
public class RanshaokaluliView  extends RanshaokaluliEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public RanshaokaluliView(){
	}
 
 	public RanshaokaluliView(RanshaokaluliEntity ranshaokaluliEntity){
 	try {
			BeanUtils.copyProperties(this, ranshaokaluliEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
