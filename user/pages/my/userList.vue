<template>
	<view style="padding-bottom: 60rpx;">
		<view class="search_view flex align-center">
			<u--input placeholder="搜索客户名/手机号/车牌号" prefixIcon="search" border="none" class="search_input_view"
				prefixIconStyle="font-size: 22px;color: #909399;" v-model="keyWord" @confirm="setSearch"></u--input>
		</view>

		<view class="flex flex-wrap justify-between padding-lr top_view">
			<view class="list_view" v-for="(item,index) in list" v-if="list.length > 0">
				<view class="list_name">{{item.carUserName}}</view>
				<view class="list_text">
					{{item.carUserPhone ? (item.carUserPhone.substring(0,3) + '****' + item.carUserPhone.substring(7,11)) : ''}}
				</view>
				<view class="list_text">{{item.carNo}}</view>
				<view class="list_text">余额：￥{{item.userMoneys ? item.userMoneys : 0}}</view>
				<view class="list_btn" @tap="updateMoney(item)">修改余额</view>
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
					<u-input type="number" placeholder="输入金额￥" placeholderStyle="color:#999999" color="#333333"
						border="none" v-model="money"></u-input>
				</view>
				<view class="showUp-title" style="margin-top: 40rpx;">
					修改说明
				</view>
				<view class="showUp-txt">
					<u-textarea style="border-radius: 24rpx;" border="none" height="180rpx" v-model="content"
						placeholder="详细描述修改原因"></u-textarea>
				</view>
				<view @click="submitSave()" class="showUp-btn flex align-center justify-center">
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
				byUserId: '',
				content: '',
				money: '',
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
				keyWord: '',
				list: [],
				page: 1
			}
		},
		onLoad(d) {
			this.getList();
		},
		methods: {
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
			updateMoney(item) {
				this.showMoneyUpdate = true;
				this.byUserId = item.userId
			},
			setSearch() {
				this.page = 1
				this.getList();
			},
			getList() {
				this.$queue.showLoading('加载中...')
				this.$Request.getT('/app/carOrders/selectCarUserNameList?page=' + this.page + '&search=' + this
					.keyWord + '&limit=10').then(res => {
					uni.hideLoading();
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

	.list_view {
		width: 333rpx;
		background: #FFFFFF;
		border-radius: 24rpx;
		padding: 30rpx;
		margin-top: 30rpx;

		.list_name {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 30rpx;
			color: #000000;
			width: 200rpx;
			overflow: hidden;
			white-space: nowrap;
			text-overflow: ellipsis;
		}

		.list_text {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 26rpx;
			color: #999999;
			width: 270rpx;
			overflow: hidden;
			white-space: nowrap;
			text-overflow: ellipsis;
			margin-top: 16rpx;
		}

		.list_btn {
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
	}

	.u-input {
		width: 686rpx;
		height: 70rpx;
		// background: #F5F5F5;
		border-radius: 100rpx !important;
		padding: 0rpx 20rpx !important;
	}
</style>