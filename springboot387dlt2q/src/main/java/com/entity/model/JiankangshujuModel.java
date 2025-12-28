package com.entity.model;

import com.entity.JiankangshujuEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 健康数据
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2025-04-25 22:48:37
 */
public class JiankangshujuModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 用户姓名
	 */
	
	private String yonghuxingming;
		
	/**
	 * 性别
	 */
	
	private String xingbie;
		
	/**
	 * 头像
	 */
	
	private String touxiang;
		
	/**
	 * 电话
	 */
	
	private String dianhua;
		
	/**
	 * 年龄
	 */
	
	private Integer nianling;
		
	/**
	 * 身高
	 */
	
	private Double shengao;
		
	/**
	 * 体重
	 */
	
	private Double tizhong;
		
	/**
	 * 血压
	 */
	
	private Double xueya;
		
	/**
	 * 心率
	 */
	
	private Double xinlv;
		
	/**
	 * 血脂
	 */
	
	private Double xuezhi;
		
	/**
	 * 血糖
	 */
	
	private Double xuetang;
		
	/**
	 * 睡眠状况
	 */
	
	private String shuimianzhuangkuang;
		
	/**
	 * 心里健康
	 */
	
	private String xinlijiankang;
		
	/**
	 * 健康情况
	 */
	
	private String jiankangqingkuang;
		
	/**
	 * 登记时间
	 */
		
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 
	private Date dengjishijian;
				
	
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
				
	
	/**
	 * 设置：性别
	 */
	 
	public void setXingbie(String xingbie) {
		this.xingbie = xingbie;
	}
	
	/**
	 * 获取：性别
	 */
	public String getXingbie() {
		return xingbie;
	}
				
	
	/**
	 * 设置：头像
	 */
	 
	public void setTouxiang(String touxiang) {
		this.touxiang = touxiang;
	}
	
	/**
	 * 获取：头像
	 */
	public String getTouxiang() {
		return touxiang;
	}
				
	
	/**
	 * 设置：电话
	 */
	 
	public void setDianhua(String dianhua) {
		this.dianhua = dianhua;
	}
	
	/**
	 * 获取：电话
	 */
	public String getDianhua() {
		return dianhua;
	}
				
	
	/**
	 * 设置：年龄
	 */
	 
	public void setNianling(Integer nianling) {
		this.nianling = nianling;
	}
	
	/**
	 * 获取：年龄
	 */
	public Integer getNianling() {
		return nianling;
	}
				
	
	/**
	 * 设置：身高
	 */
	 
	public void setShengao(Double shengao) {
		this.shengao = shengao;
	}
	
	/**
	 * 获取：身高
	 */
	public Double getShengao() {
		return shengao;
	}
				
	
	/**
	 * 设置：体重
	 */
	 
	public void setTizhong(Double tizhong) {
		this.tizhong = tizhong;
	}
	
	/**
	 * 获取：体重
	 */
	public Double getTizhong() {
		return tizhong;
	}
				
	
	/**
	 * 设置：血压
	 */
	 
	public void setXueya(Double xueya) {
		this.xueya = xueya;
	}
	
	/**
	 * 获取：血压
	 */
	public Double getXueya() {
		return xueya;
	}
				
	
	/**
	 * 设置：心率
	 */
	 
	public void setXinlv(Double xinlv) {
		this.xinlv = xinlv;
	}
	
	/**
	 * 获取：心率
	 */
	public Double getXinlv() {
		return xinlv;
	}
				
	
	/**
	 * 设置：血脂
	 */
	 
	public void setXuezhi(Double xuezhi) {
		this.xuezhi = xuezhi;
	}
	
	/**
	 * 获取：血脂
	 */
	public Double getXuezhi() {
		return xuezhi;
	}
				
	
	/**
	 * 设置：血糖
	 */
	 
	public void setXuetang(Double xuetang) {
		this.xuetang = xuetang;
	}
	
	/**
	 * 获取：血糖
	 */
	public Double getXuetang() {
		return xuetang;
	}
				
	
	/**
	 * 设置：睡眠状况
	 */
	 
	public void setShuimianzhuangkuang(String shuimianzhuangkuang) {
		this.shuimianzhuangkuang = shuimianzhuangkuang;
	}
	
	/**
	 * 获取：睡眠状况
	 */
	public String getShuimianzhuangkuang() {
		return shuimianzhuangkuang;
	}
				
	
	/**
	 * 设置：心里健康
	 */
	 
	public void setXinlijiankang(String xinlijiankang) {
		this.xinlijiankang = xinlijiankang;
	}
	
	/**
	 * 获取：心里健康
	 */
	public String getXinlijiankang() {
		return xinlijiankang;
	}
				
	
	/**
	 * 设置：健康情况
	 */
	 
	public void setJiankangqingkuang(String jiankangqingkuang) {
		this.jiankangqingkuang = jiankangqingkuang;
	}
	
	/**
	 * 获取：健康情况
	 */
	public String getJiankangqingkuang() {
		return jiankangqingkuang;
	}
				
	
	/**
	 * 设置：登记时间
	 */
	 
	public void setDengjishijian(Date dengjishijian) {
		this.dengjishijian = dengjishijian;
	}
	
	/**
	 * 获取：登记时间
	 */
	public Date getDengjishijian() {
		return dengjishijian;
	}
			
}
