package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.NotNull;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.beanutils.BeanUtils;
import com.baomidou.mybatisplus.annotations.TableField;
import com.baomidou.mybatisplus.enums.FieldFill;
import com.baomidou.mybatisplus.enums.IdType;


/**
 * 运动记录
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2025-04-25 22:48:37
 */
@TableName("yundongjilu")
public class YundongjiluEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public YundongjiluEntity() {
		
	}
	
	public YundongjiluEntity(T t) {
		try {
			BeanUtils.copyProperties(this, t);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	/**
	 * 主键id
	 */
    @TableId(type = IdType.AUTO)
	private Long id;
	/**
	 * 运动项目
	 */
					
	private String yundongxiangmu;
	
	/**
	 * 运动封面
	 */
					
	private String yundongfengmian;
	
	/**
	 * 运动强度
	 */
					
	private String yundongqiangdu;
	
	/**
	 * 运动时长
	 */
					
	private Integer yundongshizhang;
	
	/**
	 * 卡路里/小时
	 */
					
	private Double kaluli;
	
	/**
	 * 消耗卡路里
	 */
					
	private Double xiaohaokaluli;
	
	/**
	 * 记录时间
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date jilushijian;
	
	/**
	 * 用户账号
	 */
					
	private String yonghuzhanghao;
	
	/**
	 * 用户姓名
	 */
					
	private String yonghuxingming;
	
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：运动项目
	 */
	public void setYundongxiangmu(String yundongxiangmu) {
		this.yundongxiangmu = yundongxiangmu;
	}
	/**
	 * 获取：运动项目
	 */
	public String getYundongxiangmu() {
		return yundongxiangmu;
	}
	/**
	 * 设置：运动封面
	 */
	public void setYundongfengmian(String yundongfengmian) {
		this.yundongfengmian = yundongfengmian;
	}
	/**
	 * 获取：运动封面
	 */
	public String getYundongfengmian() {
		return yundongfengmian;
	}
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
	 * 设置：运动时长
	 */
	public void setYundongshizhang(Integer yundongshizhang) {
		this.yundongshizhang = yundongshizhang;
	}
	/**
	 * 获取：运动时长
	 */
	public Integer getYundongshizhang() {
		return yundongshizhang;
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
	/**
	 * 设置：消耗卡路里
	 */
	public void setXiaohaokaluli(Double xiaohaokaluli) {
		this.xiaohaokaluli = xiaohaokaluli;
	}
	/**
	 * 获取：消耗卡路里
	 */
	public Double getXiaohaokaluli() {
		return xiaohaokaluli;
	}
	/**
	 * 设置：记录时间
	 */
	public void setJilushijian(Date jilushijian) {
		this.jilushijian = jilushijian;
	}
	/**
	 * 获取：记录时间
	 */
	public Date getJilushijian() {
		return jilushijian;
	}
	/**
	 * 设置：用户账号
	 */
	public void setYonghuzhanghao(String yonghuzhanghao) {
		this.yonghuzhanghao = yonghuzhanghao;
	}
	/**
	 * 获取：用户账号
	 */
	public String getYonghuzhanghao() {
		return yonghuzhanghao;
	}
	/**
	 * 设置：用户姓名
	 */
	public void setYonghuxingming(String yonghuxingming) {
		this.yonghuxingming = yonghuxingming;
	}
	/**
	 * 获取：用户姓名
	 */
	public String getYonghuxingming() {
		return yonghuxingming;
	}

}
