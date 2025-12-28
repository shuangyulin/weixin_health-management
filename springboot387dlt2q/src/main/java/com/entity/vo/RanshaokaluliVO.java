package com.entity.vo;

import com.entity.RanshaokaluliEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 燃烧卡路里
 * @author 
 * @email 
 * @date 2025-04-25 22:48:37
 */
public class RanshaokaluliVO  implements Serializable {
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
