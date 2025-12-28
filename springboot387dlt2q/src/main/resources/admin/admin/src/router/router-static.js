import Vue from 'vue';
//配置路由
import VueRouter from 'vue-router'
Vue.use(VueRouter);
//1.创建组件
import Index from '@/views/index'
import Home from '@/views/home'
import Login from '@/views/login'
import NotFound from '@/views/404'
import UpdatePassword from '@/views/update-password'
import pay from '@/views/pay'
import register from '@/views/register'
import center from '@/views/center'
	import ranshaokaluli from '@/views/modules/ranshaokaluli/list'
	import discussjiankangzhishi from '@/views/modules/discussjiankangzhishi/list'
	import aboutus from '@/views/modules/aboutus/list'
	import jiankangshuju from '@/views/modules/jiankangshuju/list'
	import shiwureliang from '@/views/modules/shiwureliang/list'
	import storeup from '@/views/modules/storeup/list'
	import jiankangjihua from '@/views/modules/jiankangjihua/list'
	import forum from '@/views/modules/forum/list'
	import jiankangzhishi from '@/views/modules/jiankangzhishi/list'
	import forumtype from '@/views/modules/forumtype/list'
	import yundongjilu from '@/views/modules/yundongjilu/list'
	import zhishifenlei from '@/views/modules/zhishifenlei/list'
	import popupremind from '@/views/modules/popupremind/list'
	import systemintro from '@/views/modules/systemintro/list'
	import yonghu from '@/views/modules/yonghu/list'
	import forumreport from '@/views/modules/forumreport/list'
	import yinshijilu from '@/views/modules/yinshijilu/list'
	import config from '@/views/modules/config/list'


//2.配置路由   注意：名字
export const routes = [{
	path: '/',
	name: '系统首页',
	component: Index,
	children: [{
		// 这里不设置值，是把main作为默认页面
		path: '/',
		name: '系统首页',
		component: Home,
		meta: {icon:'', title:'center', affix: true}
	}, {
		path: '/updatePassword',
		name: '修改密码',
		component: UpdatePassword,
		meta: {icon:'', title:'updatePassword'}
	}, {
		path: '/pay',
		name: '支付',
		component: pay,
		meta: {icon:'', title:'pay'}
	}, {
		path: '/center',
		name: '个人信息',
		component: center,
		meta: {icon:'', title:'center'}
	}
	,{
		path: '/ranshaokaluli',
		name: '燃烧卡路里',
		component: ranshaokaluli
	}
	,{
		path: '/discussjiankangzhishi',
		name: '健康知识评论',
		component: discussjiankangzhishi
	}
	,{
		path: '/aboutus',
		name: '关于我们',
		component: aboutus
	}
	,{
		path: '/jiankangshuju',
		name: '健康数据',
		component: jiankangshuju
	}
	,{
		path: '/shiwureliang',
		name: '食物热量',
		component: shiwureliang
	}
	,{
		path: '/storeup',
		name: '我的收藏',
		component: storeup
	}
	,{
		path: '/jiankangjihua',
		name: '健康计划',
		component: jiankangjihua
	}
	,{
		path: '/forum',
		name: '互动交流',
		component: forum
	}
	,{
		path: '/jiankangzhishi',
		name: '健康知识',
		component: jiankangzhishi
	}
	,{
		path: '/forumtype',
		name: '论坛分类',
		component: forumtype
	}
	,{
		path: '/yundongjilu',
		name: '运动记录',
		component: yundongjilu
	}
	,{
		path: '/zhishifenlei',
		name: '知识分类',
		component: zhishifenlei
	}
	,{
		path: '/popupremind',
		name: '弹窗提醒',
		component: popupremind
	}
	,{
		path: '/systemintro',
		name: '系统简介',
		component: systemintro
	}
	,{
		path: '/yonghu',
		name: '用户',
		component: yonghu
	}
	,{
		path: '/forumreport',
		name: '举报记录',
		component: forumreport
	}
	,{
		path: '/yinshijilu',
		name: '饮食记录',
		component: yinshijilu
	}
	,{
		path: '/config',
		name: '轮播图管理',
		component: config
	}
	]
	},
	{
		path: '/login',
		name: 'login',
		component: Login,
		meta: {icon:'', title:'login'}
	},
	{
		path: '/register',
		name: 'register',
		component: register,
		meta: {icon:'', title:'register'}
	},
	{
		path: '*',
		component: NotFound
	}
]
//3.实例化VueRouter  注意：名字
const router = new VueRouter({
	mode: 'hash',
	/*hash模式改为history*/
	routes // （缩写）相当于 routes: routes
})
const originalPush = VueRouter.prototype.push
//修改原型对象中的push方法
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}
export default router;
