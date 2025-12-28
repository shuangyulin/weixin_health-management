package com.entity.model;

import com.entity.ShiwureliangEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 食物热量
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2025-04-25 22:48:37
 */
public class ShiwureliangModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 热量值
	 */
	
	private Double reliangzhi;
				
	
	/**
	 * 设置：热量值
	 */
	 
	public void setReliangzhi(Double reliangzhi) {
		this.reliangzhi = reliangzhi;
	}
	
	/**
	 * 获取：热量值
	 */
	public Double getReliangzhi() {
		return reliangzhi;
	}
			
}
