<template>
	<view style="padding-bottom: 150rpx;">
		<view class="topbg_view"></view>
		<view class="tpfg_view">
			<view class="flex align-center justify-between">
				<view>
					<image src="/static/toptitle.png" class="top_titleImage"></image>
					<!-- <view class="flex align-center margin-top-sm">
						<image src="/static/dingwei.png" class="top_addressImage"></image>
						<view class="top_addressName">高新六路中大国际F-2楼</view>
					</view> -->
				</view>
				<view class="top_typeSelView" v-if="userTypeName && tokenShow" @tap="chooseMsg">
					<image src="/static/person.png" class="top_personImage"></image>
					<view class="flex align-center">
						<view style="margin-left: 8rpx;">{{userTypeName}}</view>
						<image src="/static/down.png" class="top_downImage"></image>
					</view>

				</view>
			</view>

			<view v-if="userType == 2 || userType == 1">
				<view class="wxitem_view">
					<view class="flex align-center justify-between">
						<view class="item_cphView" v-for="(item,index) in cpList" @tap="showCP">
							<view>{{item}}</view>
						</view>
						<cowainaddlicensee v-if="showLicenseDialog" @onCancel='cancelLicenseDialog' @onOk='okLicense'
							@onInput="onSearchInput" />
						<view class="item_searchBtn" @tap="goSearchCarNo">
							<image src="/static/blurSearch.png"></image>
							<text style="margin-top: -6rpx;">搜索</text>
						</view>
					</view>
					<view class="margin-top-sm text-26" style="color: #557EFD;" v-if="!khInfo.userId">*选择车牌号查询</view>
					<view class="margin-top-xs" v-if="khInfo.userId">
						<view class="flex align-center justify-between">
							<view class="item_leftText">客户姓名</view>
							<view class="item_rightText">{{khInfo.carUserName}}</view>
						</view>
						<view class="flex align-center justify-between">
							<view class="item_leftText">联系电话</view>
							<view class="item_rightText">
								{{khInfo.carUserPhone ? (khInfo.carUserPhone.substring(0,3) + '****' + khInfo.carUserPhone.substring(7,11)) : ''}}
							</view>
						</view>
						<view class="flex align-center justify-between">
							<view class="item_leftText">汽车品牌</view>
							<view class="item_rightText">{{khInfo.carBrand}}</view>
						</view>
						<view class="flex align-center justify-between">
							<view class="item_leftText">汽车型号</view>
							<view class="item_rightText">{{khInfo.carModel}}</view>
						</view>
					</view>

					<view class="flex justify-end">
						<view class="margin-top-sm text-26" style="color: #557EFD;text-decoration: underline;"
							@tap="clearItem" v-if="khInfo.userId">清除搜索</view>
					</view>
				</view>

				<view class="margin-top-xl" v-if="khInfo.userId && wxList.length > 0">
					<view class="wxjl_view">维修记录</view>

					<view class="wxitem_view flex justify-between" v-for="(item,index) in wxList"
						@tap="goWxDetail(item)">
						<view>
							<view class="wx_name">{{item.serviceName}}</view>
							<view class="wx_time">维修时间：{{item.createTime}}</view>
							<view class="wx_money"> <text>￥</text>{{item.money}} </view>
						</view>
						<u-icon name="arrow-right" color="#333333" size="20"></u-icon>
					</view>
				</view>
				<empty v-if="khInfo.userId === '' && searchShow && userType == 2" style="margin-top: 100rpx;"
					content="暂未搜索到对应信息">
				</empty>

				<empty v-if="khInfo.userId === '' && userType == 1" style="margin-top: 100rpx;" content="暂无信息  搜索查看">
				</empty>

				<view class="items_view" v-if="!searchShow && userType == 2">
					<view class="text-center">
						<view class="items_num">{{ygserviceNowCount}}</view>
						<view class="items_text">今日服务数</view>
					</view>
					<view class="text-center">
						<view class="items_num">{{ygserviceCount}}</view>
						<view class="items_text">总服务数</view>
					</view>

					<view class="text-center">
						<view class="items_num">{{yguserNowCount}}</view>
						<view class="items_text">今日客户数</view>
					</view>
					<view class="text-center">
						<view class="items_num">{{yguserCount}}</view>
						<view class="items_text">总客户数</view>
					</view>
				</view>

				<view class="san_view flex justify-between" v-if="!searchShow && userType == 2 && sjList.length >= 2">
					<image :src="sjList[0].imageUrl" class="lrcar_image" @tap="toNavList(sjList[0].url)"></image>
					<view style="width: 333rpx;">
						<image :src="sjList[1].imageUrl" class="right_image" @tap="toNavList(sjList[1].url)"></image>
						<image :src="sjList[2].imageUrl" class="right_image margin-top-sm"
							@tap="toNavList(sjList[2].url)"></image>
					</view>
				</view>

				<view class="list_view" v-if="list.length > 0 && !searchShow && userType == 2">
					<view class="list_title" @tap="goMyWxList">
						<view>今日维修订单</view>
						<u-icon name="arrow-right" color="#666666" size="14"></u-icon>
					</view>

					<view class="list_item" v-for="(item,index) in list" @tap="goWxDetail(item)">
						<view class="flex align-center justify-between">
							<view class="listItem_name">{{item.serviceName}}</view>
							<view class="listItem_time">维修时间：{{item.createTime}}</view>
						</view>
						<view class="margin-top-sm flex align-center">
							<image :src="item.serviceStartImg.split(',')[0]"></image>
							<view class="margin-left-sm" style="width: 450rpx;">
								<view class="listItem_carName">{{item.carNo}} · {{item.carBrand}}{{item.carModel}}
								</view>
								<view class="listItem_money">￥ <text>{{item.money ? item.money : 0}}</text> </view>
							</view>
						</view>
					</view>
				</view>
			</view>


			<view v-if="userType == 3 || userType == 4">

				<view class="flex align-center box justify-between text-center">
					<view class="">
						￥<text class="text-bold text-xl"
							v-if="userType == 3">{{userMoney.sumMoney ? userMoney.sumMoney : 0}}</text>
						<text class="text-bold text-xl"
							v-if="userType == 4">{{userMoney.channelSumMoney ? userMoney.channelSumMoney : 0}}</text>
						<view>总收益</view>
					</view>
					<view class="">
						<text class="text-bold text-xl">{{serviceCount}}</text>
						<view>总订单量</view>
					</view>
					<view class="">
						<text class="text-bold text-xl">{{userCount}}</text>
						<view>总客户数</view>
					</view>
				</view>

				<view class="margin-top-lg">
					<view class="text-bold text-lg margin-bottom-sm">订单数据</view>
					<view class="orderbox ">
						<view class="">
							￥<text class="text-bold text-xl">{{ordersMoney}}</text>
							<view class="margin-top-xs">订单收入</view>
						</view>
						<view class="">
							<text class="text-bold text-xl">{{ordersCount}}</text>
							<view class="margin-top-xs">总订单数</view>
						</view>
						<view class="">
							￥<text class="text-bold text-xl">{{ordersNowMoney}}</text>
							<view class="margin-top-xs">今日收入</view>
						</view>
						<view class="">
							<text class="text-bold text-xl">{{ordersNowCount}}</text>
							<view class="margin-top-xs">今日订单数</view>
						</view>
					</view>
				</view>
				<view class="margin-top-lg">
					<view class="text-bold text-lg margin-bottom-sm">订单管理</view>
					<view class="orderbox ">
						<view class="">
							<text class="text-bold text-xl">{{ordersCount}}</text>
							<view class="margin-top-xs">全部</view>
						</view>
						<view class="">
							<text class="text-bold text-xl">{{ordersCount1}}</text>
							<view class="margin-top-xs">进行中</view>
						</view>
						<view class="">
							<text class="text-bold text-xl">{{ordersCount2}}</text>
							<view class="margin-top-xs">已完成</view>
						</view>
					</view>
				</view>
				<view class="margin-top-lg" v-if="userMoney.userId">
					<view class="text-bold text-lg margin-bottom-sm">收益管理</view>
					<view class="orderbox" v-if="userType == 3">
						<view class="">
							￥<text class="text-bold text-xl">{{userMoney.sumMoney ? userMoney.sumMoney : 0}}</text>
							<view class="margin-top-xs">总收益</view>
						</view>
						<view class="">
							￥<text class="text-bold text-xl">{{userMoney.money ? userMoney.money : 0}}</text>
							<view class="margin-top-xs">待结算收益</view>
						</view>
						<view class="">
							￥<text class="text-bold text-xl">{{userMoney.cashMoney ? userMoney.cashMoney : 0}}</text>
							<view class="margin-top-xs">已结算收益</view>
						</view>
					</view>
					<view class="orderbox" v-if="userType == 4">
						<view class="">
							￥<text
								class="text-bold text-xl">{{userMoney.channelSumMoney ? userMoney.channelSumMoney : 0}}</text>
							<view class="margin-top-xs">总收益</view>
						</view>
						<view class="">
							￥<text
								class="text-bold text-xl">{{userMoney.channelMoney ? userMoney.channelMoney : 0}}</text>
							<view class="margin-top-xs">待结算收益</view>
						</view>
						<view class="">
							￥<text
								class="text-bold text-xl">{{userMoney.channelCashMoney ? userMoney.channelCashMoney : 0}}</text>
							<view class="margin-top-xs">已结算收益</view>
						</view>
					</view>
				</view>
			</view>
		</view>
	</view>
</template>

<script>
	import empty from '@/components/empty.vue'
	import cowainaddlicensee from '@/components/cowain-add-license/components/cowain-add-license/cowain-add-license'
	export default {
		components: {
			cowainaddlicensee,
			empty
		},
		data() {
			return {
				sjList: [],
				searchShow: false,
				searList: [],
				ygserviceCount: 0,
				ygserviceNowCount: 0,
				yguserCount: 0,
				yguserNowCount: 0,
				userTypeName: '用户',
				khInfo: {
					userId: ''
				},
				wxList: [],
				tokenShow: false,
				userType: 2,
				carNo: '',
				userTypeList: [],
				cpList: ['', '', '', '', '', '', '', ''],
				cpLists: ['', '', '', '', '', '', '', ''],
				showLicenseDialog: false,
				cityShow: false,
				cityText: '请选择城市',
				keyWord: '',
				openIndex: -1,
				companyDistrict: '',
				companyServiceType: '',
				typeShow: false,
				latitude: '',
				longitude: '',
				covers: [],
				cityList: [],
				current: 1,
				list: [],
				page: 1,
				ordersCount: 0,
				ordersCount1: 0,
				ordersCount2: 0,
				ordersMoney: 0,
				ordersNowCount: 0,
				ordersNowMoney: 0,
				serviceCount: 0,
				sumMoney: 0,
				userCount: 0,
				userMoney: {
					sumMoney: 0
				},
				tuiguang: '',
				tuiguangImage: ''
			}
		},
		onShareAppMessage(res) {
			return {
				path: '/pages/index/index', //这是为了传参   onload(data){let id=data.id;} 
				title: this.tuiguang,
				imageUrl: this.tuiguangImage
			}
		},
		/*
		 * uniapp微信小程序分享页面到微信朋友圈
		 */
		onShareTimeline(res) {
			return {
				path: '/pages/index/index', //这是为了传参   onload(data){let id=data.id;} 
				title: this.tuiguang,
				imageUrl: this.tuiguangImage
			}
		},
		onLoad(e) {
			// #ifdef MP-WEIXIN
			if (e.scene) {
				const scene = decodeURIComponent(e.scene);
				this.$queue.setData('inviterCode', scene.split(',')[0]);
			}
			// #endif
			// 获取邀请码保存到本地
			if (e.invitation) {
				this.$queue.setData('inviterCode', e.invitation);
			}
			
			// #ifdef MP-WEIXIN
			if (e.phone) {
				this.savePhone(e.phone);
			}
			// #endif

			this.$Request.getT('/app/banner/selectBannerList?classify=7').then(res => {
				if (res.code == 0) {
					this.sjList = res.data;
				}
			});

			this.$Request.get('/app/common/type/101').then(res => {
				if (res.code == 0) {
					this.tuiguang = res.data.value;
				}
			});
			
			this.$Request.get('/app/common/type/1105').then(res => {
				if (res.code == 0) {
					this.tuiguangImage = res.data.value;
				}
			});
		},
		onShow() {

			let token = this.$queue.getData('token')
			if (token) {
				this.userTypeName = this.$queue.getData('userTypeName') ? this.$queue.getData('userTypeName') : '';
				this.userType = this.$queue.getData('userType') ? this.$queue.getData('userType') : 1;
				this.tokenShow = true;
				this.getWxCount();
				this.getUserInfo();
				this.page = 1
				this.getList();
			} else {
				this.cpList = this.cpLists;
				this.userTypeName = '用户'
				this.userType = 1;
				this.tokenShow = false;
				this.serviceCount = 0;
				this.serviceNowCount = 0;
				this.userCount = 0;
				this.userNowCount = 0;
				this.khInfo.userId = ''
				this.ordersCount = 0;
				this.ordersCount1 = 0;
				this.ordersCount2 = 0;
				this.ordersMoney = 0;
				this.ordersNowCount = 0;
				this.ordersNowMoney = 0;
				this.serviceCount = 0;
				this.sumMoney = 0;
				this.userCount = 0;
				this.userMoney.sumMoney = 0;
			}

			let cardNoSel = this.$queue.getData('cardNoSel')
			if (cardNoSel) {
				this.$queue.remove('cardNoSel')
				this.carNo = cardNoSel;
				this.cpList = this.carNo.split('')
				this.goSearchCarNo();
			}
		},
		methods: {
			savePhone(phone) {
				let token = this.$queue.getData('token');
				if (token) {
					return;
				}

				let that = this;
				// 1.wx获取登录用户code
				uni.login({
					provider: 'weixin',
					success: function(loginRes) {
						let data = {
							code: loginRes.code
						}
						
						that.$Request.get('/app/Login/wxLogin', data).then(res => {
							if (res.code == 0) {
								uni.setStorageSync('openId', res.data.open_id)
								uni.setStorageSync('unionId', res.data.unionId)
								uni.setStorageSync('sessionkey', res.data.session_key)
								let sendData = {
									openId: uni.getStorageSync('openId'),
									unionId: uni.getStorageSync('unionId'),
									userName: '游客',
									avatar: '',
									sex: '1', //性别
									phone: phone,
								};
								
								that.$Request.postJson('/app/Login/insertWxUser', sendData).then(async res => {
									if (res.code == 0) {
										uni.setStorageSync('token', res.token)
										uni.setStorageSync('userName', res.user.userName)
										uni.setStorageSync('avatar', res.user.avatar)
										uni.setStorageSync('phone', res.user.phone)
										uni.setStorageSync('sex', res.user.sex)
										uni.setStorageSync('userId', res.user.userId)
										uni.setStorageSync('openId', res.user.openId)
										uni.hideLoading();
									}
								})
						
							}
						})
						
					},
				});
			},
			showCP() {
				// this.showLicenseDialog = true
				this.goMyCustomer();
			},
			getWxCount() {
				let userId = this.$queue.getData('userId');
				if (this.userType == 2) {
					this.$Request.getT('/app/carOrders/selectCarOrdersCount?userId=' + userId).then(res => {
						if (res.code == 0) {
							this.ygserviceCount = res.data.serviceCount ? res.data.serviceCount : 0;
							this.ygserviceNowCount = res.data.serviceNowCount ? res.data.serviceNowCount : 0;
							this.yguserCount = res.data.userCount ? res.data.userCount : 0;
							this.yguserNowCount = res.data.userNowCount ? res.data.userNowCount : 0;
						}
					});
				}

				if (this.userType == 3) {
					this.$Request.getT('/app/carOrders/selectCarOrdersShareholderCount?userId=' + userId).then(res => {
						if (res.code == 0) {
							this.ordersCount = res.data.ordersCount ? res.data.ordersCount : 0;
							this.ordersCount1 = res.data.ordersCount1 ? res.data.ordersCount1 : 0;
							this.ordersCount2 = res.data.ordersCount2 ? res.data.ordersCount2 : 0;
							this.ordersMoney = res.data.ordersMoney ? res.data.ordersMoney : 0;
							this.ordersNowCount = res.data.ordersNowCount ? res.data.ordersNowCount : 0;
							this.ordersNowMoney = res.data.ordersNowMoney ? res.data.ordersNowMoney : 0;
							this.serviceCount = res.data.serviceCount ? res.data.serviceCount : 0;
							this.sumMoney = res.data.sumMoney ? res.data.sumMoney : 0;
							this.userCount = res.data.userCount ? res.data.userCount : 0;
							this.userMoney = res.data.userMoney;
						}
					});
				}

				if (this.userType == 4) {
					this.$Request.getT('/app/carOrders/selectCarOrdersShareholderCountByChannel?userId=' + userId).then(
						res => {
							if (res.code == 0) {
								this.ordersCount = res.data.ordersCount ? res.data.ordersCount : 0;
								this.ordersCount1 = res.data.ordersCount1 ? res.data.ordersCount1 : 0;
								this.ordersCount2 = res.data.ordersCount2 ? res.data.ordersCount2 : 0;
								this.ordersMoney = res.data.ordersMoney ? res.data.ordersMoney : 0;
								this.ordersNowCount = res.data.ordersNowCount ? res.data.ordersNowCount : 0;
								this.ordersNowMoney = res.data.ordersNowMoney ? res.data.ordersNowMoney : 0;
								this.serviceCount = res.data.serviceCount ? res.data.serviceCount : 0;
								this.sumMoney = res.data.sumMoney ? res.data.sumMoney : 0;
								this.userCount = res.data.userCount ? res.data.userCount : 0;
								this.userMoney = res.data.userMoney;
							}
						});
				}
			},
			chooseMsg() {
				//快速输入
				uni.showActionSheet({
					itemList: this.userTypeList,
					success: res => {
						this.userTypeName = this.userTypeList[res.tapIndex];
						this.$queue.setData('userTypeName', this.userTypeName)

						if (this.userTypeName === '用户') {
							this.userType = 1
						} else if (this.userTypeName === '员工') {
							this.userType = 2
						} else if (this.userTypeName === '股东') {
							this.userType = 3
						} else if (this.userTypeName === '渠道') {
							this.userType = 4
						}
						this.$queue.setData('userType', this.userType)
						this.searchShow = false
						this.khInfo.userId = ''
						this.cpList = this.cpLists
						this.carNo = ''

						this.ordersCount = 0;
						this.ordersCount1 = 0;
						this.ordersCount2 = 0;
						this.ordersMoney = 0;
						this.ordersNowCount = 0;
						this.ordersNowMoney = 0;
						this.serviceCount = 0;
						this.sumMoney = 0;
						this.userCount = 0;
						this.userMoney.sumMoney = 0;
						this.getWxCount();

						let phone = this.$queue.getData('phone');
						if (this.userTypeName === '用户' && !this.carNo) {
							this.$Request.getT('/app/carOrders/selectCarUserNameList?page=1&carUserPhone=' +
								phone + '&limit=10').then(red => {
								if (red.code == 0 && red.data) {
									if (red.data.records && red.data.records.length > 0) {
										this.carNo = red.data.records[0].carNo
										this.cpList = this.carNo.split('')
										this.goSearchCarNo();
									}
								}
							});
						}
					}
				});
			},
			clearItem() {
				this.searchShow = false
				this.khInfo.userId = ''
				this.cpList = this.cpLists
				this.carNo = ''
			},
			getUserInfo() {
				let userId = this.$queue.getData('userId');
				this.$Request.getT('/app/user/selectUserByUserId?userId=' + userId).then(res => {
					if (res.code == 0) {
						this.$queue.setData('avatar', res.data.avatar);
						this.$queue.setData('phone', res.data.phone);
						this.userTypeList = []

						if (res.data.roleType) {
							let addItem = ''
							if (res.data.roleType.indexOf('1') !== -1) {
								addItem = '用户'
								this.userTypeList.push(addItem)

								if (this.userTypeName === '') {
									this.userTypeName = '用户'
									this.$queue.setData('userTypeName', '用户')
									this.$queue.setData('userType', 1)
									this.userType = 1
								}

								if (this.userTypeName === '用户' && !this.carNo) {
									this.$Request.getT(
										'/app/carOrders/selectCarUserNameList?page=1&carUserPhone=' +
										res.data.phone + '&limit=10').then(red => {
										if (red.code == 0 && red.data) {
											if (red.data.records && red.data.records.length > 0) {
												this.carNo = red.data.records[0].carNo
												this.cpList = this.carNo.split('')
												this.goSearchCarNo();
											}
										}
									});
								}
							}
							if (res.data.roleType.indexOf('2') !== -1) {
								addItem = '员工'
								this.userTypeList.push(addItem)
								if (this.userTypeName === '') {
									this.userTypeName = '员工'
									this.$queue.setData('userTypeName', '员工')
									this.$queue.setData('userType', 2)
									this.userType = 2
								}
							}
							if (res.data.roleType.indexOf('3') !== -1) {
								addItem = '股东'
								this.userTypeList.push(addItem)
								if (this.userTypeName === '') {
									this.userTypeName = '股东'
									this.$queue.setData('userTypeName', '股东')
									this.$queue.setData('userType', 3)
									this.userType = 3
								}
							}

							if (res.data.roleType.indexOf('4') !== -1) {
								addItem = '渠道'
								this.userTypeList.push(addItem)
								if (this.userTypeName === '') {
									this.userTypeName = '渠道'
									this.$queue.setData('userTypeName', '渠道')
									this.$queue.setData('userType', 4)
									this.userType = 4
								}
							}
						} else {
							this.userTypeName = ''
							this.userType = 1
						}
					}
				});
			},
			toNavList: function(url) {
				if (this.tokenShow) {
					if (!url) {
						return;
					}
					uni.navigateTo({
						url
					});
				} else {
					uni.navigateTo({
						url: '/pages/public/login'
					});
				}
			},
			goAddCard() {
				if (this.tokenShow) {
					uni.navigateTo({
						url: '/pages/renzheng/index'
					});
				} else {
					uni.navigateTo({
						url: '/pages/public/login'
					});
				}
			},
			goWxDetail(item) {
				if (this.tokenShow) {
					uni.navigateTo({
						url: '/pages/index/wxDetail?carOrdersId=' + item.carOrdersId
					});
				} else {
					uni.navigateTo({
						url: '/pages/public/login'
					});
				}
			},
			goMyWxList() {
				if (this.tokenShow) {
					uni.navigateTo({
						url: '/pages/index/wxList'
					});
				} else {
					uni.navigateTo({
						url: '/pages/public/login'
					});
				}
			},
			goMyCustomer() {
				if (this.tokenShow) {
					uni.navigateTo({
						url: '/pages/index/myCustomer?type=2'
					});
				} else {
					uni.navigateTo({
						url: '/pages/public/login'
					});
				}
			},
			goSearchCarNo() {
				if (!this.tokenShow) {
					uni.navigateTo({
						url: '/pages/public/login'
					});
				}

				if (this.carNo) {
					this.searList = [];
					this.getsearchList()
					this.searchShow = true
					this.khInfo.userId = ''
				} else {
					this.$queue.showToast('请选择车牌号！')
					this.searchShow = false
					this.khInfo.userId = ''
				}
			},
			onSearchInput(e) {
				console.log(e, '输入的车牌')
				this.cpList = e;
				this.$forceUpdate()
			},
			//取消添加车牌
			cancelLicenseDialog() {
				this.showLicenseDialog = false;
			},
			//添加车牌成功
			okLicense(license) {
				this.carNo = license
				if (!this.carNo) {
					this.searchShow = false
					this.khInfo.userId = ''
				}
			},
			getsearchList() {
				let userId = this.$queue.getData('userId');

				this.$Request.getT('/app/carOrders/selectCarOrdersList?page=1&limit=10&search=' +
					this
					.carNo).then(res => {
					if (res.code == 0) {
						if (res.data && res.data.records.length > 0) {
							this.khInfo = res.data.records[0];
							this.wxList = res.data.records;
						}
					}
				});
			},
			getList() {
				let userId = this.$queue.getData('userId');
				var today = new Date();
				var year = today.getFullYear();
				var month = today.getMonth() + 1;
				var day = today.getDate();
				month = month < 10 ? '0' + month : month;
				day = day < 10 ? '0' + day : day;
				let ordersTime = year + "-" + month + "-" + day
				this.$Request.getT('/app/carOrders/selectCarOrdersList?page=' + this.page + '&limit=10&userId=' + userId +
						'&ordersTime=' + ordersTime)
					.then(res => {
						if (res.code == 0) {
							if (this.page == 1) {
								this.list = [];
							}

							res.data.records.forEach(d => {
								this.list.push(d);
							});
						}

						uni.stopPullDownRefresh()
					});
			},
			goDetail(companyId) {
				let token = this.$queue.getData('token');
				if (token) {
					uni.navigateTo({
						url: '/pages/index/enterpriseDetail?id=' + companyId
					});
				} else {
					uni.navigateTo({
						url: '/pages/public/login'
					});
				}
			},
			checkCurrent() {
				let that = this;
				this.page = 1;
				this.getList();
				if (this.current == 1) {
					uni.getLocation({
						type: 'gcj02', //返回可以用于uni.openLocation的经纬度
						success: function(res) {
							console.log(res)
							that.latitude = res.latitude;
							that.longitude = res.longitude;
						},
						fail(e) {
							uni.showModal({
								title: '温馨提示',
								content: '您的定位权限未开启，请开启后再来刷新操作吧！',
								showCancel: true,
								cancelText: '取消',
								confirmText: '确认',
								success: res => {
									if (res.confirm) {
										// #ifdef MP-WEIXIN
										uni.openSetting({ // 打开设置页
											success(rea) {
												console.log(rea.authSetting)
											}
										});
										// #endif
									}
								}
							});
						}
					});

					this.current = 2;
				} else {
					this.current = 1;
				}
			}
		},
		onPullDownRefresh() {
			this.page = 1
			this.getList();
		},
		onReachBottom() {
			this.page = this.page + 1
			this.getList();
		}
	}
</script>

<style lang="scss">
	page {
		background: #F7F7F7;
	}

	.top_rightview {
		position: absolute;
		z-index: 9;
		width: 100rpx;
		text-align: right;

		image {
			width: 10rpx;
			height: 34rpx;
			margin-right: 20rpx;
			margin-top: 6rpx;
		}

		.top_popuView {
			position: absolute;
			top: 60rpx;
			right: 28rpx;
			z-index: 99;
			min-width: 220rpx;
			min-height: 171rpx;
			background: #FFFFFF;
			box-shadow: 0px 6rpx 12rpx 0px rgba(126, 126, 126, 0.27);
			border-radius: 24rpx 0px 24rpx 24rpx;
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 28rpx;
			color: #666666;
		}
	}

	.box {
		width: 676upx;
		height: 120rpx;
		background: #1677FF;
		border-radius: 16upx 16upx 0px 0px;
		color: #FFFFFF;
		padding: 0upx 30upx;
		margin-top: 40upx;
	}

	.orderbox {
		width: 676upx;
		height: 153upx;
		background: #FAFAFA;
		border-radius: 16upx;
		display: flex;
		align-items: center;
		justify-content: space-between;
		text-align: center;
		padding: 0upx 30upx;
	}

	.list_view {
		width: 686rpx;
		margin: 0 auto;
		margin-top: 40rpx;

		.list_item {
			width: 686rpx;
			background: #FFFFFF;
			border-radius: 16rpx;
			margin-top: 20rpx;
			padding: 30rpx;

			.listItem_name {
				font-family: PingFang SC;
				font-weight: bold;
				font-size: 28rpx;
				color: #333333;
			}

			.listItem_carName {
				font-family: PingFang SC;
				font-weight: bold;
				font-size: 28rpx;
				color: #333333;
				width: 450rpx;
				overflow: hidden;
				text-overflow: ellipsis;
				white-space: nowrap;
			}

			.listItem_money {
				font-family: PingFang SC;
				font-weight: 800;
				font-size: 24rpx;
				color: #557EFD;
				margin-top: 10rpx;

				text {
					font-size: 34rpx;
				}
			}

			.listItem_time {
				font-family: PingFang SC;
				font-weight: 500;
				font-size: 24rpx;
				color: #999999;
			}

			image {
				width: 157rpx;
				height: 110rpx;
				border-radius: 14rpx;
			}
		}

		.list_title {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 28rpx;
			color: #333333;
			display: flex;
			justify-content: space-between;

			image {
				width: 9rpx;
				height: 15rpx;
			}
		}
	}

	.san_view {
		width: 686rpx;
		margin: 0 auto;
		margin-top: 20rpx;

		.lrcar_image {
			width: 333rpx;
			height: 260rpx;
		}

		.right_image {
			width: 333rpx;
			height: 120rpx;
		}
	}


	.topbg_view {
		width: 750rpx;
		height: 566rpx;
		background: linear-gradient(to bottom, #CCE1FF 0%, #CEEFF5 49%, #F7F7F7 100%);
	}

	.tpfg_view {
		width: 750rpx;
		margin-top: -566rpx;
		padding: 40rpx 40rpx 0rpx 34rpx;
	}

	.top_titleImage {
		width: 240rpx;
		height: 35rpx;
	}

	.top_addressImage {
		width: 24rpx;
		height: 28rpx;
	}

	.top_addressName {
		font-family: PingFang SC;
		font-weight: 500;
		font-size: 26rpx;
		color: #1C3744;
		margin-left: 10rpx;
	}

	.top_typeSelView {
		width: 126rpx;
		height: 46rpx;
		border-radius: 8rpx;
		border: 2rpx solid #1677FF;
		display: flex;
		align-items: center;
		padding: 0rpx 8rpx;
		font-family: PingFang SC;
		font-weight: 500;
		font-size: 24rpx;
		color: #1677FF;
		position: relative;
		z-index: 9;

		.top_personImage {
			width: 27rpx;
			height: 23rpx;
		}

		.top_downImage {
			margin-left: 10rpx;
			width: 14rpx;
			height: 8rpx;
			margin-top: 4rpx;
		}
	}

	.wxjl_view {
		font-family: PingFang SC;
		font-weight: 800;
		font-size: 30rpx;
		color: #292929;
	}

	.item_view {
		width: 686rpx;
		background: #FFFFFF;
		border-radius: 16rpx;
		margin: 0 auto;
		padding: 20rpx;
		margin-top: 40rpx;
		display: flex;
		justify-content: space-between;
	}

	.wxitem_view {
		width: 686rpx;
		background: #FFFFFF;
		border-radius: 16rpx;
		margin: 0 auto;
		margin-top: 30rpx;
		padding: 30rpx;

		.item_rightText {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 26rpx;
			color: #000000;
		}

		.item_leftText {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 26rpx;
			color: #1C3744;
			margin-top: 40rpx;
		}

		.carItem {
			width: 75rpx;
			height: 80rpx;
			background: #E6F0FA;
			border-radius: 4rpx;
			text-align: center;
			line-height: 80rpx;
			font-family: PingFang SC;
			font-weight: 800;
			font-size: 38rpx;
			color: #1C3744;
		}

		.wx_name {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 28rpx;
			color: #333333;
		}

		.wx_time {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 24rpx;
			color: #999999;
			margin-top: 14rpx;
		}

		.wx_money {
			font-family: PingFang SC;
			font-weight: 800;
			font-size: 34rpx;
			color: #557EFD;
			margin-top: 6rpx;

			text {
				font-size: 24rpx;
			}
		}
	}

	.items_view {
		width: 686rpx;
		background: #FFFFFF;
		border-radius: 16rpx;
		margin: 0 auto;
		padding: 30rpx 20rpx 40rpx;
		margin-top: 20rpx;
		display: flex;
		align-items: center;
		justify-content: space-between;

		.items_num {
			font-family: DINPro;
			font-weight: 500;
			font-size: 42rpx;
			color: #333333;
		}

		.items_text {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 24rpx;
			color: #333333;
		}
	}

	.item_cphView {
		width: 64rpx;
		height: 80rpx;
		background: #E6F0FA;
		border-radius: 4rpx;
		text-align: center;
		line-height: 80rpx;
	}

	.item_searchBtn {
		width: 95rpx;
		height: 80rpx;
		background: #1677FF;
		border-radius: 4rpx;
		text-align: center;
		font-family: PingFang SC;
		font-weight: 500;
		font-size: 22rpx;
		color: #FAFAFA;
		display: grid;
		justify-content: center;

		image {
			width: 30rpx;
			height: 34rpx;
			margin-top: 8rpx;
			margin-left: 6rpx;
		}
	}
</style>