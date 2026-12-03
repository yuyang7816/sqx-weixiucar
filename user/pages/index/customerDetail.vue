<template>
	<view>
		<view class="item_view" v-if="carInfo.carNo">
			<view class="flex justify-between">
				<view class="carItem" v-for="(item,index) in carInfo.carNo.split('')">{{item}}</view>
			</view>
			<view class="flex align-center justify-between margin-top-lg">
				<view class="item_leftText">客户姓名</view>
				<view class="item_rightText">{{carInfo.carUserName}}</view>
			</view>
			<view class="flex align-center justify-between margin-top-lg">
				<view class="item_leftText">联系电话</view>
				<view class="flex align-center" @tap="goPhone(carInfo.carUserPhone)" v-if="userType === '员工'">
					<view class="item_rightText">
						{{carInfo.carUserPhone ? (carInfo.carUserPhone.substring(0,3) + '****' + carInfo.carUserPhone.substring(7,11)) : ''}}
					</view>
					<u-icon name="phone" color="#2979ff" size="18"></u-icon>
				</view>
				<view class="item_rightText" v-else>
					{{carInfo.carUserPhone ? (carInfo.carUserPhone.substring(0,3) + '****' + carInfo.carUserPhone.substring(7,11)) : ''}}
				</view>
			</view>
			<view class="flex align-center justify-between margin-top-lg">
				<view class="item_leftText">汽车品牌</view>
				<view class="item_rightText">{{carInfo.carBrand}}</view>
			</view>
			<view class="flex align-center justify-between margin-top-lg">
				<view class="item_leftText">汽车型号</view>
				<view class="item_rightText">{{carInfo.carModel}}</view>
			</view>
		</view>

		<view class="padding-lr margin-top-xl" v-if="wxList.length > 0">
			<view class="wxjl_view">维修记录</view>

			<view class="item_view flex justify-between" v-for="(item,index) in wxList" @tap="goDetail(item)">
				<view>
					<view class="wx_name">{{item.serviceName}}</view>
					<view class="wx_time">维修时间：{{item.createTime}}</view>
					<view class="wx_money"> <text>￥</text>{{item.money}} </view>
				</view>
				<u-icon name="arrow-right" color="#333333" size="20"></u-icon>
			</view>
		</view>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				carInfo: {
					carNo: ''
				},
				wxList: [],
				carNo:'',
				userType: '用户'
			}
		},
		onLoad(d) {
			this.userType = this.$queue.getData('userTypeName') ? this.$queue.getData('userTypeName') : '用户';
			if(d.carNo){
				this.carNo = d.carNo;
				this.getDetail();
			}
		},
		methods: {
			goPhone(phone){
				uni.makePhoneCall({
					phoneNumber:phone
				})
			},
			goDetail(item) {
				uni.navigateTo({
					url: '/pages/index/wxDetail?carOrdersId=' + item.carOrdersId
				});
			},
			getDetail(){
				this.$queue.showLoading('加载中...')
				let userId = this.$queue.getData('userId');
				this.$Request.getT('/app/carOrders/selectCarOrdersList?page=1&limit=10&carNo=' + this.carNo + '&userId=' + userId).then(res =>{
					uni.hideLoading();
					if(res.code == 0){
						if(res.data && res.data.records.length > 0){
							this.carInfo = res.data.records[0];
							this.wxList = res.data.records;
						}
					}else{
						this.$queue.showToast(res.msg);
					}
				});
			}
		}
	}
</script>

<style lang="scss">
	page {
		background: #F7F7F7;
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
</style>