<template>
	<view>
		<view class="box">
			<view class="boxbg">
				<view class="boxbg_tit">总资产(元)</view>
				<view class="boxbg_price">{{money}} <text>元</text></view>
			</view>

		</view>

		<view class="box margin-top-sm">
			<view class="head">
				<view class="head_line"></view>
				<view class="head_tit">账单明细</view>
			</view>
			<view style="width: 100%;height: 1rpx;background: #E6E6E6;margin: 20rpx 0;"></view>

			<view class="itembox" v-for="(item,index) in list" :key="index">
				<view class="itemboxleft">
					<view class="itemboxleft_tit">{{item.title}}</view>
					<view class="itemboxleft_tit margin-top-sm">{{item.content}}</view>
					<view class="itemboxleft_data margin-top-sm">{{item.createTime}}</view>
				</view>
				<view class="itembox_price">
					<text v-if="item.type == 1">+</text>
					<text v-if="item.type == 2">-</text>
					{{item.money}}
				</view>
			</view>
			<empty v-if="list.length==0" content="暂无明细"></empty>
		</view>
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
				money: 0,
				list: [],
				page: 1,
				limit: 10
			}
		},
		onLoad() {
			this.getlist();
			this.getMoney();
		},
		methods: {
			getMoney() {
				let userId = uni.getStorageSync('userId')
				this.$Request.getT('/app/carOrders/selectCarOrdersShareholderCount?userId=' + userId).then(res => {
					if (res.code == 0 && res.data && res.data.userMoney) {
						this.money = res.data.userMoney.userMoneys ? res.data.userMoney.userMoneys : 0;
					} else {
						this.money = 0
					}
				});
			},
			getlist() {
				let userId = this.$queue.getData('userId');
				let data = {
					page: this.page,
					limit: this.limit,
					userId: userId,
					classify: 2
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
		},
		onPullDownRefresh() {
			this.page = 1;
			this.getlist();
		},
		onReachBottom() {
			this.page += 1
			this.getlist();
		}
	}
</script>

<style lang="scss">
	page {
		background: #F5F5F5;
	}

	.box {
		background: #FFFFFF;
		padding: 30rpx;
	}

	.boxbg {
		height: 312rpx;
		background: #1677FF;
		border-radius: 16rpx;
		display: flex;
		align-items: center;
		justify-content: center;
		flex-direction: column;

		.boxbg_tit {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 32rpx;
			color: #FFFFFF;
		}

		.boxbg_price {
			font-family: DINPro;
			font-weight: 500;
			font-size: 68rpx;
			color: #FFFFFF;

			text {
				font-size: 30rpx;
			}
		}

		.boxbg_ljtx {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 28rpx;
			color: #FFFFFF;

		}
	}

	.boxbot {
		display: flex;
		align-items: center;
		justify-content: space-between;
		margin-top: 30rpx;

		.boxbot_left {

			.boxbot_lefttit {
				font-family: PingFang SC;
				font-weight: 500;
				font-size: 28rpx;
				color: #333333;
			}

			.boxbot_leftnum {
				font-family: DINPro;
				font-weight: 500;
				font-size: 48rpx;
				color: #333333;
			}
		}

		.boxbot_tx {
			width: 160rpx;
			height: 70rpx;
			background: #f6317a;
			border-radius: 8rpx;
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 32rpx;
			color: #FFFFFF;
			display: flex;
			align-items: center;
			justify-content: center;
		}
	}

	.head {
		display: flex;
		align-items: center;

		.head_line {
			width: 6rpx;
			height: 32rpx;
			background: #1677FF;
			margin-right: 15rpx;
		}

		.head_tit {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 32rpx;
			color: #333333;
		}
	}

	.itembox {
		display: flex;
		align-items: center;
		justify-content: space-between;
		margin-bottom: 30rpx;

		.itemboxleft {

			.itemboxleft_tit {
				font-family: PingFang SC;
				font-weight: bold;
				font-size: 28rpx;
				color: #333333;
			}

			.itemboxleft_data {
				font-family: PingFang SC;
				font-weight: 400;
				font-size: 24rpx;
				color: #999999;
			}
		}

		.itembox_price {
			font-family: DINPro;
			font-weight: 500;
			font-size: 38rpx;
			color: #333333;
		}
	}
</style>