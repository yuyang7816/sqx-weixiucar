<template>
	<view>
		<view v-for="(item, index) in contents" :key="index" class="list_view" v-if="contents.length > 0">
			<view class="flex align-center justify-between">
				<view v-if="type == 1">
					<view class="list_name" v-if="item.title">
						{{item.title}}
					</view>
					<view class="list_text" v-if="item.content">
						{{item.content}}
					</view>

				</view>
				<view class="list_name" v-if="type == 2">
					{{item.content}}
				</view>
				<view v-if="type == 1">
					<view class="jifen_number" v-if="item.type==1">+ {{ item.money }}</view>
					<view class="jifen_number" v-if="item.type==2">- {{ item.money }}</view>
				</view>
				<view v-if="type == 2">
					<view class="jifen_number" v-if="item.type==1">+ {{ item.num }}</view>
					<view class="jifen_number" v-if="item.type==2">- {{ item.num }}</view>
				</view>
			</view>
			<view style="color: #999999;font-size: 25rpx;">{{ item.createTime }}</view>
		</view>
		<empty v-if="contents.length == 0" content="暂无记录" />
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
				type: 0,
				page: 1,
				limit: 10,
				pages: 1,
				contents: [],
				jfTip: '',
				userId: ''
			};
		},
		onLoad(d) {
			if (d.type) {
				this.type = d.type;
			}
			if (d.userId) {
				this.userId = d.userId
			}

			if (this.type == 1) {
				uni.setNavigationBarTitle({
					title: '余额明细'
				})
			} else if (this.type == 2) {
				uni.setNavigationBarTitle({
					title: '积分明细'
				})
			}

			this.getlist()
		},
		methods: {
			goChongZhi() {
				uni.navigateTo({
					url: '/my/jifen/Mall'
				})
			},
			//获取个人积分
			getUserInfo() {
				this.$Request.getT("/app/integral/selectByUserId").then(res => {
					if (res.code == 0) {
						this.integralNum = res.data.integralNum

					}
				});
			},
			// 积分明细
			getlist() {
				let data = {
					page: this.page,
					limit: this.limit,
					userId: this.userId
				}

				if (this.type == 1) {
					this.$Request.getT("/app/userMoney/queryUserMoneyDetailsByUserId", data).then(res => {
						if (res.code === 0) {
							if (this.page === 1) {
								this.contents = res.data.records;
							} else {
								this.contents = [...this.contents, ...res.data.records];
							}
						}
						uni.stopPullDownRefresh();
						uni.hideLoading();
					});
				} else if (this.type == 2) {
					this.$Request.getT("/app/integral/selectUserIntegralDetailsByUserId", data).then(res => {
						if (res.code === 0) {
							if (this.page === 1) {
								this.contents = res.data.records;
							} else {
								this.contents = [...this.contents, ...res.data.records];
							}
						}
						uni.stopPullDownRefresh();
						uni.hideLoading();
					});
				}
			}
		},
		onReachBottom: function() {
			this.page = this.page + 1;
			this.getlist();
		},
		onPullDownRefresh: function() {
			this.page = 1;
			this.getlist();
		}
	};
</script>

<style>
	page {
		background: #F7F7F7;
	}

	.list_view {
		width: 686rpx;
		padding: 30rpx;
		margin: 0 auto;
		margin-top: 30rpx;
		background: #FFFFFF;
		color: #333333;
		border-radius: 24rpx;
	}

	.list_name {
		width: 410rpx;
		font-size: 30rpx;
		font-weight: bold;
		margin-bottom: 10rpx;
	}

	.list_text {
		margin-bottom: 10rpx;
		width: 410rpx;
		font-size: 30rpx;
		color: #333333;
	}


	.jifen_number {
		color: #1677FF;
		font-size: 30rpx;
		margin-left: 100rpx;
		padding-top: 10rpx;
	}
</style>