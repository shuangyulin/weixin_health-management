package com.entity.model;

import com.entity.RanshaokaluliEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 燃烧卡路里
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2025-04-25 22:48:37
 */
public class RanshaokaluliModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 运动强度
	 */
	
	private String yundongqiangdu;
		
	/**
	 * 卡路里/小时
	 */
	
	private Double kaluli;
				
	
	/**
	 * 设置：运动强度
	 */
	 
	public void setYundongqiangdu(String yundongqiangdu) {
		this.yundongqiangdu = yundongqiangdu;
	}
	
	/**
	 * 获取：运动强度
	 */
	public String getYundongqiangdu() {
		return yundongqiangdu;
	}
				
	
	/**
	 * 设置：卡路里/小时
	 */
	 
	public void setKaluli(Double kaluli) {
		this.kaluli = kaluli;
	}
	
	/**
	 * 获取：卡路里/小时
	 */
	public Double getKaluli() {
		return kaluli;
	}
			
}
