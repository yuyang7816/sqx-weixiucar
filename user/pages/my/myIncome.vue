<template>
	<view style="padding-bottom: 60rpx;">
		<view class="bg">
			<view class="flex align-center padding">
				<view class="top_item">
					<view class="top_item_name">总金额</view>
					<view class="top_item_money">{{price}}</view>
				</view>
				<u-line color="#c7c7c7" length="56px" margin="2px" direction="col" />
				<!-- <u-line color="red"></u-line> -->
				<view class="top_item" style="margin-left: 40rpx;">
					<view class="top_item_name">待结算金额</view>
					<view class="flex align-center">
						<view class="top_item_money">{{money?money:'0.00'}}</view>
					</view>
				</view>
			</view>
			<view class="top_item_guize" @click="showPP">分红说明</view>
			<view class="top_item_bottom flex align-center">
				{{txMsg}}
			</view>
		</view>

		<view class="bg">
			<view class="flex padding margin-top-xs text-30 text-bold">提现记录</view>

			<view class="padding" style="padding-bottom: 0rpx;" v-for="(item,index) in list" v-if="list.length > 0">
				<view class="flex justify-between margin-bottom-sm">
					<view>
						<view class="item_name">{{item.title}}</view>
						<view class="item_time">{{item.createTime}}</view>
					</view>
					<!-- 现金收益 -->
					<block>
						<view class="item_money" v-if="item.type == 1">+{{item.money}}</view>
						<view class="item_money" v-else>-{{item.money}}</view>
					</block>

				</view>
				<u-line color="#EEEEEE" :hair-line="false" length="628rpx" direction="row" />
			</view>
			<empty v-if="list.length==0" margin-top="20" style="padding-bottom: 30rpx;" />
		</view>


		<!-- 规则说明弹窗 -->
		<u-popup :show="showRul" width="600" mode="center" round="14" @close="showRul = false">
			<view class="pp_view">
				<view class="rulTitle">
					规则说明
				</view>
				<scroll-view scroll-y="true" style="width: 100%;height: 440rpx;margin-top: 30rpx;">
					<view>
						<u-parse :content="rulTxt"></u-parse>
					</view>
				</scroll-view>
			</view>
		</u-popup>
	</view>
</template>

<script>
	import empty from '../../components/empty.vue'
	export default {
		components: {
			empty
		},
		data() {
			return {
				txMsg: '',
				rulTxt: '', //规则内容
				showRul: false, //是否显示规则内容弹窗
				list: [],
				barStyle: {
					background: '#00DD5E !important'
				},
				current: 0,
				tabList: [{
						name: '金币记录',
						classify: 1
					},
					{
						name: '现金记录',
						classify: 2
					}

				],
				money: 0, //余额
				price: 0, //金币余额
				page: 1,
				pages: 1,
				limit: 10,
				userType: ''
			}
		},
		onLoad() {
			this.userType = this.$queue.getData('userTypeName') ? this.$queue.getData('userTypeName') : '用户';
			this.getMoney()
			this.getMoneyList();

			//分红说明	1103
			this.$Request.get('/app/common/type/1103').then(res => {
				if (res.code == 0) {
					this.rulTxt = res.data.value;
				}
			});

			//提现文案说明	1104
			this.$Request.get('/app/common/type/1104').then(res => {
				if (res.code == 0) {
					this.txMsg = res.data.value;
				}
			});
		},
		onPullDownRefresh() {
			this.page = 1
			this.getMoney()
			this.getMoneyList();
		},
		onReachBottom() {
			this.page += 1
			this.getMoneyList()
		},
		methods: {
			showPP() {
				console.log(123)
				this.showRul = true
			},
			//获取现金记录
			getMoneyList() {
				let userId = this.$queue.getData('userId');
				let classify = 1;
				if (this.userType === '渠道') {
					classify = 3;
				}
				let data = {
					page: this.page,
					limit: this.limit,
					userId: userId,
					classify: classify
				}
				this.$Request.getT('/app/userMoney/queryUserMoneyDetails', data).then(res => {
					uni.stopPullDownRefresh()
					if (res.code == 0) {
						if (this.page == 1) {
							this.list = res.data.records
						} else {
							this.list = [...this.list, ...res.data.records]
						}
					}
				})
			},
			//获取余额
			getMoney() {
				let userId = this.$queue.getData('userId');
				if (this.userType === '股东') {
					this.$Request.getT('/app/carOrders/selectCarOrdersShareholderCount?userId=' + userId).then(res => {
						if (res.code == 0) {
							this.price = res.data.userMoney.sumMoney ? res.data.userMoney.sumMoney : 0
							this.money = res.data.userMoney.money ? res.data.userMoney.money : 0
						}
					});
				} else if (this.userType === '渠道') {
					this.$Request.getT('/app/carOrders/selectCarOrdersShareholderCountByChannel?userId=' + userId).then(
						res => {
							if (res.code == 0) {
								this.price = res.data.userMoney.channelSumMoney ? res.data.userMoney.channelSumMoney : 0
								this.money = res.data.userMoney.channelMoney ? res.data.userMoney.channelMoney : 0
							}
						});
				}
			}
		}
	}
</script>

<style lang="scss">
	page {
		background: #F5F7FF;
	}

	.pp_view {
		width: 500rpx;
		height: 600rpx;
		padding: 30rpx;

		.rulTitle {
			width: 100%;
			font-size: 32rpx;
			font-weight: bold;
			color: #333333;
			text-align: center;
		}
	}


	.rulCont {
		width: 100%;
		padding: 0 30rpx;
		margin-top: 30rpx;
	}

	.rulClose {
		width: 540rpx;
		height: 80rpx;
		border-radius: 40rpx;
		background-color: #00DD5E;
		margin: 50rpx auto;
		color: #FFFFFF;
		font-size: 30rpx;
		font-weight: bold;
	}

	.bg {
		width: 686rpx;
		// height: 299px;
		background: #FFFFFF;
		border-radius: 24rpx;
		margin: 0 auto;
		margin-top: 40rpx;
	}

	.item_money {
		font-family: PingFang SC;
		font-weight: bold;
		font-size: 28rpx;
		color: #333333;
	}

	.item_name {
		font-family: PingFang SC;
		font-weight: bold;
		font-size: 28rpx;
		color: #333333;
		width: 360rpx;
		// text-overflow: ellipsis;
		// white-space: nowrap;
		// overflow: hidden;
	}

	.item_time {
		font-family: PingFang SC;
		font-weight: 400;
		font-size: 24rpx;
		color: #999999;
		margin-top: 20rpx;
	}


	.top_item_bottom {
		width: 686rpx;
		height: 80rpx;
		background: #FFEDEE;
		border-radius: 0px 0px 24rpx 24rpx;
		font-family: PingFang SC;
		font-weight: 500;
		font-size: 24rpx;
		color: #EF2C25;
		padding: 0 20rpx;
	}

	.top_item_guize {
		width: 129rpx;
		height: 54rpx;
		background: #E6E6E6;
		border-radius: 27rpx 0px 0px 27rpx;
		text-align: center;
		line-height: 54rpx;
		font-family: PingFang SC;
		font-weight: 500;
		font-size: 24rpx;
		color: #666666;
		position: absolute;
		/* #ifdef H5 */
		top: -20rpx;
		/* #endif */
		/* #ifndef H5 */
		top: 20rpx;
		/* #endif */
		right: 0rpx;
	}

	.top_item {
		padding: 20rpx;
		flex: 1;


		.top_item_name {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 26rpx;
			color: #333333;
		}

		.top_item_qtx {
			width: 120rpx;
			height: 50rpx;
			background: #1677FF;
			border-radius: 25rpx;
			text-align: center;
			line-height: 50rpx;
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 24rpx;
			color: #FFFFFF;
			margin-left: 40rpx;
		}

		.top_item_money {
			font-family: DINPro;
			font-weight: bold;
			font-size: 50rpx;
			color: #333333;
			margin-top: 20rpx;
		}
	}
</style>