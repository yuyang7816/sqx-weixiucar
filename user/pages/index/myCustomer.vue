<template>
	<view>
		<view class="search_view flex align-center" v-if="type == 1 || type == 2">
			<u--input placeholder="搜索客户名/手机号/车牌号" prefixIcon="search" border="none" class="search_input_view"
				prefixIconStyle="font-size: 22px;color: #909399;" v-model="keyWord" @confirm="setSearch"></u--input>
		</view>

		<view v-if="list.length > 0">
			<view class="flex flex-wrap justify-between padding-lr" v-if="type < 3">
				<view class="list_view" v-for="(item,index) in list" @tap="goDetail(item)">
					<view class="list_name">{{item.carUserName}}</view>
					<view class="list_text">
						{{item.carUserPhone ? (item.carUserPhone.substring(0,3) + '****' + item.carUserPhone.substring(7,11)) : ''}}
					</view>
					<view class="list_text">{{item.carNo}}</view>
					<view class="list_btn" v-if="type == 1">查看详情</view>
					<view class="list_btn" v-if="type == 2">查看记录</view>
				</view>
			</view>

			<view class="lists_view margin-lr flex align-center justify-between" v-for="(item,index) in list"
				v-if="type >= 3">
				<view class="flex align-center">
					<image :src="item.avatar ?item.avatar : '/static/logo.png'"></image>
					<view class="margin-left-sm">
						<view class="lists_name">{{item.userName}}</view>
						<view class="lists_text">
							{{item.phone ? (item.phone.substring(0,3) + '****' + item.phone.substring(7,11)) : ''}}
						</view>
					</view>
				</view>
				<view class="lists_btn" @tap="goBind(item)" v-if="type == 3">绑定渠道</view>
				<view class="lists_btn" @tap="goBind(item)" v-if="type == 4">选择师傅</view>
				<view class="lists_btn" @tap="goOrder(item)" v-if="type == 5">查看订单</view>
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
				keyWord: '',
				list: [],
				page: 1,
				type: 1,
				userType: ''
			}
		},
		onLoad(d) {
			if (d.type) {
				this.type = d.type;
				if (this.type == 2) {
					uni.setNavigationBarTitle({
						title: '我的车牌'
					})
				}

				if (this.type == 3) {
					uni.setNavigationBarTitle({
						title: '渠道用户'
					})
				}

				if (this.type == 4) {
					uni.setNavigationBarTitle({
						title: '选择师傅'
					})
				}

				if (this.type == 5) {
					uni.setNavigationBarTitle({
						title: '师傅中心'
					})
				}
			}
			this.userType = this.$queue.getData('userTypeName') ? this.$queue.getData('userTypeName') : '用户';
			this.getList();
		},
		methods: {
			goOrder(item) {
				uni.navigateTo({
					url: '/pages/index/wxList?masterUserId=' + item.userId
				});
			},
			goBind(item) {
				if (this.type == 3) {
					this.$queue.setData('channelUserName', item.userName);
					this.$queue.setData('channelUserId', item.userId);
				}

				if (this.type == 4) {
					this.$queue.setData('sfUserName', item.userName);
					this.$queue.setData('sfUserId', item.userId);
				}

				uni.navigateBack();
			},
			goDetail(item) {
				if (this.type == 1) {
					uni.navigateTo({
						url: '/pages/index/customerDetail?carNo=' + item.carNo
					});
				} else {
					this.$queue.setData('cardNoSel', item.carNo)
					uni.navigateBack()
				}
			},
			setSearch() {
				this.page = 1
				this.getList();
			},
			getList() {
				this.$queue.showLoading('加载中...')
				if (this.type == 3) {
					let userId = this.$queue.getData('userId');
					this.$Request.getT('/app/user/selectUserList?page=' + this.page + '&phone=' + this
						.keyWord + '&limit=10&roleType=4').then(res => {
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

					return;
				}

				if (this.type == 4 || this.type == 5) {
					let userId = this.$queue.getData('userId');
					this.$Request.getT('/app/user/selectUserList?page=' + this.page + '&phone=' + this
						.keyWord + '&limit=10&roleType=5').then(res => {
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

					return;
				}


				if (this.type == 1 || this.userType === '员工') {
					let userId = this.$queue.getData('userId');
					this.$Request.getT('/app/carOrders/selectCarUserNameList?page=' + this.page + '&search=' + this
						.keyWord + '&limit=10&userId=' + userId).then(res => {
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
				} else {
					let phone = this.$queue.getData('phone');
					this.$Request.getT('/app/carOrders/selectCarUserNameList?page=' + this.page + '&search=' + this
						.keyWord + '&carUserPhone=' +
						phone + '&limit=10').then(res => {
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
			width: 200rpx;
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