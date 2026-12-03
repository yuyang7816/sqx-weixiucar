/**
 * 全站路由配置
 *
 * 建议:
 * 1. 代码中路由统一使用name属性跳转(不使用path属性)
 */
import Vue from 'vue'
import Router from 'vue-router'
import http from '@/utils/httpRequest'
import {isURL} from '@/utils/validate'
import {clearLoginInfo} from '@/utils'

Vue.use(Router)

// 开发环境不使用懒加载, 因为懒加载页面太多的话会造成webpack热更新太慢, 所以只有生产环境使用懒加载
const _import = require('./import-' + process.env.NODE_ENV)

// 全局路由(无需嵌套上左右整体布局)
const globalRoutes = [
	{path: '/404', component: _import('common/404'), name: '404', meta: {title: '404未找到'}},
	{path: '/login', component: _import('common/login'), name: 'login', meta: {title: '登录'}}
]

// 主入口路由(需嵌套上左右整体布局)
const mainRoutes = {
	path: '/',
	component: _import('main'),
	name: 'main',
	redirect: {name: 'home'},
	meta: {title: '主入口整体布局'},
	children: [
		// 通过meta对象设置路由展示方式
		// 1. isTab: 是否通过tab展示内容, true: 是, false: 否
		// 2. iframeUrl: 是否通过iframe嵌套展示内容, '以http[s]://开头': 是, '': 否
		// 提示: 如需要通过iframe嵌套展示内容, 但不通过tab打开, 请自行创建组件使用iframe处理!
		{path: '/home', component: _import('common/home'), name: 'home', meta: {title: '首页'}},
		{path: '/userList', component: _import('user/userList'), name: 'userList', meta: {title: '用户列表', isTab: true}},
		{path: '/allocationList',component: _import('allocation/allocationList'),name: 'allocationList',meta: {title: '配置列表', isTab: true}},
		{path: '/orderCenter',component: _import('orderCenter/orderCenter'),name: 'orderCenter',meta: {title: '订单中心',isTab: true}},
		{path: '/financeList', component: _import('finance/financeList'), name: 'financeList', meta: {title: '财务中心', isTab: true}},
		{path: '/message', component: _import('message/message'), name: 'message', meta: {title: '消息中心', isTab: true}},
		{path: '/userDetail', component: _import('user/userDetail'), name: 'userDetail', meta: {title: '用户详情', isTab: false}},
		{path: '/userDetail1', component: _import('user/userDetail1'), name: 'userDetail1', meta: {title: '用户详情', isTab: false}},
		{path: '/bannerList', component: _import('banner/bannerList'), name: 'bannerList', meta: {title: '首页装修', isTab: true}},
		{path: '/materialsList', component: _import('materials/materialsList'), name: 'materialsList', meta: {title: '帮助中心', isTab: true}},
		{ path: '/comment', component: _import('comment/comment'), name: 'comment', meta: { title: '评价中心',isTab: true} },

		// 商家模块
		{ path: '/merchantList', component: _import('merchant/merchantList'), name: 'merchantList', meta: { title: '球馆列表',isTab: true} },
		{ path: '/merchantEnter', component: _import('merchant/merchantEnter'), name: 'merchantEnter', meta: { title: '入驻申请',isTab: true} },
		{ path: '/merchDetails', component: _import('merchant/merchDetails'), name: 'merchDetails', meta: { title: '审核详情',isTab: true} },
		{ path: '/merchIncome', component: _import('merchant/merchIncome'), name: 'merchIncome', meta: { title: '球馆详情',isTab: true} },
		{ path: '/complaint', component: _import('merchant/complaint'), name: 'complaint', meta: { title: '投诉管理',isTab: true} },
		{ path: '/shopPublish2', component: _import('merchant/shopPublish2'), name: 'shopPublish2', meta: { title: '发布商品',isTab: false} },
		{ path: '/shopAmend2', component: _import('merchant/shopAmend2'), name: 'shopAmend2', meta: { title: '修改商品',isTab: false} },

		//8.15 新增场地设备列表
		{path: '/messageZx', component: _import('message/messageZx'), name: 'messageZx', meta: {title: '注销信息', isTab: true}},
		{path: '/app', component: _import('app/app'), name: 'app', meta: { title: '升级配置', isTab: true } },
		{path: '/citys', component: _import('vipPrivilege/citys'), name: 'citys', meta: { title: '城市管理',isTab: true} },

		// 2024.03.08 新增
		{path: '/IntegralGoods', component: _import('integral/IntegralGoods'), name: 'IntegralGoods', meta: {title: '充值配置', isTab: true}},
		{path: '/exchangeList', component: _import('integral/exchangeList'), name: 'exchangeList', meta: {title: '充值记录', isTab: true}},
		
		// 2025.08.01 新增
		{ path: '/staffManagement', component: _import('staff/staffManagement'), name: 'staffManagement', meta: { title: '员工管理',isTab: true} },
		{ path: '/customer', component: _import('staff/customer'), name: 'customer', meta: { title: '客户列表',isTab: true} },
		{ path: '/vehicle', component: _import('staff/vehicle'), name: 'vehicle', meta: { title: '车辆管理',isTab: true} },
		{ path: '/shareholder', component: _import('staff/shareholder'), name: 'shareholder', meta: { title: '股东管理',isTab: true} },
		// 2025.08.25 新增
		{ path: '/coupon', component: _import('coupon/coupon'), name: 'coupon', meta: { title: '积分商品',isTab: true} },
		{ path: '/couponissue', component: _import('coupon/couponissue'), name: 'couponissue', meta: { title: '已发布商品',isTab: true} },
		{ path: '/couponuser', component: _import('coupon/couponuser'), name: 'couponuser', meta: { title: '商品领取记录',isTab: true} },
		
		// { path: '/classifyAdminZy', component: _import('selfShopZy/classifyAdmin'), name: 'classifyAdminZy', meta: { title: '商品分类',isTab: true} },
		// { path: '/orderAdminZy', component: _import('selfShopZy/orderAdmin'), name: 'orderAdminZy', meta: { title: '自营订单',isTab: true} },
		// { path: '/addressAaminZy', component: _import('selfShopZy/addressAamin'), name: 'addressAaminZy', meta: { title: '地址管理',isTab: true} },
		// { path: '/shopAdminZy', component: _import('selfShopZy/shopAdmin'), name: 'shopAdminZy', meta: { title: '商品管理',isTab: true} },
		// { path: '/fenxiaoOrderZy', component: _import('selfShopZy/fenxiaoOrder'), name: 'fenxiaoOrderZy', meta: { title: '分销订单',isTab: true}, },
		// { path: '/disposeOrderZy', component: _import('selfShopZy/disposeOrder'), name: 'disposeOrderZy', meta: { title: '待处理订单',isTab: true}, },
		// { path: '/shopConfigZy', component: _import('selfShopZy/shopConfig'), name: 'shopConfigZy', meta: { title: '自营商城配置',isTab: true} },
		// { path: '/shopPublishZy', component: _import('selfShopZy/shopPublish'), name: 'shopPublishZy', meta: { title: '发布商品',isTab: false} },
		// { path: '/shopAmendZy', component: _import('selfShopZy/shopAmend'), name: 'shopAmendZy', meta: { title: '修改商品',isTab: false} },
		// { path: '/specificationZy', component: _import('selfShopZy/specification'), name: 'specificationZy', meta: { title: '商品规格',isTab: true} },
		// { path: '/orderDetailsZy', component: _import('selfShopZy/orderDetails'), name: 'orderDetailsZy', meta: { title: '订单详情',isTab: false} },
		// { path: '/discussZy', component: _import('selfShopZy/discuss'), name: 'discussZy', meta: { title: '评价列表',isTab: true} },
		// { path: '/taskConfig1Zy', component: _import('selfShopZy/taskConfig'), name: 'taskConfig1Zy', meta: { title: '商城配置',isTab: true} },
		
		




	],
	beforeEnter (to, from, next) {
		let token = Vue.cookie.get('token')
		if (!token || !/\S/.test(token)) {
			clearLoginInfo()
			next({name: 'login'})
		}
		next()
	}
}

const router = new Router({
	mode: 'history', //  hash
	scrollBehavior: () => ({y: 0}),
	isAddDynamicMenuRoutes: false, // 是否已经添加动态(菜单)路由
	routes: globalRoutes.concat(mainRoutes)
})

router.beforeEach((to, from, next) => {
	let userId = Vue.cookie.get('userId')
	// 添加动态(菜单)路由
	// 1. 已经添加 or 全局路由, 直接访问
	// 2. 获取菜单列表, 添加并保存本地存储
	if (userId==''||router.options.isAddDynamicMenuRoutes || fnCurrentRouteType(to, globalRoutes) === 'global') {
		next()
	} else {
		http({
			url: http.adornUrl('/sys/menu/nav'),
			method: 'get',
			params: http.adornParams()
		}).then(({data}) => {
			if (data && data.code === 0) {
				fnAddDynamicMenuRoutes(data.menuList)
				router.options.isAddDynamicMenuRoutes = true
				sessionStorage.setItem('menuList', JSON.stringify(data.menuList || '[]'))
				sessionStorage.setItem('permissions', JSON.stringify(data.permissions || '[]'))
				next({...to, replace: true})
			} else {
				sessionStorage.setItem('menuList', '[]')
				sessionStorage.setItem('permissions', '[]')
				next()
			}
		}).catch((e) => {
			console.log(`%c${e} 请求菜单列表和权限失败，跳转至登录页！！`, 'color:blue')
			router.push({name: 'login'})
		})
	}
})

/**
 * 判断当前路由类型, global: 全局路由, main: 主入口路由
 * @param {*} route 当前路由
 */
function fnCurrentRouteType (route, globalRoutes = []) {
	var temp = []
	for (var i = 0; i < globalRoutes.length; i++) {
		if (route.path === globalRoutes[i].path) {
			return 'global'
		} else if (globalRoutes[i].children && globalRoutes[i].children.length >= 1) {
			temp = temp.concat(globalRoutes[i].children)
		}
	}
	return temp.length >= 1 ? fnCurrentRouteType(route, temp) : 'main'
}

/**
 * 添加动态(菜单)路由
 * @param {*} menuList 菜单列表
 * @param {*} routes 递归创建的动态(菜单)路由
 */
function fnAddDynamicMenuRoutes (menuList = [], routes = []) {
	var temp = []
	for (var i = 0; i < menuList.length; i++) {
		if (menuList[i].list && menuList[i].list.length >= 1) {
			temp = temp.concat(menuList[i].list)
		} else if (menuList[i].url && /\S/.test(menuList[i].url)) {
			menuList[i].url = menuList[i].url.replace(/^\//, '')
			var route = {
				path: menuList[i].url.replace('/', '-'),
				component: null,
				name: menuList[i].url.replace('/', '-'),
				meta: {
					menuId: menuList[i].menuId,
					title: menuList[i].name,
					isDynamic: true,
					isTab: true,
					iframeUrl: ''
				}
			}
			// url以http[s]://开头, 通过iframe展示
			if (isURL(menuList[i].url)) {
				route['path'] = `i-${menuList[i].menuId}`
				route['name'] = `i-${menuList[i].menuId}`
				route['meta']['iframeUrl'] = menuList[i].url
			} else {
				try {
					route['component'] = _import(`modules/${menuList[i].url}`) || null
				} catch (e) {
				}
			}
			routes.push(route)
		}
	}
	if (temp.length >= 1) {
		fnAddDynamicMenuRoutes(temp, routes)
	} else {
		mainRoutes.name = 'main-dynamic'
		mainRoutes.children = routes
		router.addRoutes([
			mainRoutes,
			{path: '*', redirect: {name: '404'}}
		])
		sessionStorage.setItem('dynamicMenuRoutes', JSON.stringify(mainRoutes.children || '[]'))
		console.log('\n')
		console.log('%c!<-------------------- 动态(菜单)路由 s -------------------->', 'color:blue')
		console.log(mainRoutes.children)
		console.log('%c!<-------------------- 动态(菜单)路由 e -------------------->', 'color:blue')
	}
}

export default router
