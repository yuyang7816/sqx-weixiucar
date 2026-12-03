<template>
	<view style="padding-bottom: 60rpx;">
		<view class="search_view flex align-center">
			<u--input placeholder="搜索客户手机号" prefixIcon="search" border="none" class="search_input_view"
				prefixIconStyle="font-size: 22px;color: #909399;" v-model="keyWord" @confirm="setSearch"></u--input>
		</view>

		<view class="flex flex-wrap justify-between padding-lr top_view">
			<view class="lists_view" v-for="(item,index) in list" v-if="list.length > 0">
				<!-- <view class="list_name">{{item.carUserName}}</view>
				<view class="list_text">
					{{item.carUserPhone ? (item.carUserPhone.substring(0,3) + '****' + item.carUserPhone.substring(7,11)) : ''}}
				</view>
				<view class="list_text">{{item.carNo}}</view>
				<view class="list_text">余额：￥{{item.userMoneys ? item.userMoneys : 0}}</view>
				<view class="list_btn" @tap="updateMoney(item)">修改余额</view> -->

				<view class="flex align-center">
					<image :src="item.avatar ?item.avatar : '/static/logo.png'"></image>
					<view class="margin-left-sm">
						<view class="lists_name">{{item.userName}}</view>
						<view class="lists_text">
							{{item.phone ? (item.phone.substring(0,3) + '****' + item.phone.substring(7,11)) : ''}}
						</view>
					</view>
				</view>

				<view class="flex justify-between">
					<view class="money_item">
						<view><text>￥</text>{{item.userMoneys ? item.userMoneys : 0}}</view>
						<view class="money_name">
							<view class="money_update" @tap="goMx(item,1)">明细</view>
							<view class="margin-left-xs">余额</view>
							<view class="money_update margin-left-xs" @tap="updateMoney(item)">修改</view>
						</view>
					</view>
					<view class="money_item">
						<view>{{item.integralNum ? item.integralNum : 0}}</view>
						<view class="money_name">
							<view class="money_update" @tap="goMx(item,2)">明细</view>
							<view class="margin-left-xs">积分</view>
							<view class="money_update margin-left-xs" @tap="updateJf(item)">修改</view>
						</view>
					</view>
				</view>
				<view class="btn_view" @tap="goDhList(item)">查看兑换记录</view>

			</view>
			<empty v-if="list.length == 0" style="padding-top: 300rpx;width: 100%;"></empty>
		</view>

		<u-popup :show="showMoneyUpdate" width="600" mode="center" round="14" @close="showMoneyUpdate = false">
			<view class="showUp">
				<view class="showUp-title flex align-center justify-between">
					修改金额
					<u-radio-group :labelSize="12" activeColor="#1677FF" v-model="type" placement="row">
						<u-radio v-for="(item,index) in radioList" style="margin-left: 20rpx;" :key="index"
							labelColor="#333333" :label="item.label" :name="item.name">
						</u-radio>
					</u-radio-group>
				</view>
				<view class="showUp-inp flex align-center">
					<u-input class="input_text" type="number" placeholder="输入金额￥" placeholderStyle="color:#999999"
						color="#333333" border="none" v-model="money"></u-input>
				</view>
				<view class="showUp-title" style="margin-top: 40rpx;">
					修改说明
				</view>
				<view class="showUp-txt">
					<u-textarea style="border-radius: 24rpx;" height="180rpx" v-model="content"
						placeholder="详细描述修改原因"></u-textarea>
				</view>
				<view @click="submitSave()" class="showUp-btn flex align-center justify-center">
					确认修改
				</view>
			</view>
		</u-popup>

		<u-popup :show="showJfUpdate" width="600" mode="center" round="14" @close="showJfUpdate = false">
			<view class="showUp">
				<view class="showUp-title flex align-center justify-between">
					修改积分
					<u-radio-group :labelSize="12" activeColor="#1677FF" v-model="type" placement="row">
						<u-radio v-for="(item,index) in radioList" style="margin-left: 20rpx;" :key="index"
							labelColor="#333333" :label="item.label" :name="item.name">
						</u-radio>
					</u-radio-group>
				</view>
				<view class="showUp-inp flex align-center">
					<u-input type="number" placeholder="输入积分" placeholderStyle="color:#999999" color="#333333"
						border="none" v-model="jifenNum"></u-input>
				</view>
				<view class="showUp-title" style="margin-top: 40rpx;">
					修改说明
				</view>
				<view class="showUp-txt">
					<u-textarea style="border-radius: 24rpx;" height="180rpx" v-model="jfContent"
						placeholder="详细描述修改原因"></u-textarea>
				</view>
				<view @click="submitSaves()" class="showUp-btn flex align-center justify-center">
					确认修改
				</view>
			</view>
		</u-popup>
	</view>
</template>

<script>
	import empty from '@/components/empty.vue'
	export default {
		components: {
			empty
		},
		data() {
			return {
				jfContent: '',
				byUserId: '',
				content: '',
				money: '',
				jifenNum: '',
				type: 1, //1加 2减
				radioList: [{
						name: 1,
						label: '增加'
					},
					{
						name: 2,
						label: '减少'
					}
				],
				showMoneyUpdate: false,
				showJfUpdate: false,
				keyWord: '',
				list: [],
				page: 1
			}
		},
		onLoad(d) {
			this.getList();
		},
		methods: {
			goMx(item, type) {
				uni.navigateTo({
					url: '/my/user/moneyOrjifenDetail?userId=' + item.userId + '&type=' + type
				});
			},
			//确认改价
			submitSave() {
				if (!this.money) {
					uni.showToast({
						title: '请输入金额',
						icon: 'none'
					})
					return
				}
				if (this.money <= 0) {
					uni.showToast({
						title: '金额必须大于0',
						icon: 'none'
					})
					return
				}
				if (!this.content) {
					uni.showToast({
						title: '请输入修改原因',
						icon: 'none'
					})
					return
				}
				this.showMoneyUpdate = false;
				uni.showModal({
					title: '提示',
					content: '确认修改吗？',
					confirmColor: '#1EB05F',
					success: (ret) => {
						if (ret.confirm) {
							let data = {
								money: this.money,
								content: this.content,
								userId: this.byUserId,
								title: '员工修改余额',
								type: this.type,
							}
							this.$Request.postT('/app/user/updateUserMoney', data).then(
								res => {
									if (res.code == 0) {
										uni.showToast({
											title: '修改成功！'
										})
										setTimeout(d => {
											this.page = 1
											this.money = ''
											this.content = ''
											this.page = 1
											this.getList();
										}, 1500)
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
			//确认改积分
			submitSaves() {
				if (!this.jifenNum) {
					uni.showToast({
						title: '请输入积分',
						icon: 'none'
					})
					return
				}
				if (this.jifenNum <= 0) {
					uni.showToast({
						title: '金额必须大于0',
						icon: 'none'
					})
					return
				}
				if (!this.jfContent) {
					uni.showToast({
						title: '请输入修改原因',
						icon: 'none'
					})
					return
				}
				this.showJfUpdate = false;
				uni.showModal({
					title: '提示',
					content: '确认修改吗？',
					confirmColor: '#1EB05F',
					success: (ret) => {
						if (ret.confirm) {
							let data = {
								integral: this.jifenNum,
								content: this.jfContent,
								userId: this.byUserId,
								title: '员工修改积分',
								type: this.type,
							}
							this.$Request.postT('/app/integral/updateUserIntegral', data).then(
								res => {
									if (res.code == 0) {
										uni.showToast({
											title: '修改成功！'
										})
										setTimeout(d => {
											this.page = 1
											this.jifenNum = ''
											this.jfContent = ''
											this.page = 1
											this.getList();
										}, 1500)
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
			updateMoney(item) {
				this.showMoneyUpdate = true;
				this.byUserId = item.userId
			},
			goDhList(item) {
				uni.navigateTo({
					url: '/my/jifen/recordsList?isType=3&userId=' + item.userId
				});
			},
			updateJf(item) {
				this.showJfUpdate = true;
				this.byUserId = item.userId
			},
			setSearch() {
				this.page = 1
				this.getList();
			},
			getList() {
				this.$queue.showLoading('加载中...')

				let userId = this.$queue.getData('userId');
				this.$Request.getT('/app/user/selectUserList?page=' + this.page + '&phone=' + this
					.keyWord + '&limit=10&roleType=1').then(res => {
					uni.hideLoading();
					if (res.code == 0) {
						if (this.page == 1) {
							this.list = [];
						}

						res.data.list.forEach(d => {
							this.list.push(d);
						});
					}

					uni.stopPullDownRefresh()
				});
				// this.$Request.getT('/app/carOrders/selectCarUserNameList?page=' + this.page + '&search=' + this
				// 	.keyWord + '&limit=10').then(res => {
				// 	uni.hideLoading();
				// 	if (res.code == 0) {
				// 		if (this.page == 1) {
				// 			this.list = [];
				// 		}

				// 		res.data.records.forEach(d => {
				// 			this.list.push(d);
				// 		});
				// 	}

				// 	uni.stopPullDownRefresh()
				// });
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

	.money_item {
		width: 300rpx;
		text-align: center;
		margin: 30rpx 0rpx;
		font-size: 42rpx;
		font-weight: bold;

		text {
			font-size: 30rpx;
			font-weight: 500;
		}

		.money_name {
			width: 300rpx;
			font-size: 26rpx;
			font-weight: 500;
			display: flex;
			align-items: center;
			justify-content: center;
		}

		.money_update {
			text-decoration: underline;
			color: #1677FF;
		}
	}

	.btn_view {
		width: 630rpx;
		height: 80rpx;
		background: #1677FF;
		border-radius: 50rpx;
		text-align: center;
		line-height: 80rpx;
		font-family: PingFang SC;
		font-weight: 500;
		font-size: 24rpx;
		color: #FFFFFF;
		margin-top: 20rpx;
	}

	.showUp {
		width: 610rpx;
		border-radius: 24rpx;
		background-color: #FFFFFF;
		padding: 50rpx;

		.showUp-title {
			width: 100%;
			font-size: 28rpx;
			color: #333333;
			font-weight: 500;
		}

		.showUp-inp {
			width: 100%;
			height: 94rpx;
			// background-color: #cccccc;
			border: 1rpx solid #eeeeee;
			border-radius: 24rpx;
			margin-top: 20rpx;
			padding: 0 20rpx;
		}

		.showUp-txt {
			width: 100%;
			background-color: #9192AE;
			border-radius: 24rpx;
			margin-top: 20rpx;
		}

		.showUp-btn {
			width: 100%;
			height: 94rpx;
			background-color: #1677FF;
			font-size: 24rpx;
			color: #ffffff;
			margin-top: 32rpx;
			border-radius: 24rpx;
		}
	}

	.top_view {
		margin-top: 100rpx;
	}

	.lists_view {
		width: 686rpx;
		background: #FFFFFF;
		border-radius: 24rpx;
		padding: 30rpx;
		margin-top: 30rpx;

		image {
			width: 100rpx;
			height: 100rpx;
			border-radius: 50rpx;
		}

		.lists_name {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 30rpx;
			color: #000000;
			width: 330rpx;
			overflow: hidden;
			white-space: nowrap;
			text-overflow: ellipsis;
		}

		.lists_text {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 26rpx;
			color: #999999;
			width: 200rpx;
			overflow: hidden;
			white-space: nowrap;
			text-overflow: ellipsis;
			margin-top: 16rpx;
		}

		.lists_btn {
			width: 143rpx;
			height: 50rpx;
			background: #1677FF;
			border-radius: 25rpx;
			text-align: center;
			line-height: 50rpx;
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 24rpx;
			color: #FFFFFF;
			margin-top: 20rpx;
		}
	}

	.search_view {
		width: 750rpx;
		height: 100rpx;
		background: #FFFFFF;
		padding: 15rpx 30rpx;
		position: fixed;
		/* #ifdef MP-WEIXIN */
		top: 0rpx;
		/* #endif */
		/* #ifndef MP-WEIXIN */
		top: 86rpx;
		/* #endif */
		z-index: 999;

		.search_input_view {
			width: 686rpx;
			height: 70rpx;
			background: #F5F5F5;
			border-radius: 35rpx;
		}

		.u-input {
			width: 686rpx;
			height: 70rpx;
			background: #F5F5F5;
			border-radius: 100rpx !important;
			padding: 0rpx 20rpx !important;
		}
	}
</style>