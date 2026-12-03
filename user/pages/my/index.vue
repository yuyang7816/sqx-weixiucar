<template>
	<view class="content">
		<view class="top_view">
			<view class="flex align-center padding-lr-xl">
				<image :src="avatar" class="login_icon" @tap="goNav('/pages/my/userinfo')"></image>
				<view class="flex align-center" style="width: 550rpx;">
					<view class="margin-left-sm">
						<view class="login_name" @tap="goNav('/pages/my/userinfo')">{{userName}}</view>
					</view>
					<view class="top_typeSelView" v-if="tokenShow && userType">
						<image src="/static/person.png" class="top_personImage"></image>
						<view class="flex align-center">
							<view style="margin-left: 8rpx;">{{userType}}</view>
						</view>
					</view>
				</view>
			</view>
		</view>

		<view class="vip_view">

			<view class="items_vip flex justify-between align-center" @tap="goNav('/pages/my/myIncome')"
				v-if="(userType === '股东' || userType === '渠道')  && userMoney.userId">
				<view>
					<view class="items_title">我的收益</view>
					<view class="items_money" v-if="userType === '股东'">待结算：¥{{userMoney.money ? userMoney.money : 0}}
					</view>
					<view class="items_money" v-if="userType === '渠道'">
						待结算：¥{{userMoney.channelMoney ?userMoney.channelMoney : 0}}</view>
				</view>

				<view class="items_btn">去提现</view>
			</view>


			<view class="items_vip" @tap="goWxList" v-if="userType != '用户' && tokenShow">
				<view class="flex justify-between align-center">
					<view class="vip_text">我的维修</view>
					<view class="flex align-center">
						<view class="vip_more">查看全部</view>
						<u-icon name="arrow-right" color="#999999" size="12" style="margin-top: 6rpx;"></u-icon>
					</view>
				</view>

				<view class="flex align-center justify-between margin-top padding-lr">
					<view class="vip_item">
						<image src="/static/orderall.png"></image>
						<view>全部</view>
					</view>
					<view class="vip_item">
						<image src="/static/orderfb.png"></image>
						<view>服务中</view>
					</view>
					<view class="vip_item">
						<image src="/static/orderwc.png"></image>
						<view>已完成</view>
					</view>
				</view>
			</view>
		</view>

		<view class="item_view">
			<!-- <view class="flex align-center justify-between" @tap="goNav('/pages/my/invitationUser')">
				<view class="flex align-center">
					<image src="/static/fenxiang.png"></image>
					<view class="item_name">邀请好友</view>
				</view>
				<u-icon name="arrow-right" color="#999999" size="16"></u-icon>
			</view> -->
			<view class="flex align-center justify-between margin-bottom-xl" v-if="userType === '员工' && tokenShow && isUpdateMoney == 1"
				@tap="goNav('/my/user/userList')">
				<view class="flex align-center">
					<image src="/static/yonghuzhongxin.png"></image>
					<view class="item_name">用户中心</view>
				</view>
				<u-icon name="arrow-right" color="#999999" size="16"></u-icon>
			</view>
			<view class="flex align-center justify-between margin-bottom-xl" v-if="userType === '员工' && tokenShow"
				@tap="openCanmeCode">
				<view class="flex align-center">
					<image src="/static/saoyisao.png"></image>
					<view class="item_name">核销券码</view>
				</view>
				<u-icon name="arrow-right" color="#999999" size="16"></u-icon>
			</view>
			<view class="flex align-center justify-between margin-bottom-xl" v-if="userType === '用户' && tokenShow"
				@tap="goNav('/pages/my/money')">
				<view class="flex align-center">
					<image src="/static/qianbao.png"></image>
					<view class="item_name">我的钱包</view>
				</view>
				<u-icon name="arrow-right" color="#999999" size="16"></u-icon>
			</view>
			<view class="flex align-center justify-between margin-bottom-xl" v-if="userType === '用户' && tokenShow"
				@tap="goNav('/my/jifen/index')">
				<view class="flex align-center">
					<image src="/static/myjifen.png"></image>
					<view class="item_name">我的积分</view>
				</view>
				<u-icon name="arrow-right" color="#999999" size="16"></u-icon>
			</view>
			<view class="flex align-center justify-between margin-bottom-xl"
				v-if="userType === '员工' && tokenShow && isUpdateMoney == 1" @tap="goNav('/pages/my/userList')">
				<view class="flex align-center">
					<image src="/static/yuangong.png"></image>
					<view class="item_name">客户中心</view>
				</view>
				<u-icon name="arrow-right" color="#999999" size="16"></u-icon>
			</view>
			
			<view class="flex align-center justify-between margin-bottom-xl"
				v-if="userType === '员工' && tokenShow && isMasterOrders == 1" @tap="goNav('/pages/index/myCustomer?type=5')">
				<view class="flex align-center">
					<image src="/static/shifu.png"></image>
					<view class="item_name">师傅中心</view>
				</view>
				<u-icon name="arrow-right" color="#999999" size="16"></u-icon>
			</view>
			
			<view class="flex align-center justify-between" @tap="goChat">
				<view class="flex align-center">
					<image src="/static/kefu.png"></image>
					<view class="item_name">联系客服</view>
				</view>
				<u-icon name="arrow-right" color="#999999" size="16"></u-icon>
			</view>
			<view class="flex align-center justify-between margin-top-xl" @tap="goNav('/pages/feedback/index')">
				<view class="flex align-center">
					<image src="/static/yijian.png"></image>
					<view class="item_name">意见反馈</view>
				</view>
				<u-icon name="arrow-right" color="#999999" size="16"></u-icon>
			</view>
			<view class="flex align-center justify-between margin-top-xl" @tap="goNav('/pages/my/set')">
				<view class="flex align-center">
					<image src="/static/shezhi.png"></image>
					<view class="item_name">设置中心</view>
				</view>
				<u-icon name="arrow-right" color="#999999" size="16"></u-icon>
			</view>
		</view>

	</view>
</template>


<script>
	export default {
		data() {
			return {
				userType: '',
				tokenShow: false,
				wdNum: 0,
				avatar: '/static/logo.png',
				userName: '游客',
				companyName: '',
				timer: null,
				isUpdateMoney: 0,
				isMasterOrders: 0,
				companyInfo: {
					companyId: ''
				},
				userMoney: {
					userId: ''
				}
			}
		},
		onShareAppMessage(res) {
			return {
				path: '/pages/index/index?invitation=' + this.invitationCode, //这是为了传参   onload(data){let id=data.id;} 
				title: this.tuiguang

			}
		},
		/*
		 * uniapp微信小程序分享页面到微信朋友圈
		 */
		onShareTimeline(res) {
			return {
				path: '/pages/index/index?invitation=' + this.invitationCode, //这是为了传参   onload(data){let id=data.id;} 
				title: this.tuiguang

			}
		},
		onShow() {
			let token = this.$queue.getData('token')
			if (token) {
				this.userType = this.$queue.getData('userTypeName') ? this.$queue.getData('userTypeName') : '用户';
				this.tokenShow = true;
				this.getUserInfo();
			} else {
				this.userType = '用户';
				this.tokenShow = false;
				this.avatar = '/static/logo.png'
				this.userName = '游客'
				this.userMoney.userId = ''
				this.isUpdateMoney = 0
				this.isMasterOrders = 0
			}
		},
		methods: {
			//确认核销
			confirmBtn(cdkCode) {
				let that = this
				uni.showModal({
					title: '提示',
					content: '确认核销吗？',
					confirmText: '确认',
					confirmColor: '#1677FF',
					complete(ret) {
						if (ret.confirm) {
							let data = {
								cdkCode: cdkCode
							}
							that.$Request.postT('/app/selfCouponUser/verificationCoupon', data).then(res => {
								if (res.status == 0) {
									uni.showToast({
										title: '已核销'
									})
								} else {
									uni.showToast({
										title: res.msg,
										icon: 'none'
									})
								}
							})
						}
					}
				})
			},
			//扫码核销
			openCanmeCode() {
				let that = this
				uni.scanCode({
					onlyFromCamera: false,
					success: (res) => {
						console.log(res)
						//判断是否扫出了结果
						if (res.result) {
							that.confirmBtn(res.result)
						}
					},
					error: (res) => {
						uni.showToast({
							title: '二维码异常，请重新扫描',
							icon: 'none'
						})
						console.log('扫描二维码出现错误')
					}
				})
			},
			goWxList() {
				let userId = this.$queue.getData('userId');
				if (!userId) {
					uni.navigateTo({
						url: '/pages/public/login'
					});
					return;
				}
				if (this.userType === '股东' || this.userType === '渠道') {
					uni.navigateTo({
						url: '/pages/order/index'
					});
				} else {
					uni.navigateTo({
						url: '/pages/index/wxList'
					});
				}
			},
			goChat() {
				let kefu = this.$queue.getData('kefu'); // 用户端联系方式 1 手机号 2企业微信 
				let kefuPhone = this.$queue.getData('kefuPhone');
				let token = this.$queue.getData('token')
				if (token) {
					if (kefu == 1) {
						uni.makePhoneCall({
							phoneNumber: kefuPhone //仅为示例
						});
					} else if (kefu == 2) {
						// #ifdef MP-WEIXIN
						let that = this
						try {
							wx.openCustomerServiceChat({
								extInfo: {
									url: that.$queue.getData('kefuUrl')
								},
								corpId: that.$queue.getData('kefuAppId'),
								success(res) {},
								fail(res) {
									console.error(res)
								}
							})
						} catch (error) {
							console.error("catchcatch" + error)
							uni.showToast({
								title: '请更新至微信最新版本'
							});
						}
						// #endif
						// #ifndef MP-WEIXIN
						let url = this.$queue.getData('kefuUrl');
						if (url.indexOf('/pages/') !== -1 || url.indexOf('/my/') !== -1) {
							uni.navigateTo({
								url
							});
						} else {
							//#ifndef H5
							uni.navigateTo({
								url: '/pages/index/webView?url=' + url
							});
							//#endif
							//#ifdef H5
							window.location.href = url;
							//#endif
						}
						// #endif
					} else if (kefu == 3) {
						uni.navigateTo({
							url: '/pages/my/customer'
						});
					}
				} else {
					uni.showModal({
						title: '提示',
						content: '您还未登录,请先登录',
						success: function(res) {
							if (res.confirm) {
								console.log('用户点击确定');
								uni.navigateTo({
									url: '/pages/public/login'
								})
							} else if (res.cancel) {
								console.log('用户点击取消');
							}
						}
					})
				}
			},
			getUserInfo() {
				let userId = this.$queue.getData('userId');
				if (!userId) {
					uni.navigateTo({
						url: '/pages/public/login'
					});
					return;
				}
				this.$Request.getT('/app/user/selectUserByUserId?userId=' + userId).then(res => {
					if (res.code == 0) {
						this.avatar = res.data.avatar ? res.data.avatar : '/static/logo.png';
						this.userName = res.data.userName ? res.data.userName : '游客';
						this.isUpdateMoney = res.data.isUpdateMoney ? res.data.isUpdateMoney : 0;
						this.isMasterOrders = res.data.isMasterOrders ? res.data.isMasterOrders : 0;
						this.$queue.setData('avatar', res.data.avatar);
					}
				});

				if (this.userType === '股东') {
					this.$Request.getT('/app/carOrders/selectCarOrdersShareholderCount?userId=' + userId).then(res => {
						if (res.code == 0) {
							this.userMoney = res.data.userMoney;
						}
					});
				} else if (this.userType === '渠道') {
					this.$Request.getT('/app/carOrders/selectCarOrdersShareholderCountByChannel?userId=' + userId).then(
						res => {
							if (res.code == 0) {
								this.userMoney = res.data.userMoney;
							}
						});
				}
			},
			goNav(url) {
				let token = this.$queue.getData('token')
				if (token) {
					uni.navigateTo({
						url
					});
				} else {
					uni.navigateTo({
						url: '/pages/public/login'
					});
				}
			},
			goRZ() {
				let token = this.$queue.getData('token')
				if (token) {

					if (this.companyInfo && this.companyInfo.companyId) {
						uni.navigateTo({
							url: '/pages/renzheng/index'
						})
					} else {
						uni.navigateTo({
							url: '/pages/renzheng/rzType'
						})
					}

				} else {
					uni.navigateTo({
						url: '/pages/public/login'
					});
				}
			},
			goSet() {
				uni.navigateTo({
					url: '/pages/my/set'
				});
			},
			goFeedBack() {
				uni.navigateTo({
					url: '/pages/feedback/index'
				});
			},
			goBM() {
				uni.navigateTo({
					url: '/pages/activity/mySignUp'
				});
			}
		}
	}
</script>


<style lang="scss">
	page {
		background-color: #F7F7F7;
	}

	.weidu {
		background: red;
		display: inline-block;
		color: #FFFFFF;
		// padding: 4rpx 15rpx;
		padding: 0rpx 8rpx;
		border-radius: 48%;
		font-size: 24rpx;
		position: absolute;
		top: -10rpx;
		right: 0rpx;
	}

	.item_view {
		width: 686rpx;
		background: #FFFFFF;
		border-radius: 24rpx;
		margin: 0 auto;
		margin-top: 30rpx;
		padding: 40rpx 30rpx;

		.item_name {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 28rpx;
			color: #2E2E2E;
			margin-left: 20rpx;
		}

		image {
			width: 45rpx;
			height: 45rpx;
		}
	}

	.vip_view {
		width: 686rpx;
		margin: 0 auto;
		margin-top: -140rpx;
		position: relative;

		.items_vip {
			background: #FFFFFF;
			border-radius: 16rpx;
			padding: 30rpx;
			width: 686rpx;
			margin: 0 auto;
			margin-bottom: 30rpx;

			.items_title {
				font-family: Source Han Sans CN;
				font-weight: 500;
				font-size: 32rpx;
				color: #2F2F2F;
			}

			.items_money {
				font-family: PingFang SC;
				font-weight: 500;
				font-size: 26rpx;
				color: #FF6218;
				margin-top: 10rpx;
			}

			.items_btn {
				width: 152rpx;
				height: 64rpx;
				background: #1677FF;
				border-radius: 32rpx;
				text-align: center;
				line-height: 64rpx;
				font-family: Source Han Sans CN;
				font-weight: 500;
				font-size: 26rpx;
				color: #FFFFFF;
			}
		}

		.vip_item {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 26rpx;
			color: #666666;
			text-align: center;

			image {
				width: 52rpx;
				height: 52rpx;
			}
		}

		.vip_text {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 28rpx;
			color: #333333;
		}

		.vip_more {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 24rpx;
			color: #666666;
		}
	}

	.top_view {
		width: 750rpx;
		height: 420rpx;
		background: linear-gradient(to bottom, #CCE1FF 0%, #CEEFF5 49%, #F7F7F7 100%);
		padding-top: 140rpx;

		.login_type {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 24rpx;
			color: #FF8D50;
			margin-top: 14rpx;
		}

		.login_name {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 32rpx;
			color: #000000;
		}

		.top_typeSelView {
			width: 100rpx;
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
			margin-left: 20rpx;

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

		.login_icon {
			width: 100rpx;
			height: 100rpx;
			border-radius: 50rpx;
		}
	}
</style>