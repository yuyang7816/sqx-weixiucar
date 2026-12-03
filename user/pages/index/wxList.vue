<template>
	<view style="padding-bottom: 150rpx;">
		<view class="search_view">
			<u--input placeholder="搜索客户名/手机号/车牌号" prefixIcon="search" border="none" class="search_input_view"
				prefixIconStyle="font-size: 22px;color: #909399;" v-model="keyWord"
				@confirm="setSearch"></u--input>
			<u-tabs :list="tabList" :scrollable="false" :current="current" @change="change"></u-tabs>
		</view>

		<view class="padding-lr" style="padding-top: 180rpx;" v-if="list.length > 0">
			<view class="list_view" v-for="(item,index) in list" @tap="goDetail(item)">
				<view class="flex justify-between">
					<view class="text-26 text-black text-bold">{{item.status == 1 ? '服务中' : '已完成'}}</view>
					<view class="list_time">维修时间：{{item.createTime}}</view>
				</view>
				<view class="flex align-center margin-top-sm">
					<image :src="item.serviceStartImg.split(',')[0]"></image>
					<view class="margin-left-sm">
						<view class="list_name">{{item.carNo}} · {{item.carBrand}}{{item.carModel}}</view>
						<view class="list_money"> <text>￥</text>{{item.money}} </view>
					</view>
				</view>
				<view class="flex justify-between margin-top-sm">
					<view class="list_typeName">{{item.serviceName}}</view>
					<view class="list_btn" v-if="item.status == 1">完成上传图片</view>
				</view>
			</view>
		</view>
		<empty v-if="list.length == 0" style="padding-top: 300rpx;"></empty>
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
				current: 0,
				keyWord: '',
				tabList: [{
					name: '全部',
				}, {
					name: '服务中',
				}, {
					name: '已完成'
				}],
				list: [],
				page: 1,
				masterUserId: ''
			}
		},
		onLoad(d) {
			if (d.masterUserId) {
				this.masterUserId = d.masterUserId;
			}
		},
		onShow() {
			this.page = 1
			this.getList();
		},
		methods: {
			change(e) {
				this.current = e.index;
				this.page = 1
				this.getList();
			},
			goDetail(item) {
				uni.navigateTo({
					url: '/pages/index/wxDetail?carOrdersId=' + item.carOrdersId
				});
			},
			setSearch() {
				this.page = 1
				this.getList();
			},
			getList() {
				let current = this.current == 0 ? '' : this.current;
				let userId = this.$queue.getData('userId');
				if (this.masterUserId) {
					userId = '';
				}

				this.$Request.getT('/app/carOrders/selectCarOrdersList?page=' + this.page + '&search=' + this
					.keyWord + '&limit=10&status=' + current + '&userId=' + userId + '&masterUserId=' + this
					.masterUserId).then(res => {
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

	.list_view {
		width: 686rpxrpx;
		background: #FFFFFF;
		border-radius: 24rpx;
		padding: 30rpx;
		margin-top: 30rpx;

		image {
			width: 157rpx;
			height: 110rpx;
			border-radius: 12rpx;
		}

		.list_name {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 28rpx;
			color: #333333;
			width: 300rpx;
			overflow: hidden;
			white-space: nowrap;
			text-overflow: ellipsis;
		}

		.list_time {
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 24rpx;
			color: #999999;
		}

		.list_typeName {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 28rpx;
			color: #333333;
		}

		.list_money {
			font-family: PingFang SC;
			font-weight: 800;
			font-size: 34rpx;
			color: #557EFD;
			margin-top: 6rpx;

			text {
				font-size: 24rpx;
			}
		}

		.list_btn {
			width: 170rpx;
			height: 50rpx;
			background: #1677FF;
			border-radius: 25rpx;
			text-align: center;
			line-height: 50rpx;
			font-family: PingFang SC;
			font-weight: 500;
			font-size: 24rpx;
			color: #FFFFFF;
		}


	}

	.search_view {
		width: 750rpx;
		background: #FFFFFF;
		padding: 15rpx 30rpx;
		position: fixed;
		z-index: 99;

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
		background: #F5F5F5;
		border-radius: 100rpx !important;
		padding: 0rpx 20rpx !important;
	}
</style>