<template>
	<el-tabs v-model="activeName" @tab-click="handleClick">
		<el-tab-pane label="全部客户" name="first">
			<div style="display: inline-block;">
				<span>客户电话：</span>
				<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入客户电话"
					v-model="ordersType"></el-input>&nbsp;&nbsp;
				<div style="position: relative;display: inline-block;">
					<span>客户名称：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入客户名称"
						v-model="userName"></el-input>&nbsp;&nbsp;
				</div>
				<div style="position: relative;display: inline-block;">
					<span>车牌号：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入车牌号"
						v-model="ordersUserName"></el-input>&nbsp;&nbsp;
				</div>
				<el-button style="margin-left:15px;" size="mini" type="primary" icon="document" @click="select">查询
				</el-button>
				<el-button style="margin-left:15px;" size="mini" type="primary" icon="document" @click="cleans">重置
				</el-button>

			</div>
			<el-table v-loading="tableDataLoading" :data="tableData.records">
				<el-table-column  prop="carOrdersId" label="编号" width="80">
					<template slot-scope="scope">
						{{scope.$index+1}}
					</template>
				</el-table-column>
				
				<el-table-column prop="carUserName" label="客户名称">
				</el-table-column>
				<el-table-column prop="carUserPhone" label="客户电话">
				</el-table-column>
				<el-table-column prop="carNo" label="车牌号">
				</el-table-column>
				
				<el-table-column prop="createTime" fixed="right" label="操作" width="100">
					<template slot-scope="scope">
						<el-button style="margin:5px;" size="mini" type="warning" plain icon="document" @click="userselect(scope.row)">维修记录
						</el-button>
					</template>
				</el-table-column>
			</el-table>
			<div style="text-align: center;margin-top: 10px;">
				<el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
					:page-sizes="[10, 20, 30, 50, 100]" :page-size="limit" :current-page="page"
					layout="total,sizes, prev, pager, next,jumper" :total="tableData.total">
				</el-pagination>
			</div>
		</el-tab-pane>
		<!-- 员工用户列表 -->
		<el-dialog title="维修记录" :visible.sync="dialogFormVisibleU" center width="80%">
			<div style="margin:2% 0;display: inline-block;">
				<span>员工手机号</span>
				<el-input style="width: 150px;" @keydown.enter.native="userclick" clearable placeholder="请输入员工手机号"
					v-model="phone1"></el-input>&nbsp;&nbsp;
				<span>员工昵称</span>
				<el-input style="width: 150px;" @keydown.enter.native="userclick" clearable placeholder="请输入员工昵称"
					v-model="nickName2"></el-input>&nbsp;&nbsp;
				<span>服务名称</span>
				<el-input style="width: 150px;" @keydown.enter.native="userclick" clearable placeholder="请输入服务名称"
					v-model="serviceName"></el-input>&nbsp;&nbsp;
				<span>服务技师名称</span>
				<el-input style="width: 150px;" @keydown.enter.native="userclick" clearable placeholder="请输入服务技师名称"
					v-model="serviceUserName"></el-input>&nbsp;&nbsp;
				<el-button style='margin-left:15px;' size="mini" type="primary" icon="document" @click="userclick">
					查询
				</el-button>
				<el-button style='margin-left:15px;' size="mini" type="primary" icon="document" @click="userclose">
					重置
				</el-button>
			</div>
			<el-table width="780px" v-loading="tableDataLoadingU" :data="userIds.records">
				<el-table-column fixed prop="carOrdersId" label="编号" width="80">
				</el-table-column>
				<el-table-column fixed prop="userName" label="员工昵称" width="120">
					<template slot-scope="scope">
						<span style="color: #4f9dec;cursor: pointer;"
							@click="updates(scope.row.userId)">{{scope.row.userName ? scope.row.userName : '未绑定'}}</span>
					</template>
				</el-table-column>
				<el-table-column fixed prop="serviceName" label="服务名称">
				</el-table-column>
				<el-table-column prop="phone" label="员工手机号">
				</el-table-column>
				<el-table-column prop="carNo" label="车牌号">
				</el-table-column>
				<el-table-column prop="carBrand" label="车辆品牌">
				</el-table-column>
				<el-table-column prop="carModel" label="车辆型号">
				</el-table-column>
				<el-table-column prop="serviceUserName" label="服务员工名称">
				</el-table-column>
				<el-table-column  prop="serviceStartImg" label="维修前图片" width="300">
					<template slot-scope="scope">
						<div v-if="scope.row.serviceStartImg">
							<span v-for="(item,index) in scope.row.serviceStartImg.split(',')"  :key="index">
								<el-popover placement="top-start" title="" trigger="hover">
									<img style="width: 50px; height: 50px;margin: 3px;" :src="item" alt=""
										slot="reference">
									<img style="width: 300px; height: auto" :src="item" alt="">
								</el-popover>
							</span>
						</div>
						<div v-else>暂无图片</div>
					</template>
				</el-table-column>
				<el-table-column  prop="serviceEndImg" label="维修后图片" width="300">
					<template slot-scope="scope">
						<div v-if="scope.row.serviceEndImg">
							<span v-for="(item,index) in scope.row.serviceEndImg.split(',')" :key="index">
								<el-popover placement="top-start" title="" trigger="hover" >
									<img style="width: 50px; height: 50px;margin: 3px;" :src="item" alt=""
										slot="reference">
									<img style="width: 300px; height: auto" :src="item" alt="">
								</el-popover>
							</span>
						</div>
						<div v-else>暂无图片</div>
					</template>
				</el-table-column>
				<el-table-column prop="money" label="维修价格">
					<template slot-scope="scope">
						<span
							style="color: #f56c6c;cursor:pointer;">{{scope.row.money?scope.row.money:0}}元</span>
					</template>
				</el-table-column>
				<el-table-column fixed="right" prop="status" label="状态">
					<template slot-scope="scope">
						<span style="color: #4f9dec;" v-if="scope.row.status === 1 ">服务中</span>
						<span style="color: #4f9dec;" v-if="scope.row.status === 2 ">已完成 </span>
					</template>
				</el-table-column>
				<el-table-column prop="createTime" label="创建时间" width="160">
				</el-table-column>
				<el-table-column prop="accomplishTime" label="完成时间" width="160">
				</el-table-column>
			</el-table>
			<div style="text-align: center;margin-top: 10px;">
				<el-pagination @size-change="handleSizeChange2" @current-change="handleCurrentChange2"
					:page-sizes="[10, 20, 30, 50, 100]" :page-size="sizeU" :current-page="pageU"
					layout="total,sizes, prev, pager, next,jumper" :total="userIds.total">
				</el-pagination>
			</div>
		</el-dialog>
		
	</el-tabs>
</template>

<script>
	export default {
		data() {
			return {
				limit: 10,
				page: 1,
				userName: '',
				ordersUserName: '',
				id: '',
				statesnum: [{
						value: '',
						label: '全部'
					},
					{
						value: 1,
						label: '服务中'
					},
					{
						value: 2,
						label: '已完成'
					},
					
				],
				
				
				activeName: 'first',
				tableDataLoading: false,
				tableData: {},
				
				ordersType: '',
				// 新增订单数据
				dialogFormVisibleU: false,
				tableDataLoadingU: false,

				nickName2: '',
				phone1: '',

				userIds: {}, //用户列表
				sizeU: 10,
				pageU: 1,
				carNo: "", //车牌号
				
				
				serviceName: "", //服务名称
				serviceUserName: "", //服务技师名称
				userNameA: "",
				phoneA: "",

			}
		},
		methods: {
			
			// 详情跳转
			updataDetails(row) {
				this.$router.push({
					path: '/userDetail',
					query: {
						userId: row.userId
					}
				});
			},
			handleSizeChange(val) {
				this.limit = val;
				this.dataSelect()
			},
			handleCurrentChange(val) {
				this.page = val;
				this.dataSelect()
			},
			handleSizeChange2(val) {
				this.sizeU = val
				this.userClass()
			},
			handleCurrentChange2(val) {
				this.pageU = val
				this.userClass()
			},
			
			handleClick(tab, event) {
				if (tab._props.label == '全部客户') {
					this.page = 1
					this.limit = 10
					this.ordersType = ''
					this.type = ''
					this.dataSelect()
				}

			},
			

			// 获取数据列表
			dataSelect() {
				this.tableDataLoading = true
				this.$http({
					url: this.$http.adornUrl('carOrders/selectCarUserNameList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.limit,
						'carUserPhone': this.ordersType,
						'carUserName': this.userName,
						'carNo':this.ordersUserName,
						
						
						
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					
					let returnData = data.data;
					this.tableData = returnData

				})
			},
			// 详情跳转
			updates(userId) {
				if (userId) {
					this.$router.push({
						path: '/userDetail',
						query: {
							userId: userId
						}
					})
				}

			},
			// 查询
			select() {
				this.page = 1
				this.limit = 10
				this.dataSelect()
			},
			// 重置
			cleans() {
				this.userName = ''
				this.ordersType = ''
				this.ordersUserName = ''
				this.statusT = ''
				this.dataSelect()
			},
			
			// 获取用户列表弹框
			userselect(row) {
				this.carNo  = row.carNo
				this.phone1 = ''
				this.nickName2 = ''
				this.pageU = 1
				this.dialogFormVisibleU = true
				this.serviceName= '' //服务名称
				this.serviceUserName= '' //服务技师名称
				
				this.userClass()
			},
			// 获取用户列表
			userClass() {
				this.tableDataLoadingU = true
				this.$http({
					url: this.$http.adornUrl('carOrders/selectCarOrdersList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.pageU,
						'limit': this.sizeU,
						'userName': this.nickName2,
						'carNo': this.carNo,
						'serviceUserName': this.serviceUserName,
						'serviceName': this.serviceName,
						'phone': this.phone1
					})
				}).then(({
					data
				}) => {
					this.tableDataLoadingU = false
					let returnData = data.data
					this.userIds = returnData
				})
			},
			// 查询用户列表
			userclick() {
				this.pageU = 1
				this.userClass()
			},
			// 重置用户列表数据
			userclose() {
				this.phone1 = ''
				this.nickName2 = ''
				this.serviceName= '' //服务名称
				this.serviceUserName= '' //服务技师名称
				this.pageU = 1
				this.userClass()
			},
			// 确定用户
			confirm(row) {
				this.userId = row.userId
				this.userNameA = row.userName
				this.phoneA = row.phone
				this.dialogFormVisibleU = false
			},
			
		},
		mounted() {
			this.dataSelect()
		}
	};
</script>

<style>
	.box {
		padding: 44px;
		border: 1px solid #eee;
		margin: 15px 10px;
	}

	.box_num {
		font-size: 14px;
		color: #66b1ff;
	}

	.box_num .box_color {
		color: #333;
		font-size: 14px;
		margin-bottom: 15px;
	}

	.box_num div span {
		font-size: 20px;
		margin-left: 5px;
	}

	.text_color {
		color: #4f9dec;
	}

	.text_color span {
		margin-right: 5px;
	}
</style>