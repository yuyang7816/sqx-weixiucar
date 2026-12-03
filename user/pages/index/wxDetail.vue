<template>
	<view>
		<view class="bg_view"></view>
		<view class="qt_view" style="padding-bottom: 200rpx;" v-if="carInfo.carNo">
			<image src="/static/orderstatus1.png" v-if="carInfo.status == 1" class="titleImage"></image>
			<image src="/static/orderstatus2.png" v-if="carInfo.status == 2" class="titleImage"></image>
			<view class="item_view">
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
					<view class="item_leftText">服务项目</view>
					<view class="item_rightText">{{carInfo.serviceName}}</view>
				</view>
				<view class="flex align-center justify-between margin-top-lg">
					<view class="item_leftText">汽车品牌</view>
					<view class="item_rightText">{{carInfo.carBrand}}</view>
				</view>
				<view class="flex align-center justify-between margin-top-lg">
					<view class="item_leftText">汽车型号</view>
					<view class="item_rightText">{{carInfo.carModel}}</view>
				</view>
				<!-- <view class="flex align-center justify-between margin-top-lg">
					<view class="item_leftText">服务技师</view>
					<view class="item_rightText">{{carInfo.serviceUserName}}</view>
				</view> -->
				<view class="flex align-center justify-between margin-top-lg">
					<view class="item_leftText">服务时间</view>
					<view class="item_rightText">{{carInfo.createTime}}</view>
				</view>
				<view class="flex align-center justify-between margin-top-lg" v-if="carInfo.channelUserName">
					<view class="item_leftText">绑定渠道</view>
					<view class="item_rightText">{{carInfo.channelUserName}}</view>
				</view>
				<view class="flex align-center justify-between margin-top-lg" v-if="carInfo.masterUserName">
					<view class="item_leftText">绑定师傅</view>
					<view class="item_rightText">{{carInfo.masterUserName}}</view>
				</view>
			</view>

			<view class="item_view" v-for="(item,index) in carOrdersDetailsList" v-if="carInfo.status == 1">
				<view class="flex justify-between" v-if="index == 0">
					<view class="item_title">维修信息</view>
				</view>

				<view class="flex justify-between" v-if="index != 0 && carInfo.status == 1">
					<view class="item_title">信息{{index + 1}}</view>
					</image>
				</view>

				<u--form labelWidth="100" ref="uForm" labelPosition="top" :label-style='lableStyle'>
					<view class="">
						<u-form-item label="材料名称" borderBottom>
							<u--input placeholder="请输入材料名称" v-model="item.materialName" border="none" />
						</u-form-item>
						<u-form-item label="材料费" borderBottom>
							<u--input border="none" placeholder="请填写（必填）" type="number" v-model="item.materialMoney" />
						</u-form-item>
						<u-form-item label="工时费" borderBottom>
							<u--input border="none" placeholder="请填写（必填）" v-model="item.wageMoney" type="number"
								maxlength="11" />
						</u-form-item>
					</view>
				</u--form>
				<view class="item_title margin-top">材料图片</view>
				<view class="flex" style="overflow: hidden;flex-wrap: wrap;">
					<view class="margin-top flex margin-right-sm flex-wrap" v-if="item.materialImgs.length">
						<view class="flex" style="width: 200rpx;height: 200rpx;margin-right: 2rpx;position: relative;"
							v-for="(image,indes) in item.materialImgs" :key="indes">
							<image :src="image" style="width: 100%;height: 100%;" mode="aspectFill"
								@tap="selectImage(item.materialImgs,indes)"></image>
							<view style="z-index: 9;position: absolute;top: -15rpx;right: -15rpx;"
								@tap.stop="removeItemImg(index,indes)">
								<u-icon name="close-circle-fill" color="#1677FF" size="50rpx"></u-icon>
							</view>
						</view>
					</view>
					<view class="margin-top" @click="addImages(2,index)"
						v-if="item.materialImgs.length<6 && carInfo.status == 1">
						<view style="width: 200rpx;height: 200rpx;background: #f4f5f6;"
							class="flex justify-center align-center">
							<view>
								<view class="text-center">
									<image src="../../static/images/add.png" style="width: 65rpx;height: 55rpx;">
									</image>
								</view>
								<view class="text-center">添加图片</view>
							</view>
						</view>
					</view>
				</view>
				<view class="item_title margin-top">维修视频</view>
				<view style="overflow: hidden;flex-wrap: wrap;">
					<view class="margin-top margin-right-sm flex-wrap" v-if="item.videoUrls.length">
						<view
							style="width: 100%;height: 300rpx;margin-right: 2rpx;position: relative;margin-bottom: 20rpx;"
							v-for="(image,indes) in item.videoUrls" :key="indes">
							<!-- <image :src="image" style="width: 100%;height: 100%;"
								@tap="selectImage(item.materialImgs,indes)"></image> -->
							<video :src="image" style="width: 100%;height: 300rpx;border-radius: 24rpx;"></video>
							<view style="z-index: 9;position: absolute;top: -15rpx;right: -15rpx;"
								@tap.stop="removeItemVideo(index,indes)">
								<u-icon name="close-circle-fill" color="#1677FF" size="50rpx"></u-icon>
							</view>
						</view>
					</view>
					<view class="margin-top" @click="addVideo(index)"
						v-if="item.videoUrls.length<6 && carInfo.status == 1">
						<view style="width: 100%;height: 300rpx;background: #f4f5f6;"
							class="flex justify-center align-center">
							<view>
								<view class="text-center">
									<image src="../../static/images/add.png" style="width: 65rpx;height: 55rpx;">
									</image>
								</view>
								<view class="text-center">上传视频</view>
							</view>
						</view>
					</view>
				</view>

				<view class="saves_btn" v-if="carInfo.status == 1" @tap="saveWXItem">确定提交</view>
			</view>


			<!-- <view class="item_view" v-for="(item,index) in carInfo.carOrdersDetailsList">
				<view class="flex justify-between" v-if="index == 0">
					<view class="item_title">维修信息</view>
				</view>
			
				<view class="flex justify-between" v-if="index != 0">
					<view class="item_title">信息{{index + 1}}</view>
					<image src="/static/jianItem.png" style="width: 42rpx;height: 42rpx;">
					</image>
				</view>
			
				<u--form labelWidth="100" ref="uForm" labelPosition="top" :label-style='lableStyle'>
					<view class="">
						<u-form-item label="材料名称" borderBottom>
							<u--input placeholder="请输入材料名称" v-model="item.materialName" border="none" />
						</u-form-item>
						<u-form-item label="材料费" borderBottom>
							<u--input border="none" placeholder="请填写（必填）" v-model="item.materialMoney" />
						</u-form-item>
						<u-form-item label="工时费" borderBottom>
							<u--input border="none" placeholder="请填写（必填）" v-model="item.wageMoney" type="number"
								maxlength="11" />
						</u-form-item>
					</view>
				</u--form>
				<view class="item_title margin-top">材料图片</view>
				<view class="flex" style="overflow: hidden;flex-wrap: wrap;">
					<view class="margin-top flex margin-right-sm flex-wrap" v-if="item.materialImg && item.materialImg.split(',').length > 0">
						<view class="flex" style="width: 200rpx;height: 200rpx;margin-right: 2rpx;position: relative;"
							v-for="(image,indes) in item.materialImg.split(',')" :key="indes">
							<image :src="image" style="width: 100%;height: 100%;"
								@tap="selectImage(item.materialImg.split(','),indes)"></image>
						</view>
					</view>
				</view>
			</view> -->


			<view class="item_view">
				<view class="item_title">维修前照片</view>

				<view class="flex" style="overflow: hidden;flex-wrap: wrap;">
					<view class="margin-top flex flex-wrap " v-if="carInfo.serviceStartImg">
						<view class="flex" style="width: 200rpx;height: 200rpx;margin-right: 2rpx;position: relative;"
							v-for="(image,index) in carInfo.serviceStartImg.split(',')" :key="index"
							@tap="selectImage(carInfo.serviceStartImg.split(','),index)">
							<image :src="image" style="width: 100%;height: 100%;border-radius: 6rpx;" mode="aspectFill">
							</image>
						</view>
					</view>
				</view>
			</view>

			<!-- "status": 1, //状态 1服务中 2已完成 -->

			<view class="item_view">
				<view class="item_title">维修后图片</view>
				<view class="flex" style="overflow: hidden;flex-wrap: wrap;">
					<view class="margin-top flex flex-wrap" v-if="carInfo.serviceEndImg">
						<view class="flex" style="width: 200rpx;height: 200rpx;margin-right: 2rpx;position: relative;"
							v-for="(image,index) in carInfo.serviceEndImg" :key="index">
							<image :src="image" style="width: 100%;height: 100%;border-radius: 6rpx;" mode="aspectFill"
								@tap="selectImage(carInfo.serviceEndImg,index)"></image>
							<view style="z-index: 9;position: absolute;top: -15rpx;right: -15rpx;"
								v-if="carInfo.status == 1" @tap.stop="removeImg(index)">
								<u-icon name="close-circle-fill" color="#1677FF" size="50rpx"></u-icon>
							</view>
						</view>
					</view>
					<view class="margin-top" @click="addImages(1,'')" v-if="carInfo.status == 1">
						<view style="width: 200rpx;height: 200rpx;background: #f4f5f6;"
							class="flex justify-center align-center">
							<view>
								<view class="text-center">
									<image src="../../static/images/add.png" style="width: 65rpx;height: 55rpx;">
									</image>
								</view>
								<view class="text-center">添加图片</view>
							</view>
						</view>
					</view>
				</view>
			</view>

			<view class="item_view" v-if="carInfo.carOrdersDetailsList && carInfo.carOrdersDetailsList.length > 0">
				<view class="flex justify-between">
					<view class="item_title">维修信息详情</view>
				</view>

				<view class="margin-top" v-for="(item,index) in carInfo.carOrdersDetailsList">
					<view class="flex justify-between margin-top">
						<view class="item_title">维修{{index + 1}}</view>
						</image>
					</view>
					<view class="flex align-center justify-between margin-top-lg">
						<view class="item_leftText">材料名称</view>
						<view class="item_rightText">{{item.materialName}}</view>
					</view>
					<view class="flex align-center justify-between margin-top-lg">
						<view class="item_leftText">材料费</view>
						<view class="item_rightText">￥{{item.materialMoney}}</view>
					</view>
					<view class="flex align-center justify-between margin-top-lg">
						<view class="item_leftText">工时费</view>
						<view class="item_rightText">￥{{item.wageMoney}}</view>
					</view>
					<view class="item_leftText margin-top">材料图片</view>
					<view class="flex" style="overflow: hidden;flex-wrap: wrap;">
						<view class="margin-top flex margin-right-sm flex-wrap"
							v-if="item.materialImg && item.materialImg.split(',').length > 0">
							<view class="flex"
								style="width: 200rpx;height: 200rpx;margin-right: 2rpx;position: relative;"
								v-for="(image,indes) in item.materialImg.split(',')" :key="indes">
								<image :src="image" style="width: 100%;height: 100%;border-radius: 6rpx;"
									mode="aspectFill" @tap="selectImage(item.materialImg.split(','),indes)"></image>
							</view>
						</view>
					</view>
					<view class="item_leftText margin-top" v-if="item.videoUrl">维修视频</view>
					<view class="flex" style="overflow: hidden;flex-wrap: wrap;">
						<view class="margin-top flex margin-right-sm flex-wrap"
							v-if="item.videoUrl && item.videoUrl.split(',').length > 0">
							<view class="flex"
								style="width: 630rpx;height: 300rpx;margin-right: 2rpx;position: relative;margin-bottom: 30rpx;"
								v-for="(image,indes) in item.videoUrl.split(',')" :key="indes">
								<video :src="image" style="width: 100%;height: 100%;border-radius: 24rpx;"></video>
							</view>
						</view>
					</view>
				</view>
			</view>

		</view>

		<view class="save_btn" v-if="carInfo.status == 1" @tap="saveWX">确定完成</view>
	</view>
</template>

<script>
	import shmilyDragImage from '../../components/shmily-drag-image/shmily-drag-image.vue';
	import configdata from '../../common/config.js';
	export default {
		comments: {
			shmilyDragImage
		},
		data() {
			return {
				carOrdersDetailsList: [{
					materialImg: '', //材料图片
					materialImgs: [], //材料图片
					materialName: '', //材料名称
					materialMoney: '', //材料费
					wageMoney: '', //工时费
					videoUrl: '',
					videoUrls: []
				}],
				carOrdersDetailsLists: [{
					materialImg: '', //材料图片
					materialImgs: [], //材料图片
					materialName: '', //材料名称
					materialMoney: '', //材料费
					wageMoney: '', //工时费
					videoUrl: '',
					videoUrls: []
				}],
				lableStyle: {
					color: '#000000',
					fontSize: '28rpx',
					fontWeight: 'bold',
					width: '500rpx'
				},
				carInfo: {
					carNo: '',
					serviceEndImg: [],
					carOrdersDetailsList: []
				},
				carOrdersId: '',
				userType: '用户'
			}
		},
		onLoad(d) {
			this.userType = this.$queue.getData('userTypeName') ? this.$queue.getData('userTypeName') : '用户';
			if (d.carOrdersId) {
				this.carOrdersId = d.carOrdersId;
				this.getDetail();
			}
		},
		methods: {
			goPhone(phone) {
				uni.makePhoneCall({
					phoneNumber: phone
				})
			},
			saveWXItem() {
				this.$queue.showLoading('提交中...')
				if (!this.carOrdersDetailsList[0].materialName) {
					uni.hideLoading();
					uni.showToast({
						title: '请输入维修信息的材料名称',
						icon: 'none',
						duration: 1000
					})
					return;
				}

				if (!this.carOrdersDetailsList[0].materialMoney) {
					uni.hideLoading();
					uni.showToast({
						title: '请输入维修信息的材料费',
						icon: 'none',
						duration: 1000
					})
					return;
				}

				if (!this.carOrdersDetailsList[0].wageMoney) {
					uni.hideLoading();
					uni.showToast({
						title: '请输入维修信息的工时费',
						icon: 'none',
						duration: 1000
					})
					return;
				}

				if (this.carOrdersDetailsList[0].materialImgs.length == 0) {
					uni.hideLoading();
					uni.showToast({
						title: '请上传维修信息的材料图片',
						icon: 'none',
						duration: 1000
					})
					return;
				} else {
					this.carOrdersDetailsList[0].materialImg = this.carOrdersDetailsList[0].materialImgs.toString();
				}

				if (this.carOrdersDetailsList[0].videoUrls.length == 0) {
					uni.hideLoading();
					uni.showToast({
						title: '请上传维修信息的维修视频',
						icon: 'none',
						duration: 1000
					})
					return;
				} else {
					this.carOrdersDetailsList[0].videoUrl = this.carOrdersDetailsList[0].videoUrls.toString();
				}

				let data = {
					videoUrl: this.carOrdersDetailsList[0].videoUrl,
					materialImg: this.carOrdersDetailsList[0].materialImg,
					materialName: this.carOrdersDetailsList[0].materialName,
					materialMoney: this.carOrdersDetailsList[0].materialMoney,
					wageMoney: this.carOrdersDetailsList[0].wageMoney,
					carOrdersId: this.carOrdersId,
				}
				this.$Request.postJson('/app/carOrders/insertCarOrdersDetails', data).then(res => {
					uni.hideLoading();
					if (res.code == 0) {
						this.carOrdersDetailsList[0].materialImg = ''
						this.carOrdersDetailsList[0].materialImgs = []
						this.carOrdersDetailsList[0].videoUrl = ''
						this.carOrdersDetailsList[0].videoUrls = []
						this.carOrdersDetailsList[0].materialName = ''
						this.carOrdersDetailsList[0].materialMoney = ''
						this.carOrdersDetailsList[0].wageMoney = ''

						this.$queue.showToast('添加成功！')
						setTimeout(d => {
							this.getDetail();
						}, 1500)
					} else {
						this.$queue.showToast(res.msg);
					}
				});
			},
			selectImage(image, index) {
				uni.previewImage({
					current: index,
					urls: image
				})
			},
			saveWX() {
				this.$queue.showLoading('提交中...')
				if (this.carInfo.serviceEndImg.length == 0) {
					uni.hideLoading()
					this.$queue.showToast('请提交维修后图片')
					return;
				}
				let serviceEndImg = this.carInfo.serviceEndImg.toString();
				this.$Request.postT('/app/carOrders/accomplishCarOrders?carOrdersId=' + this.carOrdersId +
					'&serviceEndImg=' + serviceEndImg).then(res => {
					uni.hideLoading()
					if (res.code == 0) {
						this.$queue.showToast('提交成功！');
						setTimeout(d => {
							this.getDetail();
						}, 2000)
					} else {
						this.$queue.showToast(res.msg)
					}
				});
			},
			getDetail() {
				this.$queue.showLoading('加载中...')
				this.$Request.getT('/app/carOrders/selectCarOrdersById?carOrdersId=' + this.carOrdersId).then(res => {
					uni.hideLoading()
					if (res.code == 0) {
						if (res.data.serviceEndImg) {
							res.data.serviceEndImg = res.data.serviceEndImg.split(',')
						} else {
							res.data.serviceEndImg = []
						}
						this.carInfo = res.data;
					} else {
						this.$queue.showToast(res.msg);
					}
				});
			},
			addVideo(e) {
				let that = this
				let urlName = 'https://qixiu.xianmaxiong.com/sqx_fast/alioss/upload';
				uni.chooseVideo({
					count: 1,
					sourceType: ['album', 'camera'],
					success: res => {
						uni.showLoading({
							title: '上传中'
						});
						uni.uploadFile({ // 上传接口
							url: urlName,
							filePath: res.tempFilePath,
							name: 'file',
							success: (uploadFileRes) => {
								uni.hideLoading();
								let url = JSON.parse(uploadFileRes.data)
								if (url.code == 0) {
									that.carOrdersDetailsList[e].videoUrls.push(url.data)
									that.$forceUpdate()
								} else {
									uni.showToast({
										title: url.msg,
										icon: 'none'
									})
								}

							}
						});
						// }
					}
				})
			},
			addImages(e, indes) {
				let that = this
				let urlName = 'https://qixiu.xianmaxiong.com/sqx_fast/alioss/upload';
				uni.chooseImage({
					count: 6,
					sourceType: ['album', 'camera'],
					success: res => {
						for (let i = 0; i < res.tempFilePaths.length; i++) {
							that.$queue.showLoading("上传中...");
							uni.uploadFile({ // 上传接口
								// url: this.config("APIHOST1") + '/alioss/upload', //真实的接口地址
								url: urlName,
								filePath: res.tempFilePaths[i],
								name: 'file',
								success: (uploadFileRes) => {
									if (e == 1) {
										that.carInfo.serviceEndImg.push(JSON.parse(uploadFileRes
												.data)
											.data)
									} else if (e == 2) {
										that.carOrdersDetailsList[indes].materialImgs.push(JSON
											.parse(uploadFileRes
												.data)
											.data)
									}
									uni.hideLoading();
								}
							});
						}
					}
				})
			},
			removeItemVideo(index, indes) {
				this.carOrdersDetailsList[index].videoUrls.splice(indes, 1)
			},
			removeItemImg(index, indes) {
				this.carOrdersDetailsList[index].materialImgs.splice(indes, 1)
			},
			removeImg(index) {
				this.carInfo.serviceEndImg.splice(index, 1)
			},
			config: function(name) {
				var info = null;
				if (name) {
					var name2 = name.split("."); //字符分割
					if (name2.length > 1) {
						info = configdata[name2[0]][name2[1]] || null;
					} else {
						info = configdata[name] || null;
					}
					if (info == null) {
						let web_config = cache.get("web_config");
						if (web_config) {
							if (name2.length > 1) {
								info = web_config[name2[0]][name2[1]] || null;
							} else {
								info = web_config[name] || null;
							}
						}
					}
				}
				return info;
			}
		}
	}
</script>

<style lang="scss">
	page {
		background: #F7F7F7;
	}

	.bg_view {
		width: 750rpx;
		height: 627rpx;
		background: linear-gradient(to bottom, #CCE1FF 0%, #CEEFF5 49%, #F7F7F7 100%);
	}

	.qt_view {
		position: absolute;
		top: 0rpx;
		width: 750rpx;
		padding: 30rpx;

		.titleImage {
			width: 162rpx;
			height: 35rpx;
		}
	}

	.saves_btn {
		width: 630rpx;
		height: 90rpx;
		background: #1677FF;
		border-radius: 24rpx;
		text-align: center;
		line-height: 90rpx;
		font-family: PingFang SC;
		font-weight: bold;
		font-size: 28rpx;
		color: #FFFFFF;
		margin-top: 40rpx;
	}

	.save_btn {
		width: 686rpx;
		height: 90rpx;
		background: #1677FF;
		border-radius: 24rpx;
		text-align: center;
		line-height: 90rpx;
		font-family: PingFang SC;
		font-weight: bold;
		font-size: 28rpx;
		color: #FFFFFF;
		position: fixed;
		bottom: 80rpx;
		left: 34rpx;
	}

	.item_view {
		width: 686rpx;
		background: #FFFFFF;
		border-radius: 16rpx;
		margin: 0 auto;
		margin-top: 30rpx;
		padding: 30rpx;

		.item_title {
			font-family: PingFang SC;
			font-weight: bold;
			font-size: 30rpx;
			color: #292929;
		}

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
	}
</style>