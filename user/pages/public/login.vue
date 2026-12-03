<template>
	<view class="container">
		<!-- #ifdef MP-WEIXIN -->
		<view class="mp_wxBox">
			<view>
				<view class="headers">
					<image src="../../static/logo.png" style="border-radius: 50%;"></image>
				</view>
				<view class="content">
					<view>申请获取以下权限</view>
					<text>获得你的公开信息(昵称，头像、地区等)</text>
				</view>
				<button v-if="weixinPhone == true || weixinPhone == 'true'" style="background: #1677FF;color: #FFFFFF;"
					class="bottom" open-type="getPhoneNumber" @getphonenumber="getPhoneNumber">
					授权手机号
				</button>
				<button v-else style="background: #1677FF;color: #FFFFFF;" class='bottom' bindtap="getUserProfile"
					@tap="login()">
					授权登录
				</button>
			</view>
		</view>
		<view style="text-align: center;">
			<view class="footers">
				<u-checkbox-group shape="circle" activeColor="#1677FF" v-model="checkboxValue" placement="column"
					@change="checkboxChange">
					<u-checkbox name="xieyi">
					</u-checkbox>
				</u-checkbox-group>
				<text>同意</text>
				<!-- 协议地址 -->
				<navigator url="/pages/member/mimi" open-type="navigate">《隐私政策》</navigator>
				和
				<navigator url="/pages/member/xieyi" open-type="navigate">《用户服务协议》</navigator>
			</view>
			
			<view class="phone_loginview" @tap="goPhoneLogin">手机号登录</view>
		</view>
		<!-- #endif -->
		<!-- #ifndef MP-WEIXIN -->
		<view class="wrapper">
			<view class="input-content">
				<view class="cu-form-group"
					style="border: 2upx solid whitesmoke;margin-bottom: 20px;border-radius: 30px">
					<view class="title text-black">账号</view>
					<input type="number" :value="phone" placeholder="请输入手机号" maxlength="11" data-key="phone"
						@input="inputChange" />
				</view>
				<view class="cu-form-group" style="border: 2upx solid whitesmoke;border-radius: 30px">
					<view class="title text-black">密码</view>
					<input type="password" placeholder="请输入密码" maxlength="20" :value="password" data-key="password"
						@input="inputChange" @confirm="toLogin" />
				</view>
			</view>
			<button class="confirm-btn" @click="toLogin">登录</button>
		</view>
		<!-- #endif -->
	</view>
</template>

<script>
	export default {
		data() {
			return {
				phones: '',
				sessionkey: '',
				phone: '',
				password: '',
				banners: [],
				invitation: '',
				loginName: '',
				sending: false,
				sendTime: '获取验证码',
				count: 60,
				weixinPhone: false,
				showAgree: false,
				checkboxValue: [],
				sendDataList: {},
			}
		},
		onLoad() {
			this.weixinPhone = uni.getStorageSync('weixinPhone')

			this.$Request.getT('/app/common/type/188').then(res => {
				if (res.code == 0) {
					if (res.data && res.data.value && res.data.value == '是') {
						this.phoneNum = true;
					}
				}
			});
		},
		methods: {
			goPhoneLogin(){
				uni.navigateTo({
					url: '/pages/public/loginPhone'
				});
			},
			//登录
			login() {
				if (!this.showAgree) {
					uni.showToast({
						title: '请阅读并同意《隐私政策》和《用户服务协议》',
						icon: 'none'
					})
					return
				}
				let that = this;
				// 1.wx获取登录用户code
				uni.login({
					provider: 'weixin',
					success: function(loginRes) {
						console.log(loginRes, '************')
						let data = {
							code: loginRes.code,
							type: 1
						}
						uni.showLoading({
							title: '登录中...'
						});
						that.$Request.get('/app/Login/wxLogin', data).then(res => {
							if (res.code == 0) {
								uni.hideLoading()
								uni.setStorageSync('openId', res.data.open_id)
								uni.setStorageSync('unionId', res.data.unionId)
								that.sessionkey = res.data.session_key;

								let sendData = {
									openId: uni.getStorageSync('openId'),
									unionId: uni.getStorageSync('unionId'),
									userName: '游客',
									avatar: '',
									sex: 1, //性别
								};
								that.sendDataList = sendData;
								let flag = res.data.flag;
								// 第一次登录获取手机号
								if (flag == '1' && that.phoneNum) {
									that.weixinPhone = true;
								} else {
									that.getWeixinInfo(sendData);
								}
							} else {
								uni.showToast({
									icon: 'none',
									title: res.msg,
									duration: 2000
								});
								console.log(res, '失败')
							}
						})

					}
				});
			},
			//小程序微信登录后获取手机号
			getPhoneNumber: function(e) {
				if (!this.showAgree) {
					uni.showToast({
						title: '请阅读并同意《隐私政策》和《用户服务协议》',
						icon: 'none'
					})
					return
				}
				if (e.detail.errMsg == 'getPhoneNumber:fail user deny') {
					console.log('用户拒绝提供手机号');
				} else {
					console.log('用户同意提供手机号');
					console.log(e)
					this.setPhoneByInsert(e.detail.encryptedData, e.detail.iv);
				}
			},
			//小程序微信登录后获取手机号
			setPhoneByInsert(decryptData, iv) {
				let data = {
					decryptData: decryptData,
					key: this.sessionkey,
					iv: iv
				};

				this.$Request.postJson('/app/Login/selectPhone', data).then(res => {
					if (res.code == 0) {
						this.phones = res.data.phoneNumber;
						this.getWeixinInfo(this.sendDataList);
					} else {
						uni.showToast({
							title: res.msg,
							icon: 'none',
							duration: 2000
						});
					}
				})
			},
			//获取个人信息
			getWeixinInfo(sendData) {
				let that = this;
				uni.showLoading({
					title: '登录中...'
				});
				let postData = {
					openId: sendData.openId, //小程序openId
					unionId: sendData.unionId, //unionId
					userName: sendData.userName, //微信名称
					avatar: sendData.avatar, //头像
					sex: sendData.sex, //性别
					phone: that.phones,
					type: 1
				};
				that.$Request.postJson('/app/Login/insertWxUser', postData).then(async res => {

					if (res.code == 0) {
						uni.setStorageSync('token', res.token)
						uni.setStorageSync('userName', res.user.userName)
						uni.setStorageSync('avatar', res.user.avatar)
						uni.setStorageSync('phone', res.user.phone)
						uni.setStorageSync('sex', res.user.sex)
						uni.setStorageSync('userId', res.user.userId)
						uni.setStorageSync('openId', res.user.openId)
						uni.hideLoading();
						uni.switchTab({
							url: '/pages/index/index'
						})
					} else {
						uni.showModal({
							title: '登录失败',
							content: res.msg,
							confirmColor: '#1677FF',
							success: function(res) {
								if (res.confirm) {
									console.log('用户点击确定');
								} else if (res.cancel) {
									console.log('用户点击取消');
								}
							}
						});
					}
				})
			},
			checkboxChange(e) {
				console.log(e)
				if (e.length == 0) {
					this.showAgree = false
				} else {
					this.showAgree = true
				}
			},
			forget() {
				uni.navigateTo({
					url: '/pages/public/forgetPwd'
				});
			},
			register() {
				uni.navigateTo({
					url: '/pages/public/register'
				});
			},
			inputChange(e) {
				const key = e.currentTarget.dataset.key;
				this[key] = e.detail.value;
			},
			navBack() {
				uni.navigateBack();
			},

			toLogin() {
				this.$queue.loginClear();
				let openid = this.$queue.getData("openId") ? this.$queue.getData("openId") : '';
				const {
					phone,
					password
				} = this;
				if (!phone) {
					this.$queue.showToast("请输入手机号");
				} else if (phone.length != 11) {
					this.$queue.showToast("请输入正确的手机号");
				} else if (!password) {
					this.$queue.showToast("请输入密码");
				} else {
					this.$queue.showLoading("正在登录中...");
					this.$Request.post("/app/Login/loginApp", {
						password: password,
						phone: phone,
						openId: openid
					}).then(res => {
						if (res.code == 0) {
							this.$queue.setData("userId", res.user.userId);
							this.$queue.setData("token", res.token);
							this.$queue.setData("phone", res.user.phone);
							this.$queue.setData("userName", res.user.userName);
							this.$queue.setData("avatar", res.user.avatar);
							this.$queue.setData("invitationCode", res.user.invitationCode);
							this.$queue.setData("inviterCode", res.user.inviterCode);
							uni.hideLoading();
							uni.switchTab({
								url: '/pages/index/index'
							})
						} else {
							uni.hideLoading();
							this.$queue.showToast(res.msg);
						}
					});
				}
			}
		},

	}
</script>

<style lang='scss'>
	page {
		height: 100%;
		background: #F5F5F5 !important;
	}

	.bg {
		background-color: #FFFFFF;
	}

	::v-deep .u-checkbox {
		display: block !important;
	}
	
	.phone_loginview{
		margin-top: 32upx;
		font-size: 26upx;
		color: #1677FF;
		text-decoration: underline;
	}
	
	.footers {
		display: flex;
		justify-content: center;
		align-items: center;
		margin-top: 32upx;
		font-size: 24upx;
		color: #666666;
		text-align: center;
		// display: flex;
	}

	.mp_wxBox {
		.headers {
			margin: 35% auto 50rpx;
			text-align: center;
			border-radius: 60rpx;
			width: 650rpx;
			height: 300rpx;
			line-height: 450rpx;

			image {
				width: 300rpx;
				height: 300rpx;
			}
		}

		.content {
			text-align: center;
		}

		text {
			display: block;
			color: #9d9d9d;
			margin-top: 40rpx;
		}

		.bottom {
			line-height: 80upx;
			border-radius: 80upx;
			margin: 70rpx 50rpx;
			height: 80upx;
			font-size: 35rpx;
		}
	}

	.send-msg {
		border-radius: 30px;
		color: black;
		background: white;
		height: 30px;
		font-size: 14px;
		line-height: 30px;
	}

	.container {
		top: 0;
		padding-top: 32upx;
		position: relative;
		width: 100%;
		height: 100%;
		overflow: hidden;
		background: #FFFFFF !important;
	}

	.wrapper {
		position: relative;
		z-index: 90;
		background: #FFFFFF;
		padding-bottom: 32upx;
	}


	.input-content {
		/* margin-top: 300upx; */
		/* padding-top: 300upx; */
		padding: 32upx 80upx;

	}


	.confirm-btn {
		width: 600upx;
		height: 80upx;
		line-height: 80upx;
		border-radius: 60upx;
		margin-top: 32upx;
		background: #1677FF;
		color: #FFFFFF;
		font-size: 32upx;

		&:after {
			border-radius: 60px;
		}
	}
</style>