<template>
	<view>
		<view class="list flex align-center justify-center" @click.stop.prevent="goJoinCode">
			<view class="list-box">
				<image src="/static/yhqBgimg.png" mode=""></image>
				<view class="list-box-info flex align-center justify-between">
					<view class="list-box-info-l">
						<view class="list-box-info-l-title">
							{{couponName}}
							<text v-if="type !=3 && minHour>0">（{{minHour}}小时可用）</text>
						</view>
						<view class="list-box-info-l-time" v-if="isUsePay==false">
							有效期至{{failureTimes}}
						</view>
						<view class="list-box-info-l-time" v-if="isUsePay==true">
							有效期{{validDay}}天
						</view>
						<view class="list-box-info-l-line"></view>
						<view class="list-box-info-l-shop flex align-center">
							<view v-if="teamRule" @click.stop.prevent="showXz = true" class="flex align-center"
								style="color: #1677FF;">
								使用规则
								<view class="" style="margin-left: 10rpx;">
									<u-icon name="arrow-down" color="#1677FF" size="16"></u-icon>
								</view>
							</view>
						</view>
					</view>
					<block>
						<block v-if="isType==3 && isJoinCode">
							<view @click.stop.prevent="useComp"
								class="list-box-info-r flex align-center justify-center">
								核销
							</view>
						</block>
						<block v-else>
							<view class="">
								<view v-if="isJoinCode" @click.stop.prevent="goJoinCode" style="margin-top: 10rpx;"
									class="list-box-info-r flex align-center justify-center">
									详情
								</view>
							</view>
						</block>

						<!-- <view v-if="isUse+1 == 2" style="background-color: #121212;"
							class="list-box-info-r flex align-center justify-center">
							已使用
						</view>
						<view v-if="isUse+1 == 3" style="background-color: #121212;"
							class="list-box-info-r flex align-center justify-center">
							已过期
						</view> -->
					</block>

					<!-- <view class="" style="text-align: center;" v-if="isUsePay == true">
						<view class="list-box-info-r-money">
							<view class="list-box-info-r-money-t">
								<text>¥</text>{{lessMoney}}
							</view>
							<view class="list-box-info-r-money-b">
								¥{{minMoney}}
							</view>
						</view>
						<view @click.stop.prevent="payComp" style="background-color: #121212;margin-top: 20rpx;"
							class="list-box-info-r flex align-center justify-center">
							购买
						</view>
					</view> -->

				</view>
			</view>
		</view>
		<u-popup :round="20" :safeAreaInsetBottom="false" closeable :show="showXz" @close="closeXz" mode="center">
			<view class="showXz">
				<view class="showXz-title">
					使用规则
				</view>
				<block v-if="teamRule">
					<!-- <view class="showXz-titles">
						使用规则
					</view> -->
					<view class="showXz-contont">
						{{teamRule}}
						<text v-if="isLimitTime == 1">
							，该优惠券只能在星期{{weeks}}的{{times}}时间段使用
						</text>
					</view>
				</block>
			</view>
		</u-popup>
	</view>
</template>


<script>
	export default {
		props: {
			index: {
				type: Number,
				default: 0
			},
			//优惠券类型 1:团购圈 2:优惠券 3:实物券
			type: {
				type: Number,
				default: 0
			},
			//优惠券id
			couponIssueId: {
				type: Number,
				default: 0
			},
			//门店名称
			shopName: {
				type: String,
				default: ''
			},
			//有效期
			validDay: {
				type: Number,
				default: 0
			},
			//现价
			lessMoney: {
				type: Number,
				default: 0
			},
			//原价
			minMoney: {
				type: Number,
				default: 0
			},
			//是否是购买
			isUsePay: {
				type: Boolean,
				default: false
			},
			//有效期
			failureTime: {
				type: String,
				default: ''
			},
			//优惠券名称
			couponName: {
				type: String,
				default: ''
			},
			//使用状态
			isUse: {
				type: Number,
				default: 0
			},
			minHour: {
				type: String || Number,
				default: ''
			},
			padding: {
				type: String,
				default: ''
			},
			//使用规则
			teamRule: {
				type: String,
				default: ''
			},
			//是否是特定时间优惠券 1:是，2:否
			isLimitTime: {
				type: Number,
				default: 2
			},
			//可使用的时间段
			times: {
				type: String,
				default: ''
			},
			//可使用的星期
			weeks: {
				type: String,
				default: ''
			},
			//是否是默认核销
			isType: {
				type: Number,
				default: -1
			},
			//是否可以进入核销详情
			isJoinCode: {
				type: Boolean,
				default: false
			}
		},
		data() {
			return {
				showXz: false
			}
		},
		computed: {
			failureTimes() {
				return this.failureTime.substring(0, 10)
			}
		},
		methods: {
			//是否可以进入核销详情
			goJoinCode() {
				if (this.isUsePay) { //如果是购买直接返回
					return
				}
				if (this.isType === 3) {
					return
				}
				if (!this.isJoinCode) {
					return
				}
				this.$emit('goJoinCode')
			},
			closeXz() {
				this.showXz = false
			},
			//使用规格
			useRule() {
				this.$emit('useRule', this.couponIssueId)
			},
			//购买团购券
			payComp() {
				this.$emit('payComp', this.couponIssueId)
			},
			//立即使用
			useComp() {
				let data = {
					type: this.type,
					index: this.index
				}
				this.$emit('useComp', data)
			},
		}

	}
</script>


<style lang="scss" scoped>
	.list {
		width: 100%;
		height: auto;

		.list-box {
			width: 686rpx;
			height: 228rpx;
			position: relative;

			image {
				width: 100%;
				height: 100%;
			}
		}

		.list-box-info {
			position: absolute;
			width: 100%;
			height: 228rpx;
			top: 0;
			left: 0;
			padding: 0 30rpx;

			.list-box-info-l {
				width: 428rpx;

				.list-box-info-l-title {
					color: #000000;
					font-size: 30rpx;
					font-weight: bold;
				}

				.list-box-info-l-time {
					color: #666666;
					font-size: 26rpx;
					margin-top: 10rpx;
				}

				.list-box-info-l-line {
					width: 100%;
					border-bottom: 1px dashed #D7D0C8;
					margin-top: 20rpx;
				}

				.list-box-info-l-shop {
					color: #666666;
					font-size: 24rpx;
					margin-top: 20rpx;
				}
			}

			.list-box-info-r-money-t {
				color: #FF6B00;
				font-size: 54rpx;

				text {
					font-size: 34rpx;
				}
			}

			.list-box-info-r-money-b {
				color: #666666;
				font-size: 24rpx;
				text-decoration-line: line-through;
			}

			.list-box-info-r {
				background-color: #1677FF;
				color: #ffffff;
				font-size: 24rpx;
				width: 128rpx;
				height: 54rpx;
				border-radius: 27rpx;
			}
		}
	}

	.showXz {
		width: 600rpx;
		height: auto;
		padding: 30rpx 50rpx;

		.showXz-title {
			text-align: center;
			font-size: 32rpx;
			font-weight: bold;
			margin-bottom: 40rpx;
		}

		.showXz-titles {
			font-size: 30rpx;
			font-weight: bold;
		}

		.showXz-contont {
			padding: 20rpx 0;
		}
	}
</style>