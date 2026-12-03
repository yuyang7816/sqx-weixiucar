<template>
	<view style="padding-bottom: 100upx;">
		<view class="padding-lr padding-top text-38" style="color: #999999;" v-if="form.status && form.status == 1">
			正在审核，请耐心等待...</view>
		<view class="padding-lr padding-top text-38" style="color: #FF6224;" v-if="form.status && form.status == 2">
			已通过审核...</view>
		<view class="padding-lr padding-top text-38" style="color: #FF6224;" v-if="form.status && form.status == 3">
			审核失败，请更改信息后重新提交...</view>

		<view class="bg radius margin" style="padding: 0rpx 30rpx;">
			<u--form labelWidth="100" :model="form" ref="uForm" labelPosition="left" :label-style='lableStyle'>
				<u-form-item label="服务类型" @click="typeShow = true" borderBottom>
					<u--input border="none" disabled placeholder="请选择服务类型" style="pointer-events: none;color: #333333;"
						placeholderStyle="color: #333333;" inputAlign="right" disabledColor="#FFFFFF"
						v-model="form.serviceName" suffixIcon="arrow-right" />
				</u-form-item>
				<u-form-item label="渠道用户" @click="goUserList(1)" borderBottom>
					<view class="flex align-center" style="justify-content: flex-end;width: 100%;">
						<view class="qd_text">{{form.channelUserName ? form.channelUserName : '请选择渠道用户/选填'}}</view>
						<view class="qd_qcText" @tap.stop="clearChannel" v-if="form.channelUserName">清除</view>
						<u-icon name="arrow-right" color="#333333" size="18"></u-icon>
					</view>
				</u-form-item>

				<u-form-item label="选择师傅" @click="goUserList(2)">
					<view class="flex align-center justify-end" style="justify-content: flex-end;width: 100%;">
						<view class="qd_text">{{form.masterUserName ? form.masterUserName : '请选择师傅/选填'}}</view>
						<view class="qd_qcText" @tap.stop="clearSF" v-if="form.masterUserName">清除</view>
						<u-icon name="arrow-right" color="#333333" size="18"></u-icon>
					</view>
				</u-form-item>
			</u--form>
		</view>
		<view class=" bg radius margin" style="padding: 10rpx 30rpx;">
			<u--form labelWidth="100" :model="form" ref="uForm" labelPosition="left" :label-style='lableStyle'>
				<u-form-item label="客户姓名" borderBottom>
					<u--input placeholder="请输入姓名" v-model="form.carUserName" inputAlign="right" border="none" />
				</u-form-item>
				<u-form-item label="手机号" borderBottom>
					<u--input border="none" placeholder="请输入手机号" v-model="form.carUserPhone" type="number"
						inputAlign="right" maxlength="11" />
				</u-form-item>
				<u-form-item label="车牌号" borderBottom>
					<u--input border="none" placeholder="请填写车牌号" v-model="form.carNo" inputAlign="right" />
				</u-form-item>
				<u-form-item label="汽车品牌" borderBottom>
					<u--input border="none" placeholder="请填写汽车品牌" inputAlign="right" v-model="form.carBrand" />
				</u-form-item>
				<u-form-item label="汽车型号" borderBottom>
					<u--input border="none" placeholder="请填写汽车型号" inputAlign="right" v-model="form.carModel" />
				</u-form-item>
				<!-- <u-form-item label="服务技师" borderBottom>
					<u--input border="none" placeholder="请输入服务技师" v-model="form.serviceUserName" inputAlign="right" />
				</u-form-item> -->
				<u-form-item label="维修价格">
					<u--input border="none" placeholder="请输入维修价格" v-model="form.money" type="number" inputAlign="right"
						maxlength="11" />
				</u-form-item>
			</u--form>
		</view>

		<view class=" padding bg radius margin">
			<view class="text-lg text-bold">维修前图片</view>
			<view class="flex" style="overflow: hidden;flex-wrap: wrap;">
				<view class="margin-top flex margin-right-sm flex-wrap" v-if="form.companyDetailsImgs.length">
					<view class="flex" style="width: 200rpx;height: 200rpx;margin-right: 2rpx;position: relative;"
						v-for="(image,index) in form.companyDetailsImgs" :key="index">
						<image :src="image" style="width: 100%;height: 100%;"
							@tap="selectImage(form.companyDetailsImgs,index)"></image>
						<view style="z-index: 9;position: absolute;top: -15rpx;right: -15rpx;"
							@tap.stop="removeImg(index)">
							<u-icon name="close-circle-fill" color="#1677FF" size="50rpx"></u-icon>
						</view>
					</view>
				</view>
				<view class="margin-top" @click="addImages()" v-if="form.companyDetailsImgs.length<6">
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
		<view class="tabbar" @click="submit()" v-if="form.status === '' || form.status == 3">提交信息</view>

		<u-action-sheet :actions="actionSheetList" title="服务类型" :show="typeShow" @select="clickTypeShow"
			@close="closeTypeShow"></u-action-sheet>

	</view>
</template>

<script>
	import configdata from '../../common/config.js';

	export default {
		data() {
			return {
				actionSheetList: [],
				actionSheetLists: [],
				typeShow: false,
				form: {
					userId: '',
					carUserName: '',
					carNo: '',
					carBrand: '',
					carModel: '',
					carUserPhone: '',
					money: '',
					serviceName: '',
					serviceId: '',
					status: '',
					serviceStartImg: '', //详情图
					companyDetailsImgs: [], //详情图
					channelUserName: '',
					masterUserName: '',
					masterUserId: '',
					channelUserId: ''
				},
				// disabled: false,
				lableStyle: {
					color: '#000000',
					fontSize: '32rpx',
					fontWeight: 'bold',
					width: '500rpx'
				},
				XCXIsSelect: '否',
			}
		},
		onLoad(e) {

			this.$Request.getT('/app/banner/selectBannerList?classify=10').then(res => {
				if (res.code == 0) {
					res.data.forEach(d => {
						let data = {
							name: d.name
						}
						this.actionSheetList.push(data)
					});

					this.actionSheetLists = res.data;
				}
			});

			uni.setNavigationBarTitle({
				title: '录入车辆信息'
			})

		},
		onShow() {
			// this.Getmoney()

			let channelUserName = this.$queue.getData('channelUserName');
			let channelUserId = this.$queue.getData('channelUserId');
			if (channelUserName && channelUserId) {
				this.$queue.remove('channelUserName')
				this.$queue.remove('channelUserId')
				this.form.channelUserName = channelUserName;
				this.form.channelUserId = channelUserId;
			}

			let sfUserName = this.$queue.getData('sfUserName');
			let sfUserId = this.$queue.getData('sfUserId');
			if (sfUserName && sfUserId) {
				this.$queue.remove('sfUserName')
				this.$queue.remove('sfUserId')
				this.form.masterUserName = sfUserName;
				this.form.masterUserId = sfUserId;
			}

		},
		methods: {
			clearChannel() {
				this.form.channelUserName = '';
				this.form.channelUserId = '';
			},
			clearSF() {
				this.form.masterUserName = '';
				this.form.masterUserId = '';
			},
			goUserList(index) {
				if (index == 1) {
					uni.navigateTo({
						url: '/pages/index/myCustomer?type=3'
					});
				} else if (index == 2) {
					uni.navigateTo({
						url: '/pages/index/myCustomer?type=4'
					});
				}
			},
			selectImage(image, index) {
				uni.previewImage({
					current: index,
					urls: image
				})
			},
			clickTypeShow(e, index) {
				this.typeShow = false;
				this.form.serviceName = e.name
				this.form.serviceId = this.actionSheetLists[index].id
			},
			closeTypeShow(e) {
				this.typeShow = false;
			},
			clearItem(index) {
				this.form.companyPeopleList.splice(index, 1)
			},
			addImages(e) {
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
									if (that.form.companyDetailsImgs.length <= 5) {
										that.form.companyDetailsImgs.push(JSON.parse(uploadFileRes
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
			removeImg(index) {
				this.form.companyDetailsImgs.splice(index, 1)
			},
			submit() {
				this.$queue.showLoading('提交中...')
				this.form.serviceStartImg = this.form.companyDetailsImgs.toString();
				this.form.userId = this.$queue.getData('userId');

				if (!this.form.serviceName) {
					uni.hideLoading();
					uni.showToast({
						title: '请选择服务类型',
						icon: 'none',
						duration: 1000
					})
					return;
				}
				if (!this.form.carUserName) {
					uni.hideLoading();
					uni.showToast({
						title: '请输入客户姓名',
						icon: 'none',
						duration: 1000
					})
					return;
				}

				if (!this.form.carUserPhone) {
					uni.hideLoading();
					uni.showToast({
						title: '请输入联系电话',
						icon: 'none',
						duration: 1000
					})
					return;
				}

				if (this.form.carUserPhone.length != 11) {
					uni.hideLoading();
					uni.showToast({
						title: '请输入正确联系电话',
						icon: 'none',
						duration: 1000
					})
					return;
				}

				if (!this.form.carNo) {
					uni.hideLoading();
					uni.showToast({
						title: '请输入车牌号',
						icon: 'none',
						duration: 1000
					})
					return;
				}


				if (!this.form.carBrand) {
					uni.hideLoading();
					uni.showToast({
						title: '请输入车辆品牌',
						icon: 'none',
						duration: 1000
					})
					return;
				}

				if (!this.form.carModel) {
					uni.hideLoading();
					uni.showToast({
						title: '请输入车辆型号',
						icon: 'none',
						duration: 1000
					})
					return;
				}

				// if (!this.form.serviceUserName) {
				// 	uni.hideLoading();
				// 	uni.showToast({
				// 		title: '请输入服务技师名称',
				// 		icon: 'none',
				// 		duration: 1000
				// 	})
				// 	return;
				// }

				if (!this.form.money) {
					uni.hideLoading();
					uni.showToast({
						title: '请输入维修价格',
						icon: 'none',
						duration: 1000
					})
					return;
				}

				if (!this.form.serviceStartImg) {
					uni.hideLoading();
					uni.showToast({
						title: '请上传维修前图片',
						icon: 'none',
						duration: 1000
					})
					return;
				}


				this.$Request.postJson("/app/carOrders/insertCarOrders", this.form).then(res => {
					uni.hideLoading();
					if (res.code == 0) {
						uni.showToast({
							title: '订单提交成功！',
							icon: 'none'
						})
						setTimeout(function() {
							uni.switchTab({
								url: '/pages/index/index'
							})
						}, 2000)
					} else {
						uni.showToast({
							title: res.msg,
							icon: 'none'
						})
					}
				});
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
			},
		}
	}
</script>

<style>
	page {
		background-color: #F7F7F7;
	}

	.bg {
		background-color: #FFFFFF;
	}

	.qd_text {
		width: 300rpx;
		text-align: right;
	}

	.qd_qcText {
		width: 80rpx;
		text-align: right;
		text-decoration: underline;
		color: #1677FF;
	}

	.footer {
		padding-left: 30upx;
		font-size: 24upx;
		color: #666666;
		text-align: center;
		display: flex;
		margin-bottom: 20rpx;
	}

	.u-input__input {
		color: balck !important;
	}

	.title_btn {
		height: 78upx;
		line-height: 78upx;
		/* background: #f7f7f7; */
	}

	.tabbar {
		width: 690upx;
		height: 88upx;
		background: #1677FF;
		border-radius: 24upx;
		margin: 0 auto;
		text-align: center;
		line-height: 88upx;
		color: #FFFFFF;
	}

	.popup_pay {

		width: 100%;
		position: relative;
		padding-bottom: 45rpx;
		/* height: 160px; */
		/* #ifndef MP-WEIXIN */
		/* height: 130px; */
		/* #endif */

	}

	.pay_btn {
		width: 90%;
		margin: 0 auto;
		text-align: center;
		background: #1777FF;
		height: 80rpx;
		border-radius: 16rpx;
		color: #ffffff;
		line-height: 80rpx;

	}

	.hb {
		/* #ifdef H5 */
		padding-bottom: 180rpx;
		/* #endif */
	}

	.bgCol2 {
		color: #557EFD;
	}
</style>