<template>
	<div>
		<div style="display: inline-block;font-size:18px;margin-bottom: 15px;">
			<a href="#" @click="prev" style="text-decoration:none;font-size: 14px;">
				<icon-svg name="jiantou" style="width: 1.2em;height: 1.2em;position: relative;top: 0.3em;"></icon-svg>
				返回
			</a>
			<span style="display: inline-block;margin: 0 15px;color: #D9D9D9;">|</span>
			<span>用户详情</span>
		</div>
		<el-tabs v-model="activeName" @tab-click="handleClick">
			<el-tab-pane label="用户详情" name="first">
				<div class="detailtabel">
					<div class="table_main">
						<table>
							<tbody v-if="tableUsrData.roleType!=''&&tableUsrData.roleType!=null">
								
								<tr v-for="(item,index) in tableUsrData.roleType.split(',')" :key="index" v-if="item=='3'">
									<th>股东待结算收益</th>
									<td style="color: rgb(245, 108, 108)">
										{{userEntity.money ? `${userEntity.money}元` : '0元'}}
										<el-button size="mini" :disabled="!isAuth('userList:updatejs')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="rechargenone(1)">结算
										</el-button>
									</td>
									<th>股东已结算收益</th>
									<td>
										{{userEntity.cashMoney ? `${userEntity.cashMoney}元` : '0元'}}
									</td>
									<th>股东总收益</th>
									<td class="border-rt">
										{{userEntity.sumMoney ? `${userEntity.sumMoney}元` : '0元'}}
									</td>
								</tr>
								<tr v-for="(item,index) in tableUsrData.roleType.split(',')" :key="index" v-if="item=='4'">
									<th>渠道待结算收益</th>
									<td style="color: rgb(245, 108, 108)">
										{{userEntity.channelMoney ? `${userEntity.channelMoney}元` : '0元'}}
										<el-button size="mini" :disabled="!isAuth('userList:updatejs')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="rechargenone(3)">结算
										</el-button>
									</td>
									<th>渠道已结算收益</th>
									<td>
										{{userEntity.channelCashMoney ? `${userEntity.channelCashMoney}元` : '0元'}}
									</td>
									<th>渠道总收益</th>
									<td class="border-rt">
										{{userEntity.channelSumMoney ? `${userEntity.channelSumMoney}元` : '0元'}}
									</td>
								</tr>
								<tr>
									<th>手机号</th>
									<td>
										{{tableUsrData.phone ? tableUsrData.phone : '未绑定'}}
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,4)">修改</el-button>
									</td>
									<th>微信名称</th>
									<td>{{tableUsrData.userName}}
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,3)">修改</el-button>
									</td>
									<th>钱包</th>
									<td style="color: rgb(245, 108, 108)" class="border-rt">
										{{userEntity.userMoneys ? `${userEntity.userMoneys}元` : '0元'}}
										<el-button size="mini" :disabled="!isAuth('userList:updatejs')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="rechargenone(2)">修改
										</el-button>
									</td>
								</tr>
								<tr>
									<th>股东分红佣金比例</th>
									<td>
										{{tableUsrData.rate?tableUsrData.rate:0}}
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,1)">修改</el-button>
									</td>
									<th>用户角色</th>
									<td>
										<span v-if="tableUsrData.roleType">
											<span v-for="(item,index) in tableUsrData.roleType.split(',')" :key="index">
												<span v-if="item=='1'">普通用户 ;</span>
												<span v-if="item=='2'">员工用户 ;</span>
												<span v-if="item=='3'">股东用户 ;</span>
												<span v-if="item=='4'">渠道用户 ;</span>
												<span v-if="item=='5'">师傅用户 ;</span>
											</span>
										</span>
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,9)">修改</el-button>

									</td>
									<th>用户状态</th>
									<td class="border-rt">
										<span v-if="tableUsrData.status == '1'">正常</span>
										<span v-else style="color: #f56c6c;">禁用</span>
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="stateChange(tableUsrData.userId,tableUsrData.status)">更改状态</el-button>
									</td>
								</tr>

								<tr>
									<th>创建时间</th>
									<td>{{tableUsrData.createTime}}</td>
									<th>图像</th>
									<td>
										<img :src="tableUsrData.avatar ? tableUsrData.avatar : 'https://www.gomyorder.cn/logo.png'"
											width="80" height="80" />
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,5)">修改</el-button>
									</td>
									<th>用户编号</th>
									<td class="border-rt">
										{{tableUsrData.userId}}
									</td>
								</tr>
								<tr>
									<th>用户钱包是否可修改</th>
									<td>
										<span v-if="tableUsrData.isUpdateMoney==1">是</span>
										<span v-else>否</span>
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,6)">修改</el-button>
									</td>
									<th>渠道佣金比例</th>
									<td>
										{{tableUsrData.channelRate?tableUsrData.channelRate:0}}
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,8)">修改</el-button>
									</td>
									<th>是否允许查看师傅订单</th>
									<td class="border-rt">
										
										<span v-if="tableUsrData.isMasterOrders==1">是</span>
										<span v-else>否</span>
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,10)">修改</el-button>
									</td>
								</tr>
								<tr>
									<th class="border-bt">积分</th>
									<td class="border-bt">
										{{integralNum.integralNum?integralNum.integralNum:0}}
										<el-button size="mini" :disabled="!isAuth('userList:updatejs')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="rechargenone(4)">修改
										</el-button>
									</td>
									<th class="border-bt"></th>
									<td class="border-bt"></td>
									<th class="border-bt"></th>
									<td class="border-bt border-rt"></td>
								</tr>
							</tbody>
							<tbody v-else>
								<tr>
									<th>手机号</th>
									<td>
										{{tableUsrData.phone ? tableUsrData.phone : '未绑定'}}
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,4)">修改</el-button>
									</td>
									<th>微信名称</th>
									<td>{{tableUsrData.userName}}
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,3)">修改</el-button>
									</td>
									<th>钱包</th>
									<td style="color: rgb(245, 108, 108)" class="border-rt">
										{{userEntity.userMoneys ? `${userEntity.userMoneys}元` : '0元'}}
										<el-button size="mini" :disabled="!isAuth('userList:updatejs')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="rechargenone(2)">修改
										</el-button>
									</td>
								</tr>
								<tr>
									<th>股东分红佣金比例</th>
									<td>
										{{tableUsrData.rate?tableUsrData.rate:0}}
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,1)">修改</el-button>
									</td>
									<th>用户角色</th>
									<td>
										<span v-if="tableUsrData.roleType">
											<span v-for="(item,index) in tableUsrData.roleType.split(',')" :key="index">
												<span v-if="item=='1'">普通用户 ;</span>
												<span v-if="item=='2'">员工用户 ;</span>
												<span v-if="item=='3'">股东用户 ;</span>
												<span v-if="item=='4'">渠道用户 ;</span>
												<span v-if="item=='5'">师傅用户 ;</span>
												
											</span>
										</span>
							
									</td>
									<th>用户状态</th>
									<td class="border-rt">
										<span v-if="tableUsrData.status == '1'">正常</span>
										<span v-else style="color: #f56c6c;">禁用</span>
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="stateChange(tableUsrData.userId,tableUsrData.status)">更改状态</el-button>
									</td>
								</tr>
							
								<tr>
									<th>创建时间</th>
									<td>{{tableUsrData.createTime}}</td>
									<th>图像</th>
									<td>
										<img :src="tableUsrData.avatar ? tableUsrData.avatar : 'https://www.gomyorder.cn/logo.png'"
											width="80" height="80" />
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,5)">修改</el-button>
									</td>
									<th>用户编号</th>
									<td class="border-rt">
										{{tableUsrData.userId}}
									</td>
								</tr>
								<tr>
									<th>用户钱包是否可修改</th>
									<td>
										<div v-if="tableUsrData.isUpdateMoney==1">是</div>
										<div v-else>否</div>
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,6)">修改</el-button>
									</td>
									<th>渠道佣金比例</th>
									<td>
										{{tableUsrData.channelRate?tableUsrData.channelRate:0}}
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,8)">修改</el-button>
									</td>
									<th>是否允许查看师傅订单</th>
									<td class="border-rt">
										
										<div v-if="tableUsrData.isMasterOrders==1">是</div>
										<div v-else>否</div>
										<el-button size="mini" :disabled="!isAuth('userList:updateStatus')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="ChangeuserUpdate(tableUsrData,10)">修改</el-button>
									</td>
								</tr>
								<tr>
									<th class="border-bt">积分</th>
									<td class="border-bt">
										{{integralNum.integralNum?integralNum.integralNum:0}}
										<el-button size="mini" :disabled="!isAuth('userList:updatejs')"
											style="color: #4f9dec;background: #fff;border: none;"
											@click="rechargenone(4)">修改
										</el-button>
									</td>
									<th class="border-bt"></th>
									<td class="border-bt"></td>
									<th class="border-bt"></th>
									<td class="border-bt border-rt"></td>
								</tr>
							</tbody>
						</table>
					</div>
				</div>
			</el-tab-pane>
			<el-tab-pane label="股东收益明细" name="eighthGd" v-if="roleTypes==3">
				<el-table v-loading="tableDataLoading" :data="walletData.records">
					<el-table-column prop="id" label="编号" width="100"></el-table-column>
					<el-table-column prop="title" label="标题"></el-table-column>
					<el-table-column prop="content" label="内容"></el-table-column>
					<el-table-column prop="money" label="金额" width="100">
						<template slot-scope="scope">
							<span style="color: #f56c6c;" v-if="scope.row.type==2">- {{ scope.row.money }}</span>
							<span style="color: #006600;" v-if="scope.row.type==1">+ {{ scope.row.money }}</span>
						</template>
					</el-table-column>
					<el-table-column prop="createTime" label="创建时间" width="180"></el-table-column>
				</el-table>
				<div style="text-align: center;margin-top: 10px;">
					<el-pagination @size-change="handleSizeChange2" @current-change="handleCurrentChange2"
						:page-sizes="[10, 20, 30, 50, 100]" :page-size="size" :current-page="page"
						layout="total,sizes, prev, pager, next" :total="walletData.total">
					</el-pagination>
				</div>
			</el-tab-pane>
			<el-tab-pane label="渠道收益明细" name="eighthGd" v-if="roleTypes==4">
				<el-table v-loading="tableDataLoading" :data="walletData.records">
					<el-table-column prop="id" label="编号" width="100"></el-table-column>
					<el-table-column prop="title" label="标题"></el-table-column>
					<el-table-column prop="content" label="内容"></el-table-column>
					<el-table-column prop="money" label="金额" width="100">
						<template slot-scope="scope">
							<span style="color: #f56c6c;" v-if="scope.row.type==2">- {{ scope.row.money }}</span>
							<span style="color: #006600;" v-if="scope.row.type==1">+ {{ scope.row.money }}</span>
						</template>
					</el-table-column>
					<el-table-column prop="createTime" label="创建时间" width="180"></el-table-column>
				</el-table>
				<div style="text-align: center;margin-top: 10px;">
					<el-pagination @size-change="handleSizeChange2" @current-change="handleCurrentChange2"
						:page-sizes="[10, 20, 30, 50, 100]" :page-size="size" :current-page="page"
						layout="total,sizes, prev, pager, next" :total="walletData.total">
					</el-pagination>
				</div>
			</el-tab-pane>
			<el-tab-pane label="钱包明细" name="eighthYh">
				<el-table v-loading="tableDataLoading" :data="walletData.records">
					<el-table-column prop="id" label="编号" width="100"></el-table-column>
					<el-table-column prop="title" label="标题"></el-table-column>
					<el-table-column prop="content" label="内容"></el-table-column>
					<el-table-column prop="money" label="金额" width="100">
						<template slot-scope="scope">
							<span style="color: #f56c6c;" v-if="scope.row.type==2">- {{ scope.row.money }}</span>
							<span style="color: #006600;" v-if="scope.row.type==1">+ {{ scope.row.money }}</span>
						</template>
					</el-table-column>
					<el-table-column prop="createTime" label="创建时间" width="180"></el-table-column>
				</el-table>
				<div style="text-align: center;margin-top: 10px;">
					<el-pagination @size-change="handleSizeChange2" @current-change="handleCurrentChange2"
						:page-sizes="[10, 20, 30, 50, 100]" :page-size="size" :current-page="page"
						layout="total,sizes, prev, pager, next" :total="walletData.total">
					</el-pagination>
				</div>
			</el-tab-pane>
			<el-tab-pane label="积分明细" name="eighthJf">
				<el-table v-loading="tableDataLoading" :data="integralData.records">
					<el-table-column prop="id" label="编号" width="100"></el-table-column>
					<!-- <el-table-column prop="title" label="标题"></el-table-column> -->
					<el-table-column prop="content" label="内容"></el-table-column>
					<el-table-column prop="num" label="金额" width="100">
						<template slot-scope="scope">
							<span style="color: #f56c6c;" v-if="scope.row.type==2">- {{ scope.row.num }}</span>
							<span style="color: #006600;" v-if="scope.row.type==1">+ {{ scope.row.num }}</span>
						</template>
					</el-table-column>
					<el-table-column prop="createTime" label="创建时间" width="180"></el-table-column>
				</el-table>
				<div style="text-align: center;margin-top: 10px;">
					<el-pagination @size-change="handleSizeChangeJf" @current-change="handleCurrentChangeJf"
						:page-sizes="[10, 20, 30, 50, 100]" :page-size="size" :current-page="page"
						layout="total,sizes, prev, pager, next" :total="integralData.total">
					</el-pagination>
				</div>
			</el-tab-pane>
			<el-tab-pane label="维修订单" name="myorder">
				<el-table v-loading="tableDataLoading" :data="tableData.records">
					<el-table-column fixed prop="carOrdersId" label="编号" width="80">
					</el-table-column>
					<el-table-column fixed prop="serviceName" label="服务名称">
					</el-table-column>
					<el-table-column fixed prop="channelUserName" label="渠道用户昵称" width="120">
					</el-table-column>
					<el-table-column prop="channelPhone" label="渠道用户手机号">
					</el-table-column>
					<el-table-column prop="carUserName" label="客户名称">
					</el-table-column>
					<el-table-column prop="carUserPhone" label="客户电话">
					</el-table-column>
					<el-table-column prop="carNo" label="车牌号">
					</el-table-column>
					<el-table-column prop="carBrand" label="车辆品牌">
					</el-table-column>
					<el-table-column prop="carModel" label="车辆型号">
					</el-table-column>
					<el-table-column prop="serviceUserName" label="服务员工名称">
					</el-table-column>
					<el-table-column prop="serviceStartImg" label="维修前图片" width="300">
						<template slot-scope="scope">
							<div v-if="scope.row.serviceStartImg">
								<span v-for="(item,index) in scope.row.serviceStartImg.split(',')" :key="index">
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
					<el-table-column prop="serviceEndImg" label="维修后图片" width="300">
						<template slot-scope="scope">
							<div v-if="scope.row.serviceEndImg">
								<span v-for="(item,index) in scope.row.serviceEndImg.split(',')" :key="index">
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
					<el-table-column prop="money" label="维修价格">
						<template slot-scope="scope">
							<span style="color: #f56c6c;cursor:pointer;">{{scope.row.money?scope.row.money:0}}元</span>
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
					<el-table-column fixed="right" prop="status" label="操作" width="120">
						<template slot-scope="scope">
							<el-button style="margin:5px;" size="mini" type="primary" plain @click="xiangqingBtn(scope.row)">材料详情</el-button>
						</template>
					</el-table-column>
				</el-table>
				<div style="text-align: center;margin-top: 10px;">
					<el-pagination @size-change="handleSizeChangeOr" @current-change="handleCurrentChangeOr"
						:page-sizes="[10, 20, 30, 50, 100]" :page-size="limit" :current-page="page"
						layout="total,sizes, prev, pager, next,jumper" :total="tableData.total">
					</el-pagination>
				</div>
			</el-tab-pane>
			<el-tab-pane label="用户订单" name="myorder2">
				<el-table v-loading="tableDataLoading" :data="tableData.records">
					<el-table-column fixed prop="carOrdersId" label="编号" width="80">
					</el-table-column>
					<el-table-column fixed prop="serviceName" label="服务名称">
					</el-table-column>
					<el-table-column fixed prop="channelUserName" label="渠道用户昵称" width="120">
					</el-table-column>
					<el-table-column prop="channelPhone" label="渠道用户手机号">
					</el-table-column>
					<el-table-column prop="carUserName" label="客户名称">
					</el-table-column>
					<el-table-column prop="carUserPhone" label="客户电话">
					</el-table-column>
					<el-table-column prop="carNo" label="车牌号">
					</el-table-column>
					<el-table-column prop="carBrand" label="车辆品牌">
					</el-table-column>
					<el-table-column prop="carModel" label="车辆型号">
					</el-table-column>
					<el-table-column prop="serviceUserName" label="服务员工名称">
					</el-table-column>
					<el-table-column prop="serviceStartImg" label="维修前图片" width="300">
						<template slot-scope="scope">
							<div v-if="scope.row.serviceStartImg">
								<span v-for="(item,index) in scope.row.serviceStartImg.split(',')" :key="index">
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
					<el-table-column prop="serviceEndImg" label="维修后图片" width="300">
						<template slot-scope="scope">
							<div v-if="scope.row.serviceEndImg">
								<span v-for="(item,index) in scope.row.serviceEndImg.split(',')" :key="index">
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
					<el-table-column prop="money" label="维修价格">
						<template slot-scope="scope">
							<span style="color: #f56c6c;cursor:pointer;">{{scope.row.money?scope.row.money:0}}元</span>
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
					<el-pagination @size-change="handleSizeChangeOr" @current-change="handleCurrentChangeOr"
						:page-sizes="[10, 20, 30, 50, 100]" :page-size="limit" :current-page="page"
						layout="total,sizes, prev, pager, next,jumper" :total="tableData.total">
					</el-pagination>
				</div>
			</el-tab-pane>
			<el-tab-pane label="渠道订单" name="myorder3">
				<el-table v-loading="tableDataLoading" :data="tableData.records">
					<el-table-column fixed prop="carOrdersId" label="编号" width="80">
					</el-table-column>
					<el-table-column fixed prop="serviceName" label="服务名称">
					</el-table-column>
					<el-table-column prop="carUserName" label="客户名称">
					</el-table-column>
					<el-table-column prop="carUserPhone" label="客户电话">
					</el-table-column>
					<el-table-column prop="carNo" label="车牌号">
					</el-table-column>
					<el-table-column prop="carBrand" label="车辆品牌">
					</el-table-column>
					<el-table-column prop="carModel" label="车辆型号">
					</el-table-column>
					<el-table-column prop="serviceUserName" label="服务员工名称">
					</el-table-column>
					<el-table-column prop="serviceStartImg" label="维修前图片" width="300">
						<template slot-scope="scope">
							<div v-if="scope.row.serviceStartImg">
								<span v-for="(item,index) in scope.row.serviceStartImg.split(',')" :key="index">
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
					<el-table-column prop="serviceEndImg" label="维修后图片" width="300">
						<template slot-scope="scope">
							<div v-if="scope.row.serviceEndImg">
								<span v-for="(item,index) in scope.row.serviceEndImg.split(',')" :key="index">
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
					<el-table-column prop="money" label="维修价格">
						<template slot-scope="scope">
							<span style="color: #f56c6c;cursor:pointer;">{{scope.row.money?scope.row.money:0}}元</span>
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
					<el-pagination @size-change="handleSizeChangeOr" @current-change="handleCurrentChangeOr"
						:page-sizes="[10, 20, 30, 50, 100]" :page-size="limit" :current-page="page"
						layout="total,sizes, prev, pager, next,jumper" :total="tableData.total">
					</el-pagination>
				</div>
			</el-tab-pane>
			<el-tab-pane label="师傅订单" name="myorder4" v-if="tableUsrData.isMasterOrders==1">
				<el-table v-loading="tableDataLoading" :data="tableData.records">
					<el-table-column fixed prop="carOrdersId" label="编号" width="80">
					</el-table-column>
					<el-table-column fixed prop="serviceName" label="服务名称">
					</el-table-column>
					<el-table-column prop="carUserName" label="客户名称">
					</el-table-column>
					<el-table-column prop="carUserPhone" label="客户电话">
					</el-table-column>
					<el-table-column prop="carNo" label="车牌号">
					</el-table-column>
					<el-table-column prop="carBrand" label="车辆品牌">
					</el-table-column>
					<el-table-column prop="carModel" label="车辆型号">
					</el-table-column>
					<el-table-column prop="serviceUserName" label="服务员工名称">
					</el-table-column>
					<el-table-column prop="serviceStartImg" label="维修前图片" width="300">
						<template slot-scope="scope">
							<div v-if="scope.row.serviceStartImg">
								<span v-for="(item,index) in scope.row.serviceStartImg.split(',')" :key="index">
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
					<el-table-column prop="serviceEndImg" label="维修后图片" width="300">
						<template slot-scope="scope">
							<div v-if="scope.row.serviceEndImg">
								<span v-for="(item,index) in scope.row.serviceEndImg.split(',')" :key="index">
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
					<el-table-column prop="money" label="维修价格">
						<template slot-scope="scope">
							<span style="color: #f56c6c;cursor:pointer;">{{scope.row.money?scope.row.money:0}}元</span>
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
					<el-pagination @size-change="handleSizeChangeOr" @current-change="handleCurrentChangeOr"
						:page-sizes="[10, 20, 30, 50, 100]" :page-size="limit" :current-page="page"
						layout="total,sizes, prev, pager, next,jumper" :total="tableData.total">
					</el-pagination>
				</div>
			</el-tab-pane>
			<el-tab-pane label="我的客户" name="kehu">
				<el-table v-loading="tableDataLoading" :data="withdrawData.records">
					<el-table-column prop="carOrdersId" label="编号" width="80">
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
				</el-table>
				<div style="text-align: center;margin-top: 10px;">
					<el-pagination @size-change="handleSizeChange11" @current-change="handleCurrentChange11"
						:page-sizes="[10, 20, 30, 50, 100]" :page-size="limit" :current-page="page"
						layout="total,sizes, prev, pager, next,jumper" :total="withdrawData.total">
					</el-pagination>
				</div>
			</el-tab-pane>
			<el-tab-pane label="维修统计" name="orderTj">
				<el-row>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">服务总数</div>
								<div class="text_color">
									<span>{{tableDatamin.serviceCount ? tableDatamin.serviceCount : 0}}</span>单
								</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">今日服务数</div>
								<div class="text_color">
									<span>{{tableDatamin.serviceNowCount ? tableDatamin.serviceNowCount : 0}}</span>单
								</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">客户总数</div>
								<div class="text_color">
									<span>{{tableDatamin.userCount ? tableDatamin.userCount : 0}}</span>人</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">今日客户数</div>
								<div class="text_color">
									<span>{{tableDatamin.userNowCount ? tableDatamin.userNowCount : 0}}</span>人</div>
							</div>
						</div>
					</el-col>

				</el-row>

			</el-tab-pane>
			<el-tab-pane label="股东统计" name="gudongTj"  v-if="roleTypes==3">
				<div style="font-size: 18px;color: #999;font-weight: 600;margin: 10px 20px;">收益统计</div>
				<el-row>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">总收益</div>
								<div class="text_color" v-if="userData.userMoney">
									<span>{{userData.userMoney.sumMoney ? userData.userMoney.sumMoney : 0}}</span>元
								</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">订单总量</div>
								<div class="text_color">
									<span>{{userData.serviceCount ? userData.serviceCount : 0}}</span>单</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">客户总数</div>
								<div class="text_color"><span>{{userData.userCount ? userData.userCount : 0}}</span>人
								</div>
							</div>
						</div>
					</el-col>

				</el-row>
				<div style="font-size: 18px;color: #999;font-weight: 600;margin: 10px 20px;">订单数据</div>
				<el-row>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">订单收入</div>
								<div class="text_color">
									<span>{{userData.ordersMoney ? userData.ordersMoney : 0}}</span>元
								</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">总订单数</div>
								<div class="text_color">
									<span>{{userData.ordersCount ? userData.ordersCount : 0}}</span>单</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">今日收入</div>
								<div class="text_color">
									<span>{{userData.ordersNowMoney ? userData.ordersNowMoney : 0}}</span>元</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">今日订单数</div>
								<div class="text_color">
									<span>{{userData.ordersNowCount ? userData.ordersNowCount : 0}}</span>单</div>
							</div>
						</div>
					</el-col>

				</el-row>
				<div style="font-size: 18px;color: #999;font-weight: 600;margin: 10px 20px;">订单管理</div>
				<el-row>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">全部订单</div>
								<div class="text_color">
									<span>{{userData.ordersCount ? userData.ordersCount : 0}}</span>单
								</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">进行中订单</div>
								<div class="text_color">
									<span>{{userData.ordersCount1 ? userData.ordersCount1 : 0}}</span>单</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">已完成订单</div>
								<div class="text_color">
									<span>{{userData.ordersCount2 ? userData.ordersCount2 : 0}}</span>单</div>
							</div>
						</div>
					</el-col>

				</el-row>
				<div style="font-size: 18px;color: #999;font-weight: 600;margin: 10px 20px;">收益管理</div>
				<el-row>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">总收益</div>
								<div class="text_color" v-if="userData.userMoney">
									<span>{{userData.userMoney.sumMoney ? userData.userMoney.sumMoney : 0}}</span>元
								</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">待结算收益</div>
								<div class="text_color" v-if="userData.userMoney">
									<span>{{userData.userMoney.money ? userData.userMoney.money : 0}}</span>元</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">已结算收益</div>
								<div class="text_color" v-if="userData.userMoney">
									<span>{{userData.userMoney.cashMoney ?userData.userMoney.cashMoney : 0}}</span>元
								</div>
							</div>
						</div>
					</el-col>
				</el-row>
			</el-tab-pane>
			<el-tab-pane label="渠道统计" name="gudongTj"  v-if="roleTypes==4">
				<div style="font-size: 18px;color: #999;font-weight: 600;margin: 10px 20px;">收益统计</div>
				<el-row>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">总收益</div>
								<div class="text_color" v-if="userData.userMoney">
									<span>{{userData.userMoney.sumMoney ? userData.userMoney.sumMoney : 0}}</span>元
								</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">订单总量</div>
								<div class="text_color">
									<span>{{userData.serviceCount ? userData.serviceCount : 0}}</span>单</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">客户总数</div>
								<div class="text_color"><span>{{userData.userCount ? userData.userCount : 0}}</span>人
								</div>
							</div>
						</div>
					</el-col>
			
				</el-row>
				<div style="font-size: 18px;color: #999;font-weight: 600;margin: 10px 20px;">订单数据</div>
				<el-row>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">订单收入</div>
								<div class="text_color">
									<span>{{userData.ordersMoney ? userData.ordersMoney : 0}}</span>元
								</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">总订单数</div>
								<div class="text_color">
									<span>{{userData.ordersCount ? userData.ordersCount : 0}}</span>单</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">今日收入</div>
								<div class="text_color">
									<span>{{userData.ordersNowMoney ? userData.ordersNowMoney : 0}}</span>元</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">今日订单数</div>
								<div class="text_color">
									<span>{{userData.ordersNowCount ? userData.ordersNowCount : 0}}</span>单</div>
							</div>
						</div>
					</el-col>
			
				</el-row>
				<div style="font-size: 18px;color: #999;font-weight: 600;margin: 10px 20px;">订单管理</div>
				<el-row>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">全部订单</div>
								<div class="text_color">
									<span>{{userData.ordersCount ? userData.ordersCount : 0}}</span>单
								</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">进行中订单</div>
								<div class="text_color">
									<span>{{userData.ordersCount1 ? userData.ordersCount1 : 0}}</span>单</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">已完成订单</div>
								<div class="text_color">
									<span>{{userData.ordersCount2 ? userData.ordersCount2 : 0}}</span>单</div>
							</div>
						</div>
					</el-col>
			
				</el-row>
				<div style="font-size: 18px;color: #999;font-weight: 600;margin: 10px 20px;">收益管理</div>
				<el-row>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">总收益</div>
								<div class="text_color" v-if="userData.userMoney">
									<span>{{userData.userMoney.sumMoney ? userData.userMoney.sumMoney : 0}}</span>元
								</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">待结算收益</div>
								<div class="text_color" v-if="userData.userMoney">
									<span>{{userData.userMoney.money ? userData.userMoney.money : 0}}</span>元</div>
							</div>
						</div>
					</el-col>
					<el-col :span="6" class="cards">
						<div class="box">
							<div class="box_num">
								<div class="box_color">已结算收益</div>
								<div class="text_color" v-if="userData.userMoney">
									<span>{{userData.userMoney.cashMoney ?userData.userMoney.cashMoney : 0}}</span>元
								</div>
							</div>
						</div>
					</el-col>
				</el-row>
			</el-tab-pane>
			<el-tab-pane label="我的积分商品" name="youhuiquanJf">
				<el-table v-loading="tableDataLoading" :data="tableDataYhq.content">
					<el-table-column prop="couponId" label="编号" width="80">
					</el-table-column>
					<!-- <el-table-column prop="platformType" label="优惠券平台">
						<template slot-scope="scope">
							<span v-if="scope.row.platformType==1">美团</span>
							<span v-else-if="scope.row.platformType==2">抖音</span>
							<span v-else-if="scope.row.platformType==3">快手</span>
							<span v-else>-</span>
						</template>
					</el-table-column>
					<el-table-column prop="tearoom.tearoomName" label="台球馆名称">
					</el-table-column> -->
					<el-table-column prop="couponName" label="名称" width="150">
					</el-table-column>
					<!-- <el-table-column prop="hour" label="使用时长">
					</el-table-column>
					<el-table-column prop="minHour" label="最低使用时长(小时)">
					</el-table-column> -->
					<el-table-column prop="teamRule" label="使用规则">
					</el-table-column>
					<el-table-column prop="buyRule" label="购买须知">
					</el-table-column>
					<el-table-column label="状态">
						<template slot-scope="scope">
							<span style="color: #3E8EF7;" v-if="scope.row.status == 1">未使用</span>
							<span v-if="scope.row.status == 2">已使用</span>
							<span v-if="scope.row.status == 3">已过期</span>
						</template>
					</el-table-column>
					<el-table-column prop="createTime" label="创建时间" width="150">
					</el-table-column>
				</el-table>
				<div style="text-align: center;margin-top: 10px;">
					<el-pagination @size-change="handleSizeChangeYhq" @current-change="handleCurrentChangeYhq"
						:page-sizes="[10, 20, 30, 50, 100]" :page-size="size" :current-page="page"
						layout="total,sizes, prev, pager, next" :total="tableDataYhq.totalElements">
					</el-pagination>
				</div>
			</el-tab-pane>

			<!-- 修改金额 -->
			<el-dialog :title="titles" :visible.sync="dialogFormVisible1" center>
				<div style="margin-bottom: 10px;" v-if="indexType==2||indexType==4">
					<span style="width: 200px;display: inline-block;text-align: right;">修改类型：</span>
					<el-radio-group v-model="type">
						<el-radio :label="1">添加</el-radio>
						<el-radio :label="2">减少</el-radio>
					</el-radio-group>
				</div>
				<div style="margin-bottom: 10px;" v-if="indexType==2">
					<span style="width: 200px;display: inline-block;text-align: right;">金额：</span>
					<el-input style="width:50%;" v-model="money" type="number" :min="0" :max="100" :controls="false"
						placeholder="请输入金额"></el-input>
				</div>
				<div style="margin-bottom: 10px;" v-if="indexType==1||indexType==3">
					<span style="width: 200px;display: inline-block;text-align: right;">结算金额：</span>
					<el-input style="width:50%;" v-model="money" type="number" :min="0" :max="100" :controls="false"
						placeholder="请输入金额"></el-input>
				</div>
				<div style="margin-bottom: 10px;" v-if="indexType==4">
					<span style="width: 200px;display: inline-block;text-align: right;">积分：</span>
					<el-input style="width:50%;" v-model="money" type="number" :min="0" :max="100" :controls="false"
						placeholder="请输入积分"></el-input>
				</div>
				<div style="margin-bottom: 10px;" v-if="indexType==2">
					<span style="width: 200px;display: inline-block;text-align: right;">标题：</span>
					<el-input style="width:50%;" v-model="title" type="text" :controls="false"
						placeholder="请输入标题"></el-input>
				</div>
				<div style="margin-bottom: 10px;" v-if="indexType==2">
					<span style="width: 200px;display: inline-block;text-align: right;">内容：</span>
					<el-input style="width:50%;" v-model="content" type="text" :controls="false"
						placeholder="请输入内容"></el-input>
				</div>
				<div slot="footer" class="dialog-footer">
					<el-button @click="dialogFormVisible1 = false">取 消</el-button>
					<el-button type="primary" v-if="tableDataLoadingje" v-loading="tableDataLoadingje">确 定</el-button>
					<el-button type="primary" @click="StairNoticeTo1()" v-if="!tableDataLoadingje">确 定</el-button>
				</div>
			</el-dialog>

			<!-- 修改信息 -->
			<el-dialog title="修改信息" :visible.sync="dialogFormVisibleXx" center>
				<div style="margin-bottom: 10px;" v-if="typeT==1">
					<span style="width: 200px;display: inline-block;text-align: right;">股东分红佣金比例：</span>
					<el-input style="width:50%;" v-model="money" type="number" :min="0" :max="100" :controls="false"
						placeholder="请输入股东分红佣金比例"></el-input>
				</div>
				<div style="margin-bottom: 10px;" v-if="typeT==2">
					<span style="width: 200px;display: inline-block;text-align: right;">二级佣金：</span>
					<el-input style="width:50%;" v-model="money" type="number" :min="0" :max="100" :controls="false"
						placeholder="请输入二级佣金"></el-input>
				</div>
				<div style="margin-bottom: 10px;" v-if="typeT==3">
					<span style="width: 200px;display: inline-block;text-align: right;">用户昵称：</span>
					<el-input style="width:50%;" v-model="money" :controls="false" placeholder="请输入用户昵称"></el-input>
				</div>
				<div style="margin-bottom: 10px;" v-if="typeT==4">
					<span style="width: 200px;display: inline-block;text-align: right;">手机号：</span>
					<el-input style="width:50%;" v-model="money" :controls="false" placeholder="请输入手机号"></el-input>
				</div>
				<div style="margin-bottom: 10px;" v-if="typeT==5">
					<span style="width: 200px;display: inline-block;text-align: right;">头像：</span>
					<el-upload class="avatar-uploader" v-model="money" style="display: inline-block;"
						:action="$http.adornUrlUp('alioss/upload')" :show-file-list="false"
						:on-success="handleAvatarSuccess1">
						<img v-if="money" :src="money" class="avatar"
							style="border-radius: 6px;width:148px;height: 148px;" />
						<i v-else class="el-icon-plus avatar-uploader-icon"></i>
					</el-upload>
				</div>
				<div style="margin-bottom: 10px;" v-if="typeT==6">
					<span style="width: 200px;display: inline-block;text-align: right;">用户钱包是否可修改：</span>
					<el-radio-group v-model="money">
						<el-radio :label="1">是</el-radio>
						<el-radio :label="2">否</el-radio>
					</el-radio-group>
				</div>
				<!-- <div style="margin-bottom: 10px;" v-if="typeT==6">
					<span style="width: 200px;display: inline-block;text-align: right;">邀请人邀请码：</span>
					<el-input style="width:50%;" v-model="money" :controls="false" placeholder="请输入邀请人邀请码"></el-input>
				</div> -->
				<div style="margin-bottom: 10px;" v-if="typeT==8">
					<span style="width: 200px;display: inline-block;text-align: right;">渠道佣金比例：</span>
					<el-input style="width:50%;" v-model="money" type="number" :min="0" :max="100" :controls="false"
						placeholder="请输入渠道佣金比例"></el-input>
				</div>
				<div style="margin-bottom: 10px;" v-if="typeT==7">
					<span style="width: 200px;display: inline-block;text-align: right;">修改类型：</span>
					<el-radio-group v-model="type">
						<el-radio :label="1">添加</el-radio>
						<el-radio :label="2">减少</el-radio>
					</el-radio-group>
				</div>
				<div style="margin-bottom: 10px;" v-if="typeT==7">
					<span style="width: 200px;display: inline-block;text-align: right;">积分：</span>
					<el-input style="width:50%;" v-model="money" type="number" :min="0" :max="100" :controls="false"
						placeholder="请输入积分"></el-input>
				</div>
				<div style="margin-bottom: 10px;" v-if="typeT==9">
					<span style="width: 200px;display: inline-block;text-align: right;">角色：</span>
					<el-checkbox-group v-model="money" style="display: inline-block;">
					    <el-checkbox label="1">普通用户</el-checkbox>
					    <el-checkbox label="2">员工用户</el-checkbox>
					    <el-checkbox label="3">股东用户</el-checkbox>
						<el-checkbox label="4">渠道用户</el-checkbox>
						<el-checkbox label="5">师傅用户</el-checkbox>
					</el-checkbox-group>
				</div>
				<div style="margin-bottom: 10px;" v-if="typeT==10">
					<span style="width: 200px;display: inline-block;text-align: right;">是否允许查看师傅订单：</span>
					<el-radio-group v-model="money">
						<el-radio :label="1">是</el-radio>
						<el-radio :label="2">否</el-radio>
					</el-radio-group>
				</div>
				<div slot="footer" class="dialog-footer">
					<el-button @click="dialogFormVisibleXx = false">取 消</el-button>
					<el-button type="primary" @click="StairNoticeToXx()">确 定</el-button>
				</div>
			</el-dialog>
			<!-- 材料详情 弹框 -->
			<el-dialog title="材料详情" :visible.sync="dialogFormVisibleXq" center width="80%">
				<div style="margin:20px;text-align: right;">
					<el-button style='margin-left:15px;' size="mini" type="primary" plain icon="document" @click="xqclick">
						刷新
					</el-button>
				</div>
				<el-table v-loading="tableDataLoadingU" :data="carOrdersDetailsList">
					<el-table-column fixed prop="carOrdersDetailsId" label="编号" width="80"></el-table-column>
					<el-table-column fixed prop="materialName" label="材料费" width="150">
					</el-table-column>
					<el-table-column label="材料图片">
						<template slot-scope="scope">
							<img v-if="scope.row.materialImg" :src="scope.row.materialImg" alt="" width="40" height="40">
						</template>
					</el-table-column>
					<el-table-column prop="materialMoney" label="材料费">
					</el-table-column>
					<el-table-column prop="wageMoney" label="手工费">
					</el-table-column>
					<el-table-column prop="createTime" label="创建时间">
					</el-table-column>
				</el-table>
			</el-dialog>
		</el-tabs>
	</div>
</template>
<script>
	export default {
		data() {
			return {
				btnisShow: false,
				store_id: '',
				store_idT: '',
				tableDataqqq: [],
				openValue: 1,
				closeValue: 2,
				state: 1,
				size: 10,
				limit: 10,
				page: 1,
				userId: '',
				phone: '',
				totalnum: 0,
				startTime: '',
				endTime: '',
				flag: 1,
				content: '',
				title: '',
				status: 0,
				info: {
					stockDate: this.getNowTime(), //日期
				},
				info2: {
					stockDate2: this.getNowTime2(), //日期
				},
				tableData: {},
				userData: [],
				tableDatamin: [],
				withdrawData: [],
				walletData: [],
				rechargeData: [],
				DiscussData: [],
				integralData:{},
				activeName: 'first',
				tableDataLoading: true,
				dialogFormVisible1: false,
				dialogFormVisibleuser: false,
				typeuser: '',
				relationId: '',
				type: '',
				money: '',
				useryonghuid: '',
				titleqqq: '',
				tableDataYhq: {},
				typeT: 1,
				dialogFormVisibleXx: false,
				userEntity: {},
				states: 4,
				classify: 1,
				statusmain: [{
						value: 1,
						label: '一级'
					},
					{
						value: 2,
						label: '二级'
					},
				],
				tableDataLoadingje: false,
				kamiData: {},
				indexType: 1,
				roleTypes:1,
				types:1,
				tableUsrData:{},
				dialogFormVisibleXq:false,
				carOrdersDetailsList:[],
				carOrdersId:'',
				tableDataLoadingU:false,
				integralNum:{},
				titles:'',
			}
		},
		methods: {
			// 返回上一级
			prev() {
				this.$router.back()
			},
			//处理默认选中当前日期
			getNowTime() {
				var now = new Date()
				var year = now.getFullYear() //得到年份
				var month = now.getMonth() //得到月份
				var date = now.getDate() //得到日期
				month = month + 1
				month = month.toString().padStart(2, '0')
				date = date.toString().padStart(2, '0')
				var defaultDate = `${year}-${month}-${date}`
				return defaultDate
				this.$set(this.info, 'stockDate', defaultDate)
			},
			//处理默认选中当前日期
			getNowTime2() {
				var now = new Date()
				var year = now.getFullYear() //得到年份
				var month = now.getMonth() - now.getMonth() //得到月份
				var date = now.getDate() - now.getDate() + 1 //得到日期
				month = month + 1
				month = month.toString().padStart(2, '0')
				date = date.toString().padStart(2, '0')
				var defaultDate = `${year}-${month}-${date}`
				return defaultDate
				this.$set(this.info, 'stockDate', defaultDate)
			},
			// 状态
			change(val, id) {
				this.$http({
					url: this.$http.adornUrl(`user/updateState/${id}`),
					method: 'post',
					data: this.$http.adornData({})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.$message({
							message: '操作成功',
							type: 'success',
							duration: 1500,
							onClose: () => {
								this.teamSelect()
							}
						})
					} else {
						this.$message({
							message: data.msg,
							type: 'warning',
							duration: 1500,
							onClose: () => {}
						})
					}

				})
			},
			// 删除评论
			deletes(row) {
				this.$confirm(`确定删除此条信息?`, '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$http({
						url: this.$http.adornUrl('comment/deleteComment'),
						method: 'post',
						params: this.$http.adornParams({
							'id': row.commentId
						})
					}).then(({
						data
					}) => {
						if (data.code == 0) {
							this.$message({
								message: '删除成功',
								type: 'success',
								duration: 1500,
								onClose: () => {
									this.userDiscuss()
								}
							})
						} else {
							this.$message({
								message: data.msg,
								type: 'warning',
								duration: 1500,
								onClose: () => {}
							})
						}
					})
				}).catch(() => {})
			},
			// 团长跳转详情页
			colonelClick(relationId) {
				this.$http({
					url: this.$http.adornUrl('admin/user/user_up_team_info'),
					method: 'get',
					params: this.$http.adornParams({
						'up_team': relationId,
					})
				}).then(({
					data
				}) => {
					let returnData = data.data
					let id = returnData.id
					this.$router.push({
						path: '/userDetail1',
						query: {
							userId: id
						}
					})
					this.dataSelect()
				})
			},
			// 详情跳转
			updates(row) {
				this.$router.push({
					path: '/userDetail1',
					query: {
						userId: row.id
					}
				})
				this.dataSelect()
			},
			// tabs切换
			handleClick(tab, event) {
				if (tab._props.label == '用户详情') {
					this.dataSelect()
				}
				if (tab._props.label == '维修订单') {
					this.limit = 10
					this.page = 1
					this.types = 1
					this.dingdanSelect()
				}
				if (tab._props.label == '用户订单') {
					this.limit = 10
					this.page = 1
					this.types = 2
					this.dingdanSelect()
				}
				if (tab._props.label == '渠道订单') {
					this.limit = 10
					this.page = 1
					this.types = 3
					this.dingdanSelect()
				}
				if (tab._props.label == '师傅订单') {
					this.limit = 10
					this.page = 1
					this.types = 4
					this.dingdanSelect()
				}



				if (tab._props.label == '维修统计') {
					this.teamSelect()
				}
				if (tab._props.label == '股东统计') {
					this.states = 5
					this.userSelect1()
				}
				if (tab._props.label == '渠道统计') {
					this.states = 5
					this.userSelectQd()
				}
				
				
				if (tab._props.label == '我的客户') {
					this.withdrawSelect()
				}
				if (tab._props.label == '我的积分') {
					this.integralSelect()
				}
				if (tab._props.label == '股东收益明细') {
					this.classify = 1
					this.walletSelect()
				}
				if (tab._props.label == '渠道收益明细') {
					this.classify = 3
					this.walletSelect()
				}
				if (tab._props.label == '钱包明细') {
					this.classify = 2
					this.walletSelect()
				}
				if (tab._props.label == '收益明细') {
					this.walletSelectS()
				}
				if (tab._props.label == '积分明细') {
					this.integralSelectS()
				}

				if (tab._props.label == '支付明细') {
					this.rechargeSelect()
				}
				if (tab._props.label == '用户评价') {
					this.userDiscuss()
				}
				if (tab._props.label == '我的团购券') {
					this.typeT = 1
					this.dataSelectYhq()
				}
				if (tab._props.label == '我的积分商品') {
					this.typeT = 2
					this.dataSelectYhq()
				}
				if (tab._props.label == '我的新人券') {
					this.typeT = 3
					this.dataSelectYhq()
				}
				if (tab._props.label == '我的兑换券') {
					this.dataSelectDhq()
				}

				if (tab._props.label == '兑换记录') {
					this.page = 1
					this.limit = 10
					this.youhuiquanSelect()
				}

			},
			handleSizeChange(val) {
				this.size = val;
				this.teamSelect()
			},
			handleCurrentChange(val) {
				this.page = val;
				this.teamSelect()
			},
			handleSizeChange1(val) {
				this.size = val
				this.userSelect1()
			},
			handleCurrentChange1(val) {
				this.page = val
				this.userSelect1()
			},
			handleSizeChange2(val) {
				this.size = val
				this.walletSelect()
			},
			handleCurrentChange2(val) {
				this.page = val
				this.walletSelect()
			},
			handleSizeChangeSy(val) {
				this.size = val
				this.walletSelectS()
			},
			handleCurrentChangeSy(val) {
				this.page = val
				this.walletSelectS()
			},
			handleSizeChangeJf(val) {
				this.size = val
				this.integralSelectS()
			},
			handleCurrentChangeJf(val) {
				this.page = val
				this.integralSelectS()
			},
			handleSizeChange3(val) {
				this.size = val
				this.rechargeSelect()
			},
			handleCurrentChange3(val) {
				this.page = val
				this.rechargeSelect()
			},
			handleSizeChange5(val) {
				this.size = val
				this.userDiscuss()
			},
			handleCurrentChange5(val) {
				this.page = val
				this.userDiscuss()
			},
			handleSizeChange8(val) {
				this.size = val
				this.userSelect2()
			},
			handleCurrentChange8(val) {
				this.page = val
				this.userSelect2()
			},
			handleSizeChange10(val) {
				this.size = val
				this.userSelect4()
			},
			handleCurrentChange10(val) {
				this.page = val
				this.userSelect4()
			},
			handleSizeChange11(val) {
				this.size = val
				this.withdrawSelect()
			},
			handleCurrentChange11(val) {
				this.page = val
				this.withdrawSelect()
			},
			handleSizeChange12(val) {
				this.size = val
				this.integralSelect()
			},
			handleCurrentChange12(val) {
				this.page = val
				this.integralSelect()
			},
			handleSizeChangeYhq(val) {
				this.size = val;
				this.dataSelectYhq()
			},
			handleCurrentChangeYhq(val) {
				this.page = val;
				this.dataSelectYhq()
			},
			handleSizeChangeDhq(val) {
				this.size = val;
				this.dataSelectDhq()
			},
			handleCurrentChangeDhq(val) {
				this.page = val;
				this.dataSelectDhq()
			},
			handleSizeChangeOr(val) {
				this.limit = val
				this.dingdanSelect()
			},
			handleCurrentChangeOr(val) {
				this.page = val
				this.dingdanSelect()
			},
			handleSizeChangeKm(val) {
				this.limit = val
				this.youhuiquanSelect()
			},
			handleCurrentChangeKm(val) {
				this.page = val
				this.youhuiquanSelect()
			},
			timeDate2() {
				this.rechargeSelect()
			},
			selectchaguan() {
				this.shopSelectchaguan()
			},
			//授权
			accredit(id, val) {
				this.$confirm(`确定要授权会员权限吗?`, '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$http({
						url: this.$http.adornUrl('admin/user/user_vip_grant'),
						method: 'post',
						params: this.$http.adornParams({
							user_id: id,
							type: val == 0 ? 1 : 0
						})
					}).then(({
						data
					}) => {
						this.$message({
							message: '修改成功',
							type: 'success',
							duration: 1500,
							onClose: () => {
								this.dataSelect()
							}
						})
					})
				}).catch(() => {})
			},
			// 更改状态
			stateChange(userId, type) {
				this.$confirm(`确定要更改用户状态吗?`, '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$http({
						url: this.$http.adornUrl(`user/updateUserStatusByUserId?userId=${userId}`),
						method: 'get',
						data: this.$http.adornData({})
					}).then(({
						data
					}) => {
						if (data.code == 0) {
							this.$message({
								message: '修改成功',
								type: 'success',
								duration: 1500,
								onClose: () => {
									this.dataSelect()
								}
							})
						} else {
							this.$message({
								message: data.msg,
								type: 'success',
								duration: 1500,
								onClose: () => {}
							})
						}

					})
				}).catch(() => {})
			},
			//获取球馆
			shopSelectchaguan() {
				this.$http({
					url: this.$http.adornUrl('tearoom/selectTearoomList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': 100,
						'tearoomName': this.titleqqq,
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data;
					this.tableDataqqq = returnData
				})
			},
			//修改用户身份
			Changeuser(userId, type) {
				console.log(userId, type)
				if (this.tableUsrData.tearoomId) {
					this.store_idT = this.tableUsrData.tearoomId
					this.typeuser = 3
				} else {
					this.store_idT = ''
					this.typeuser = 1
				}
				this.store_id = ''
				this.useryonghuid = userId

				if (type == 2) {
					this.$notify({
						title: '警告',
						message: '改用户为商家无须更改身份',
						type: 'warning',
						duration: 1500,
					});
					this.dialogFormVisibleuser = false
				} else {
					this.dialogFormVisibleuser = true
					this.shopSelectchaguan()
				}
			},
			addbaojie(store_id) {
				this.store_id = store_id
				// this.btnisShow = true
				//调用倒计时方法
				this.StairNoticeTo1user();
			},
			StairNoticeTo1user() {
				if (this.typeuser == 3) {
					if (this.store_id == '') {
						this.$notify({
							title: '提醒',
							message: '请选择绑定的商户',
							type: 'warning',
							duration: 1500,
						});
						return
					}
				} else {
					this.store_id = 0
				}
				this.$http({
					url: this.$http.adornUrl('user/updateUserByUserId'),
					method: 'post',
					data: this.$http.adornData({
						'userId': this.useryonghuid,
						'tearoomId': this.store_id,
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.$message({
							message: '操作成功',
							type: 'success',
							duration: 1500,
							onClose: () => {
								this.dialogFormVisibleuser = false
								this.dataSelect()
							}
						})
					} else {
						this.$message({
							message: data.msg,
							type: 'error',
							duration: 1500,
							onClose: () => {}
						})
					}
				})
			},
			// 获取数据列表
			dataSelect() {
				let userId = this.$route.query.userId
				// 用户信息
				this.$http({
					url: this.$http.adornUrl('user/' + userId),
					method: 'get',
					params: this.$http.adornParams({})
				}).then(({
					data
				}) => {
					if (data.code === 0) {
						let returnData = data.data;
						this.userEntity = returnData.userMoney;
						this.tableUsrData = returnData.userEntity
						if(this.tableUsrData.roleType){
							var arr = this.tableUsrData.roleType.split(',')
							for(var i in arr){
								if(arr[i]=='3'){
									this.roleTypes = 3
								}
								if(arr[i]=='4'){
									this.roleTypes = 4
								}
							}
							
						}
						this.phone = returnData.mobile
					}
				})
				// 用户积分
				this.$http({
					url: this.$http.adornUrl('integral/selectByUserId'),
					method: 'get',
					params: this.$http.adornParams({
						'userId':userId
					})
				}).then(({
					data
				}) => {
					if (data.code === 0) {
						let returnData = data.data;
						this.integralNum = returnData;
						// this.phone = returnData.mobile
					}
				})
			},
			// 获取维修统计
			teamSelect() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('carOrders/selectCarOrdersCount'),
					method: 'get',
					params: this.$http.adornParams({
						'userId': userId,

					})
				}).then(({
					data
				}) => {
					if (data.code === 0) {
						this.tableDataLoading = false
						let returnData = data.data;
						this.tableDatamin = returnData;
					}
				})
			},
			// 获取 股东统计
			userSelect1() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('carOrders/selectCarOrdersShareholderCount'),
					method: 'get',
					params: this.$http.adornParams({
						'userId': userId
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data;
					this.userData = returnData;
				})
			},
			// 获取 渠道统计
			userSelectQd() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('carOrders/selectCarOrdersShareholderCountByChannel'),
					method: 'get',
					params: this.$http.adornParams({
						'userId': userId
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data;
					this.userData = returnData;
				})
			},
			// 获取用户订单消息
			userSelect2() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('message/selectMessageByUserId'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.size,
						'state': this.states,
						'userId': userId
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data;
					this.userData = returnData;
				})
			},
			// 获取消息推送
			userSelect4() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('admin/user/user_msg_push'),
					method: 'get',
					params: this.$http.adornParams({
						user_id: userId,
						page: this.page,
						num: this.size
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data;
					this.userData = returnData;
				})
			},
			// 获取我的客户
			withdrawSelect() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('carOrders/selectCarUserNameList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.size,
						'userId': userId,
					})
				}).then(({
					data
				}) => {
					if (data.code === 0) {
						this.tableDataLoading = false
						let returnData = data.data;
						this.withdrawData = returnData;
					}
				})
			},
			// 获取我的积分
			integralSelect() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('integral/details'),
					method: 'get',
					params: this.$http.adornParams({
						'userId': userId,
						'page': this.page,
						'limit': this.size
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data;
					this.integralData = returnData;
				})
			},
			// 获取股东收益明细
			walletSelect() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('Details/queryUserMoneyDetails'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.size,
						'userId': userId,
						'classify':this.classify,
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.tableDataLoading = false
						let returnData = data.data;
						this.walletData = returnData;
					}
				})
			},
			// 收益明细
			walletSelectS() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('Details/selectInviteMoneyDetailsUserId'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.size,
						'userId': userId
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.tableDataLoading = false
						let returnData = data.data;
						this.walletData = returnData;
					}
				})
			},
			// 积分明细
			integralSelectS() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('integral/details'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.size,
						'userId': userId
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.tableDataLoading = false
						let returnData = data.data;
						this.integralData = returnData;
					}
				})
			},
			// 获取支付明细
			rechargeSelect() {
				if (this.endTime == '') {
					this.endTime = this.info.stockDate
				}
				if (this.startTime == '') {
					this.startTime = this.info2.stockDate2
				}
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('cash/selectUserRechargeByUserId'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.size,
						'endTime': this.endTime,
						'startTime': this.startTime,
						'userId': userId
					})

				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.tableDataLoading = false
						let returnData = data.data
						this.rechargeData = returnData
					}
				})
				this.tableDataLoading = true
			},
			// 获取用户评价
			userDiscuss() {
				let userId = this.$route.query.userId
				this.tableDataLoading = true
				this.$http({
					url: this.$http.adornUrl('comment/selectCommentList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.size,
						'userId': userId
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.tableDataLoading = false
						let returnData = data.data;
						this.DiscussData = returnData
					}
				})
			},
			// 不可提现金额支付
			rechargenone(index) {
				this.indexType = index
				if(index==1||index==2){
					this.titles = '结算收益'
				}else if(index==2){
					this.titles = '钱包'
				}else if(index==4){
					this.titles = '积分'
				}
				this.type = ''
				this.money = ''
				this.title = ''
				this.content = ''
				this.dialogFormVisible1 = true
				// this.tableDataLoadingje = false
				
			},
			StairNoticeTo1() {
				// let userId = this.$route.query.userId
				
				if(this.indexType==2){
					if (this.type == '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请选择修改类型',
							type: 'warning'
						})
						return
					}
					if (this.money == '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入金额',
							type: 'warning'
						})
						return
					}
					let userId = this.$route.query.userId
					this.$http({
						url: this.$http.adornUrl('user/updateUserMoney'),
						method: 'post',
						// data: this.$http.adornData({
						params: this.$http.adornParams({
							'money':this.money,
							'type':this.type,
							'title':this.title,
							'content':this.content,
							'userId':userId,
						})
					}).then(({
						data
					}) => {
						if (data.code == 0) {
							this.$message({
								message: '操作成功',
								type: 'success',
								duration: 1500,
								onClose: () => {
									this.dialogFormVisible1 = false
									this.dataSelect()
								}
							})
						} else {
							this.$message({
								message: data.msg,
								type: 'success',
								duration: 1500,
								onClose: () => {}
							})
						}
										
					})
					
				}else if(this.indexType==1){
					if (this.money == '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入金额',
							type: 'warning'
						})
						return
					}
					if (Number(this.money) < 0) {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '金额不能为负数',
							type: 'warning'
						})
						return
					}
					if ( Number(this.money) >Number(this.userEntity.money) ) {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '结算金额最多不能超过：'+Number(this.userEntity.money),
							type: 'warning'
						})
						return
					}
					let userId = this.$route.query.userId
					this.$confirm(`确定要进行结算?`, '提示', {
						confirmButtonText: '确定',
						cancelButtonText: '取消',
						type: 'warning'
					}).then(() => {
						this.$http({
							url: this.$http.adornUrl(`user/cashMoney?userId=${userId}`),
							method: 'post',
							// data: this.$http.adornData({
							params: this.$http.adornParams({
								'money':this.money,
								'userId':userId,
							})
						}).then(({
							data
						}) => {
							if (data.code == 0) {
								this.$message({
									message: '操作成功',
									type: 'success',
									duration: 1500,
									onClose: () => {
										this.dialogFormVisible1 = false
										this.dataSelect()
									}
								})
							} else {
								this.$message({
									message: data.msg,
									type: 'success',
									duration: 1500,
									onClose: () => {}
								})
							}
					
						})
					}).catch(() => {})
				}else if(this.indexType==3){
					if (this.money == '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入金额',
							type: 'warning'
						})
						return
					}
					if (Number(this.money) < 0) {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '金额不能为负数',
							type: 'warning'
						})
						return
					}
					if ( Number(this.money) >Number(this.userEntity.channelMoney) ) {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '结算金额最多不能超过：'+Number(this.userEntity.channelMoney),
							type: 'warning'
						})
						return
					}
					let userId = this.$route.query.userId
					this.$confirm(`确定要进行结算?`, '提示', {
						confirmButtonText: '确定',
						cancelButtonText: '取消',
						type: 'warning'
					}).then(() => {
						this.$http({
							url: this.$http.adornUrl(`user/cashChannelMoney`),
							method: 'post',
							// data: this.$http.adornData({
							params: this.$http.adornParams({
								'money':this.money,
								'userId':userId,
							})
						}).then(({
							data
						}) => {
							if (data.code == 0) {
								this.$message({
									message: '操作成功',
									type: 'success',
									duration: 1500,
									onClose: () => {
										this.dialogFormVisible1 = false
										this.dataSelect()
									}
								})
							} else {
								this.$message({
									message: data.msg,
									type: 'success',
									duration: 1500,
									onClose: () => {}
								})
							}
					
						})
					}).catch(() => {})
				}else if(this.indexType==4){
					if (this.type == '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请选择修改类型',
							type: 'warning'
						})
						return
					}
					if (this.money == '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入积分',
							type: 'warning'
						})
						return
					}
					let userId = this.$route.query.userId
					this.$http({
						url: this.$http.adornUrl('integral/updateUserIntegral'),
						method: 'post',
						// data: this.$http.adornData({
						params: this.$http.adornParams({
							'integral':this.money,
							'type':this.type,
							// 'title':this.title,
							// 'content':this.content,
							'userId':userId,
						})
					}).then(({
						data
					}) => {
						if (data.code == 0) {
							this.$message({
								message: '操作成功',
								type: 'success',
								duration: 1500,
								onClose: () => {
									this.dialogFormVisible1 = false
									this.dataSelect()
								}
							})
						} else {
							this.$message({
								message: data.msg,
								type: 'success',
								duration: 1500,
								onClose: () => {}
							})
						}
										
					})
					
				}
				
				
				
				// if (this.indexType == 1) {


				// 	if (Number(this.userEntity.money) <= 0) {
				// 		if (this.type == 2) {
				// 			this.$notify({
				// 				title: '提示',
				// 				duration: 1800,
				// 				message: '当前会员卡余额已为0，不可在减少！',
				// 				type: 'warning'
				// 			})
				// 			return
				// 		}
				// 	}
				// 	if (this.type == 2) {
				// 		if (Number(this.userEntity.money) < Number(this.money)) {
				// 			this.$notify({
				// 				title: '提示',
				// 				duration: 1800,
				// 				message: '减少金额不能多于：' + this.userEntity.money,
				// 				type: 'warning'
				// 			})
				// 			return
				// 		}
				// 	}
				// 	var url = `user/addCannotMoney/${userId}/${this.money}/${this.type}`
				// } else {

				// 	if (Number(this.userEntity.inviteMoney) <= 0) {
				// 		if (this.type == 2) {
				// 			this.$notify({
				// 				title: '提示',
				// 				duration: 1800,
				// 				message: '当前收益金额已为0，不可在减少！',
				// 				type: 'warning'
				// 			})
				// 			return
				// 		}
				// 	}
				// 	if (this.type == 2) {
				// 		if (Number(this.userEntity.inviteMoney) < Number(this.money)) {
				// 			this.$notify({
				// 				title: '提示',
				// 				duration: 1800,
				// 				message: '减少金额不能多于：' + this.userEntity.inviteMoney,
				// 				type: 'warning'
				// 			})
				// 			return
				// 		}
				// 	}
				// 	var url = `user/updateInviteMoney/${userId}/${this.money}/${this.type}`
				// }
				// this.tableDataLoadingje = true
				// this.$http({
				// 	url: this.$http.adornUrl(url),
				// 	method: 'post',
				// 	data: this.$http.adornData({})
				// }).then(({
				// 	data
				// }) => {
				// 	if (data.code == 0) {
				// 		this.$message({
				// 			message: '修改成功',
				// 			type: 'success',
				// 			duration: 1500,
				// 			onClose: () => {
				// 				this.type = ''
				// 				this.money = ''
				// 				this.tableDataLoadingje = false
				// 				this.dataSelect()
				// 			}
				// 		})
				// 		this.dialogFormVisible1 = false
				// 	} else {
				// 		this.$message.error(data.msg)
				// 	}

				// })
			},
			// 我的积分商品
			dataSelectYhq() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('selfCouponUser/list'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page - 1,
						'size': this.size,
						'couponName': '',
						'type': this.typeT,
						'nickName': '',
						'userId': userId

					})

				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data;
					this.tableDataYhq = returnData
				})
			},
			// 兑换券
			dataSelectDhq() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('message/selectMessageByType'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.size,
						'state': 100,
						'userId': userId
					})

				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data;
					this.tableDataYhq = returnData
				})
			},
			// 修改信息弹框
			ChangeuserUpdate(row, index) {
				this.typeT = index
				this.type = ''
				if (index == 3) {
					this.money = row.userName
				} else if (index == 4) {
					this.money = row.phone
				} else if (index == 5) {
					this.money = row.avatar
				} else if (index == 6) {
					this.money = row.isUpdateMoney
				} else if (index == 7) {
					this.money = row.inviterCode
				} else if (index == 8) {
					this.money = row.channelRate
				} else if (index == 9) { 
					this.money = row.roleType.split(',')
				} else if (index == 10) { 
					this.money = row.isMasterOrders
				} else if (index == 1) {
					this.money = row.rate
				} else if (index == 2) {
					this.money = row.feiRate
				} else {
					this.type = 1
					this.money = ''
				}
				this.dialogFormVisibleXx = true
			},
			handleAvatarSuccess1(file) {
				this.money = file.data;
			},
			// 修改信息
			StairNoticeToXx() {
				let userId = this.$route.query.userId
				var datas = {
					userId: userId
				}
				if (this.typeT == 1) {
					if (this.money === '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入佣金比例',
							type: 'warning'
						})
						return
					}
					datas.rate = this.money
				}
				if (this.typeT == 2) {
					if (this.money === '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入佣金比例',
							type: 'warning'
						})
						return
					}
					datas.feiRate = this.money
				}
				if (this.typeT == 3) {
					if (this.money === '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入用户昵称',
							type: 'warning'
						})
						return
					}
					datas.userName = this.money
				}
				if (this.typeT == 4) {
					if (this.money === '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入手机号',
							type: 'warning'
						})
						return
					}
					datas.phone = this.money
				}
				if (this.typeT == 5) {
					if (this.money === '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请上传头像',
							type: 'warning'
						})
						return
					}
					datas.avatar = this.money
				}
				if (this.typeT == 6) {
					if (this.money === '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请选择用户钱包是否可修改',
							type: 'warning'
						})
						return
					}
					datas.isUpdateMoney = this.money
				}
				if (this.typeT == 8) {
					if (this.money === '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入渠道佣金比例',
							type: 'warning'
						})
						return
					}
					datas.channelRate = this.money
				}
				if (this.typeT == 9) {
					if (this.money.length ==0) {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请选择用户角色',
							type: 'warning'
						})
						return
					}
					datas.roleType = this.money.toString()
				}
				if (this.typeT == 10) {
					if (this.money === ''||this.money ==null) {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请选择是否允许查看师傅订单',
							type: 'warning'
						})
						return
					}
					datas.isMasterOrders = this.money
				}
				
				
				if (this.typeT == 7) {
					if (this.type === '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请选择修改类型',
							type: 'warning'
						})
						return
					}
					if (this.money === '') {
						this.$notify({
							title: '提示',
							duration: 1800,
							message: '请输入积分',
							type: 'warning'
						})
						return
					}
					
					datas.integral = this.money
					datas.type = this.type
					this.$http({
						url: this.$http.adornUrl('integral/updateUserIntegral'),
						method: 'post',
						params: this.$http.adornParams(datas)
					}).then(({
						data
					}) => {
						if (data.code == 0) {
							this.$message({
								message: '修改成功',
								type: 'success',
								duration: 1500,
								onClose: () => {
									this.dataSelect()
								}
							})
							this.dialogFormVisibleXx = false
						} else {
							this.$message.error(data.msg)
						}
					})
				} else {
					this.$http({
						url: this.$http.adornUrl('user/updateUserByUserId'),
						method: 'post',
						data: this.$http.adornData(datas)
					}).then(({
						data
					}) => {
						if (data.code == 0) {
							this.$message({
								message: '修改成功',
								type: 'success',
								duration: 1500,
								onClose: () => {
									this.dataSelect()
								}
							})
							this.dialogFormVisibleXx = false
						} else {
							this.$message.error(data.msg)
						}
					})
				}
			},
			// 维修订单
			dingdanSelect() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				let carUserPhone = this.tableUsrData.phone
				this.$http({
					url: this.$http.adornUrl('carOrders/selectCarOrdersList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.limit,
						'userId': this.types==1?userId:'',
						'phone': '',
						'userName': '',
						'status': '',
						'startTime': '',
						'endTime': '',
						'carNo': '',
						'carUserName': '',
						'carUserPhone': this.types==2?carUserPhone:'',
						'serviceUserName': '',
						'serviceName': '',
						'channelUserId':this.types==3?userId:'',
						'masterUserId':this.types==4?userId:'',
					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data
					this.tableData = returnData
				})
			},
			// 兑换记录
			youhuiquanSelect() {
				this.tableDataLoading = true
				let userId = this.$route.query.userId
				this.$http({
					url: this.$http.adornUrl('admin/sdkInfo/getSdkList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.limit,
						'sdkRemarks': '',
						'status': '',
						'typeId': '',
						'nickName': '',
						'sdkContent': '',
						'userId': userId
					})
				}).then(({
					data
				}) => {
					console.log(data)
					this.tableDataLoading = false
					let returnData = data.data
					this.kamiData = returnData
				})
			},
			// 维修详情 弹框
			xiangqingBtn(row){
				this.carOrdersId = row.carOrdersId
				this.xiangqingSelect()
				this.dialogFormVisibleXq = true
			},
			// 维修详情
			xiangqingSelect() {
					this.tableDataLoadingU = true
					this.$http({
						url: this.$http.adornUrl('carOrders/selectCarOrdersById'),
						method: 'get',
						params: this.$http.adornParams({
							'carOrdersId': this.carOrdersId,
						})
					}).then(({
						data
					}) => {
						
						this.tableDataLoadingU = false
						if(data.code==0){
							this.carOrdersDetailsList = data.data.carOrdersDetailsList
						}
						
						
					})
			},
			xqclick(){
				this.xiangqingSelect()
			},
		},
		activated() {
			this.dataSelect()
		}
	}
</script>

<style scoped="scoped">
	.detailtabel h2 {
		margin-top: 0;
	}

	.detailtabel .table_main table {
		width: 100%;
	}

	.detailtabel .table_main {
		border: 1px solid #e8e8e8;
	}

	.detailtabel table tr {
		border-bottom: 1px solid #e8e8e8;
	}

	.detailtabel table tr th {
		background-color: #fafafa;
		padding: 16px 24px;
		border-right: 1px solid #e8e8e8;
		border-bottom: 1px solid #e8e8e8;
	}

	.detailtabel table tr td {
		padding: 16px 24px;
		border-right: 1px solid #e8e8e8;
		border-bottom: 1px solid #e8e8e8;
	}

	.detailtabel table th {
		color: rgba(0, 0, 0, .85);
		font-weight: 400;
		font-size: 14px;
		line-height: 1.5;
	}

	.border-rt {
		border-right: none !important;
	}

	.border-bt {
		border-bottom: none !important;
	}

	.table_main tr td.border-rt {
		width: 20%;
	}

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