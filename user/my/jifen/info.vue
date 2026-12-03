<template>
	<view>
		<view class="infoItem flex align-center justify-center" style="padding-top: 100rpx;">
			<view class="infoItem-box flex align-center justify-center" style="font-size: 32rpx; font-weight: bold;">
				{{couponInfo.status===1?'待核销':(couponInfo.status===2?'已核销':'已失效')}}
			</view>
		</view>
		<view v-if="urlCode && couponInfo.status===1" class="qrCode flex align-center justify-center">
			<view class="qrCode-box">
				<!-- <uv-qrcode ref="qrcode" size="300rpx" :value="urlCode"></uv-qrcode> -->
				
				<tkiQrcode ref="qrcode" :val="urlCode" :size="300" background="#fff" foreground="#000" pdground="#000" :onval="true"
				 :loadMake="true"></tkiQrcode>
			</view>
		</view>
		<view class="qrCodeValue flex align-center justify-center">
			{{urlCode}}
			<view @click="copySdkCode(urlCode)">
				<u-icon name="file-text" color="#ffffff" size="20"></u-icon>
			</view>
		</view>
		<view class="qrCodeValue flex align-center justify-center" style="margin-top: 20rpx;">
			请出示给店员核销
		</view>
		<view class="infoItem flex align-center justify-center" style="margin-top: 100rpx;">
			<view class="infoItem-box" style="font-size: 32rpx; font-weight: bold;">
				券信息
			</view>
		</view>
		<view class="infoItem flex align-center justify-center" style="margin-top: 30rpx;">
			<view class="infoItem-box">
				券名称：{{couponInfo.couponName?couponInfo.couponName:''}}
			</view>
		</view>
		<view v-if="couponInfo.failureTime" class="infoItem flex align-center justify-center"
			style="margin-top: 30rpx;">
			<view class="infoItem-box">
				有效期：有效期至{{couponInfo.failureTime}}
			</view>
		</view>
		<view class="infoItem flex align-center justify-center" style="margin-top: 30rpx;">
			<view class="infoItem-box" v-if="couponInfo.tearoom">
				适用门店：适用于{{couponInfo.tearoom.tearoomName}}
			</view>
			<view class="infoItem-box" v-else>
				适用门店：所有门店通用
			</view>
		</view>
		<view class="infoItem flex align-center justify-center" style="margin-top: 100rpx;">
			<view class="infoItem-box" style="font-size: 32rpx; font-weight: bold;">
				使用规则
			</view>
		</view>
		<view class="infoItem flex align-center justify-center" style="margin-top: 30rpx;">
			<view class="infoItem-box">
				{{couponInfo.teamRule?couponInfo.teamRule:'暂无'}}
			</view>
		</view>

	</view>
</template>

<script>
	import tkiQrcode from '@/components/tki-qrcode/tki-qrcode.vue';
	export default {
		components: {
			tkiQrcode,
		},
		data() {
			return {
				couponUserId: '',
				urlCode: '',
				couponInfo: {},
				inter: null,
				isShowModal: false, //是否正在弹窗
			};
		},
		onLoad(option) {
			if (option.couponUserId) {
				this.couponUserId = option.couponUserId
				this.getCouponInfo()
				// this.inter = setInterval(() => {
				// 	if (this.isShowModal === false) { //没有在弹窗的时候查询详情
				// 		this.getCouponInfo()
				// 	}
				// }, 1000)
			}
		},
		onUnload() {
			clearInterval(this.inter)
			this.inter = null
		},
		methods: {
			qrR(path) {
				this.urlCode = path;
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
			//重制提示
			updateErrorMsg() {
				let data = {
					couponUserId: this.couponUserId,
				}
				this.$Request.postT('/app/selfCouponUser/updateErrorMsg', data).then(res => {
					if (res.status == 0) {
						this.isShowModal = false
					} else {
						this.isShowModal = false
						uni.showToast({
							title: res.msg,
							icon: 'none'
						})
					}
				})
			},
			//查询优惠券详情
			getCouponInfo() {
				let data = {
					id: this.couponUserId
				}
				this.$Request.getT('/app/selfCouponUser/find', data).then(res => {
					if (res.status == 0) {
						this.urlCode = res.data.cdkCode
						this.couponInfo = res.data
						if (res.data.errorMsg) { //如果有提示就弹框提醒
							this.isShowModal = true
							let that = this
							uni.showModal({
								title: '提示',
								content: res.data.errorMsg,
								showCancel: false,
								complete(ret) {
									if (ret.confirm) {
										that.updateErrorMsg()
									}
								}
							})
						} else {
							this.isShowModal = false
						}
					} else {
						uni.showToast({
							title: res.msg,
							icon: 'none'
						})
					}
				})
			},
		}
	}
</script>

<style lang="scss">
	page {
		color: #333333;
	}

	.qrCode {
		width: 100%;
		margin-top: 40rpx;

		.qrCode-box {
			padding: 20rpx;
			background-color: #ffffff;
			border-radius: 24rpx;
		}
	}

	.qrCodeValue {
		width: 100%;
		margin-top: 40rpx;
	}

	.infoItem {
		width: 100%;
		height: auto;
		

		.infoItem-box {
			width: 686rpx;
			height: 100%;
		}
	}
</style>