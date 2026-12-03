<template>
	<view style="padding-bottom: 160rpx;">

		<view class="search_view">
			<u-tabs :list="tabList" lineColor="#1677FF" :activeStyle="activeStyle" :scrollable="false"
				@click="selectCurr" :current="current" @change="change"></u-tabs>
		</view>

		<view v-if="compuList.length>0" class="list flex align-center justify-center">
			<view class="list-box">
				<view class="list-box-item" v-for="(item,index) in compuList" :key="index">
					<ticket :isJoinCode="item.status===1?true:false" :isType="isType" @goJoinCode="goJoinCode(item)"
						:weeks="item.weeks" :times="item.times" :isLimitTime="item.isLimitTime" :index="index"
						:teamRule="item.teamRule" :minHour="item.minHour" :type="item.type"
						:shopName="item.tearoom?item.tearoom.tearoomName:''" @useComp="useComp" :isUse="current"
						:couponName="item.couponName" :failureTime="item.failureTime" />
				</view>

			</view>
		</view>
		<empty v-if="compuList.length == 0" content="当前暂无记录" />
		<!-- 实物券核销码 -->
		<u-popup :show="showCdkCode" :round="24" closeable @close="closeCdkCode" :safeAreaInsetBottom="false"
			mode="center">
			<view class="showCdkCode">
				<view class="showCdkCode-title">
					核销券
				</view>
				<view v-if="urlCode" class="showCdkCode-code flex align-center justify-center">
					<uv-qrcode ref="qrcode" size="300rpx" :value="urlCode"></uv-qrcode>
				</view>
				<view class="showCdkCode-codetxt flex align-center justify-center">
					{{urlCode}}
					<view @click="copySdkCode(urlCode)">
						<u-icon name="/static/images/my/copy.png" color="#333333" size="20"></u-icon>
					</view>
				</view>
				<view class="showCdkCode-tips">
					请出示给店员进行核销
				</view>
			</view>
		</u-popup>
	</view>
</template>


<script>
	import empty from '@/components/empty.vue';
	import ticket from '@/components/ticket.vue';
	export default {
		components: {
			ticket,
			empty
		},
		data() {
			return {
				isType: 1,
				showCdkCode: false,
				activeStyle: {
					color: '#333333'
				},
				current: 0,
				tabList: [{
					name: '可使用'
				}, {
					name: '已使用'
				}, {
					name: '已失效'
				}],
				page: 0,
				limit: 10,
				compuList: [],
				urlCode: '',
				userId: ''
			}
		},
		onLoad(d) {
			if (d.userId) {
				this.userId = d.userId
			} else {
				this.userId = uni.getStorageSync('userId')
			}
			if (d.isType) {
				this.isType = d.isType
			}
			this.getList()
		},
		onReachBottom() {
			this.page += 1
			this.getList()
		},
		onPullDownRefresh() {
			this.page = 0
			this.getList()
		},
		methods: {
			//进入核销详情
			goJoinCode(item) {
				if (item.status != 1) {
					return
				}
				uni.navigateTo({
					url: '/my/jifen/info?couponUserId=' + item.couponUserId
				})
			},
			copySdkCode(sdkCode) {
				uni.setClipboardData({
					data: sdkCode,
					success() {
						uni.showToast({
							title: '核销码已复制'
						})
					}
				})
			},
			//关闭核销码弹窗
			closeCdkCode() {
				this.showCdkCode = false
				setTimeout(() => {
					this.urlCode = ''
				}, 100)
			},
			goPay() {
				uni.navigateTo({
					url: '/subpackage/payGroupBuying/payGroupBuying'
				})
			},
			//团购兑换
			duihuan() {
				uni.redirectTo({
					url: '/subpackage/platform/platform'
				})
			},
			selectCurr(e) {
				console.log(e)
				this.current = e.index
				this.page = 0
				this.compuList = []
				this.getList()
			},
			useComp(info) {
				// if (info.type == 3) { //实物券
				// 	this.urlCode = this.compuList[info.index].cdkCode
				// 	this.showCdkCode = true
				// } else {
				// 	uni.switchTab({
				// 		url: '/pages/index/index'
				// 	})
				// }
				let that = this
				uni.showModal({
					title: '提示',
					content: '确认核销吗？',
					confirmText: '确认',
					confirmColor: '#1677FF',
					complete(ret) {
						if (ret.confirm) {
							let data = {
								cdkCode: that.compuList[info.index].cdkCode
							}
							that.$Request.postT('/app/selfCouponUser/verificationCoupon', data).then(res => {
								if (res.status == 0) {
									uni.showToast({
										title: '已核销'
									})
									setTimeout(d =>{
										that.page = 0
										that.getList()
									},1500)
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
			getList() {
				let data = {
					page: this.page,
					size: this.limit,
					userId: this.userId,
					status: this.current + 1
				}
				if (this.isType == 1) {
					this.$Request.getT('/app/selfCouponUser/userList', data).then(res => {
						uni.stopPullDownRefresh()
						if (res.status == 0) {
							if (this.page == 0) {
								this.compuList = res.data.content
							} else {
								this.compuList = [...this.compuList, ...res.data.content]
							}

						}
					})
				}else if (this.isType == 3){
					this.$Request.getT('/app/selfCouponUser/list', data).then(res => {
						uni.stopPullDownRefresh()
						if (res.status == 0) {
							if (this.page == 0) {
								this.compuList = res.data.content
							} else {
								this.compuList = [...this.compuList, ...res.data.content]
							}
					
						}
					})
				}
			},
		}
	}
</script>


<style lang="scss">
	page {
		background: #F7F7F7;
	}

	.search_view {
		width: 750rpx;
		height: 100rpx;
		background: #FFFFFF;
		padding: 15rpx 30rpx;

		.search_input_view {
			width: 686rpx;
			height: 70rpx;
			background: #F5F5F5;
			border-radius: 35rpx;
		}
	}

	.showCdkCode {
		width: 500rpx;
		padding: 30rpx;

		.showCdkCode-title {
			text-align: center;
			font-size: 36rpx;
			font-weight: bold;
			color: #333333;
			margin-bottom: 30rpx;
		}

		.showCdkCode-code {
			width: 100%;
			height: 300rpx;
			margin-bottom: 30rpx;
		}

		.showCdkCode-codetxt {
			text-align: center;
			margin-top: 20rpx;
		}

		.showCdkCode-tips {
			text-align: center;
			color: #999999;
			font-size: 24rpx;
			margin-top: 20rpx;
		}
	}

	.list {
		width: 100%;
		height: auto;
		margin-top: 20rpx;

		.list-box {
			width: 686rpx;
			height: 100%;
		}

		.list-box-item {
			width: 100%;
			margin-bottom: 30rpx;
		}
	}

	::v-deep .u-navbar__content__title {
		color: #fff;
		font-weight: bold;
	}

	.bottomBtn {
		width: 100%;
		height: 140rpx;
		background-color: #FFFFFF;
		position: fixed;
		left: 0;
		bottom: 0;

		.bottomBtn-box {
			width: 686rpx;
			height: 100%;
		}

		.bottomBtn-box-item {
			width: 333rpx;
			height: 100rpx;
			border-radius: 50rpx;
			color: #ffffff;
			font-size: 30rpx;
		}
	}
</style>