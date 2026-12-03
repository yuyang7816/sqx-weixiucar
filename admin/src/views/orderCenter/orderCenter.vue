<template>
	<el-tabs v-model="activeName" @tab-click="handleClick">
		<el-tab-pane label="全部订单" name="first">
			<div style="display: inline-block;">
				<div style="position: relative;display: inline-block;margin: 5px;">
					<span>员工手机号：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入员工手机号"
						v-model="ordersTypeT"></el-input>&nbsp;&nbsp;
				</div>
				<div style="position: relative;display: inline-block;margin: 5px;">
					<span>员工昵称：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入员工昵称"
						v-model="userNameT"></el-input>&nbsp;&nbsp;
				</div>
				<div style="position: relative;display: inline-block;margin: 5px;">
					<span>客户名称：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入客户名称"
						v-model="carUserNameT"></el-input>&nbsp;&nbsp;
				</div>
				<div style="position: relative;display: inline-block;margin: 5px;">
					<span>客户电话：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入客户电话"
						v-model="carUserPhoneT"></el-input>&nbsp;&nbsp;
				</div>
				<div style="position: relative;display: inline-block;margin: 5px;">
					<span>渠道用户手机号：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入渠道用户手机号"
						v-model="channelPhoneT"></el-input>&nbsp;&nbsp;
				</div>
				<div style="position: relative;display: inline-block;margin: 5px;">
					<span>渠道用户昵称：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入渠道用户昵称"
						v-model="channelUserNameT"></el-input>&nbsp;&nbsp;
				</div>
				<div style="position: relative;display: inline-block;margin: 5px;">
					<span>师傅用户手机号：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入师傅用户手机号"
						v-model="masterPhoneT"></el-input>&nbsp;&nbsp;
				</div>
				<div style="position: relative;display: inline-block;margin: 5px;">
					<span>师傅用户昵称：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入师傅用户昵称"
						v-model="masterUserNameT"></el-input>&nbsp;&nbsp;
				</div>
				<div style="position: relative;display: inline-block;margin: 5px;">
					<span>服务员工名称：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入服务员工名称"
						v-model="serviceUserNameT"></el-input>&nbsp;&nbsp;
				</div>
				<div style="position: relative;display: inline-block;margin: 5px;">
					<span>服务名称：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入服务名称"
						v-model="serviceNameT"></el-input>&nbsp;&nbsp;
				</div>
				<div style="position: relative;display: inline-block;margin: 5px;">
					<span>车牌号：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入车牌号"
						v-model="carNoT"></el-input>&nbsp;&nbsp;
				</div>
				<div style="position: relative;display: inline-block;margin: 5px;">

					<span>状态：</span>
					<el-select v-model="statusT" style="width:150px;margin-left: 10px;" @change="select()">
						<el-option v-for="item in statesnum" :key="item.value" :label="item.label" :value="item.value">
						</el-option>
					</el-select>&nbsp;&nbsp;
				</div>
				<!-- <div style="position: relative;display: inline-block;margin: 5px;">
					<span>订单编号：</span>
					<el-input style="width: 200px;" @keydown.enter.native="select" placeholder="请输入订单编号"
						v-model="ordersNoT"></el-input>&nbsp;&nbsp;
				</div> -->
				<div style="margin:5px;display: inline-block;margin: 5px;">
					<span>开始时间：</span>
					<el-date-picker style="width: 160px;margin-left: 10px;" v-model="startTime" align="right"
						type="datetime" format="yyyy-MM-dd" value-format="yyyy-MM-dd" placeholder="选择开始时间">
					</el-date-picker>&nbsp;&nbsp;
				</div>
				<div style="margin:5px;display: inline-block;margin: 5px;">
					<span>截止时间：</span>
					<el-date-picker style="width: 160px;margin-left: 10px;" v-model="endTime" align="right"
						type="datetime" format="yyyy-MM-dd" value-format="yyyy-MM-dd" placeholder="选择截止时间">
					</el-date-picker>
				</div>
				<el-button style="margin-left:15px;" size="mini" type="primary" icon="document" @click="select">查询
				</el-button>
				<el-button style="margin-left:15px;" size="mini" type="primary" plain icon="document" @click="cleans">重置
				</el-button>
				<!-- <el-button style='margin-left:15px;' size="mini" type="primary" icon="document" @click="exportBtn">导出
				</el-button> -->
				<el-button style="margin-left:15px;" size="mini" type="warning" icon="document" @click="addBtn()"
					:disabled="!isAuth('orderCenter:add')">新增
				</el-button>

			</div>
			<el-table v-loading="tableDataLoading" :data="tableData.records">
				<el-table-column fixed prop="carOrdersId" label="编号" width="80">
				</el-table-column>
				<el-table-column fixed prop="userName" label="员工昵称" width="120">
					<template slot-scope="scope">
						<span style="color: #4f9dec;cursor: pointer;"
							@click="updates(scope.row.userId)">{{scope.row.userName ? scope.row.userName : '未绑定'}}</span>
					</template>
				</el-table-column>
				<el-table-column fixed prop="channelUserName" label="渠道用户昵称" width="120">
					<template slot-scope="scope">
						<span style="color: #4f9dec;cursor: pointer;"
							@click="updates(scope.row.channelUserId)">{{scope.row.channelUserName ? scope.row.channelUserName : '未绑定'}}</span>
					</template>
				</el-table-column>
				<el-table-column fixed prop="masterUserName" label="师傅用户昵称" width="120">
					<template slot-scope="scope">
						<span style="color: #4f9dec;cursor: pointer;"
							@click="updates(scope.row.masterUserId)">{{scope.row.masterUserName ? scope.row.masterUserName : '未绑定'}}</span>
					</template>
				</el-table-column>
				<el-table-column prop="phone" label="员工手机号">
				</el-table-column>
				<el-table-column prop="channelPhone" label="渠道用户手机号">
				</el-table-column>
				<el-table-column prop="masterPhone" label="师傅用户手机号">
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
				<el-table-column prop="createTime" fixed="right" label="操作" width="100">
					<template slot-scope="scope">
						<el-button style="margin:5px;" size="mini" type="warning" plain
							:disabled="!isAuth('orderCenter:update')" icon="document" @click="addBtn(scope.row)">修改
						</el-button>
						<el-button size="mini" type="danger" style="margin:5px"
							:disabled="!isAuth('orderCenter:delete')" @click="jiehshuClick(scope.row)">删除
						</el-button>
						<el-button size="mini" type="warning" v-if="scope.row.status === 1 " style="margin:5px"
							:disabled="!isAuth('orderCenter:update')" @click="wanchengClick(scope.row)">完成
						</el-button>
						<el-button style="margin:5px;" size="mini" type="primary" plain icon="document"
							@click="xiangqingBtn(scope.row)">材料详情
						</el-button>
					</template>
				</el-table-column>
			</el-table>
			<div style="color: #B94A48;font-size: 20px;margin-top: 10px;display: inline-block;">
				本页累计交易统计：{{totalMoney.toFixed(2)}}元</div>
			<div style="text-align: center;margin-top: 10px;">
				<el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
					:page-sizes="[10, 20, 30, 50, 100]" :page-size="limit" :current-page="page"
					layout="total,sizes, prev, pager, next,jumper" :total="tableData.total">
				</el-pagination>
			</div>
		</el-tab-pane>

		<!-- 员工用户列表 -->
		<el-dialog title="用户列表" :visible.sync="dialogFormVisibleU" center width="80%">
			<div style="margin:2% 0;display: inline-block;">
				<!-- <span>用户类型：</span>
				<el-select v-model="roleType" style="width:150px;margin-left: 10px;" @change="userclick()">
					<el-option v-for="item in roleTypenum" :key="item.value" :label="item.label" :value="item.value">
					</el-option>
				</el-select> -->
				<span>手机号</span>
				<el-input style="width: 150px;" @keydown.enter.native="userclick" clearable placeholder="请输入手机号"
					v-model="phone1"></el-input>&nbsp;&nbsp;
				<span>昵称</span>
				<el-input style="width: 150px;" @keydown.enter.native="userclick" clearable placeholder="请输入昵称"
					v-model="nickName2"></el-input>&nbsp;&nbsp;
				<el-button style='margin-left:15px;' size="mini" type="primary" icon="document" @click="userclick">
					查询
				</el-button>
				<el-button style='margin-left:15px;' size="mini" type="primary" icon="document" @click="userclose">
					重置
				</el-button>
			</div>
			<el-table width="780px" v-loading="tableDataLoadingU" :data="userIds.list">
				<el-table-column fixed prop="userId" label="编号" width="80"></el-table-column>
				<el-table-column fixed prop="userName" label="昵称" width="150">
					<template slot-scope="scope">
						<span style="color: #f56c6c;">{{ scope.row.userName ? scope.row.userName : '未绑定' }}</span>
					</template>
				</el-table-column>
				<el-table-column label="图像">
					<template slot-scope="scope">
						<img v-if="scope.row.avatar==null" src="~@/assets/img/avatar.png" alt="" width="40" height="40">
						<img v-else :src="scope.row.avatar" alt="" width="40" height="40">
					</template>
				</el-table-column>
				<el-table-column prop="phone" label="手机号">
					<template slot-scope="scope">
						<span style="color: #4f9dec;cursor: pointer;" @click="updates(scope.row)">
							{{ scope.row.phone ? scope.row.phone : '未绑定' }}
						</span>
					</template>
				</el-table-column>
				<el-table-column label="操作" width="120">
					<template slot-scope="scope">
						<el-button size="mini" type="primary" @click="confirm(scope.row)">确定
						</el-button>
					</template>
				</el-table-column>
			</el-table>
			<div style="text-align: center;margin-top: 10px;">
				<el-pagination @size-change="handleSizeChange2" @current-change="handleCurrentChange2"
					:page-sizes="[10, 20, 30, 50, 100]" :page-size="sizeU" :current-page="pageU"
					layout="total,sizes, prev, pager, next,jumper" :total="userIds.totalPage">
				</el-pagination>
			</div>
		</el-dialog>
		<!-- 添加维修 弹框 -->
		<el-dialog :title="titlse" :visible.sync="dialogFormVisibleXx" center width="70%">

			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">服务类型名称：</span>

				<el-radio-group v-model="serviceId" style="display: inline-block;" @change="serviceBtn()">
					<el-radio v-for="(item,index) in tableDataLx" :key="index" :label="item.id">{{item.name}}</el-radio>
				</el-radio-group>
			</div>
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">选择员工：</span>
				<el-input style="width:50%;" v-model="userNameA" @focus="userselect(2)" :controls="false"
					placeholder="请输入选择员工"></el-input>
			</div>
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">选择渠道用户：</span>
				<el-input style="width:50%;" v-model="channelUserName" @focus="userselect(4)" :controls="false"
					placeholder="请输入选择渠道用户"></el-input>
			</div>
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">选择师傅：</span>
				<el-input style="width:50%;" v-model="masterUserName" @focus="userselect(5)" :controls="false"
					placeholder="请输入选择渠道用户"></el-input>
			</div>
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">客户名称：</span>
				<el-input style="width:50%;" v-model="carUserName" :controls="false" placeholder="请输入客户名称"></el-input>
			</div>
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">客户电话：</span>
				<el-input style="width:50%;" v-model="carUserPhone" :controls="false" placeholder="请输入客户电话"></el-input>
			</div>
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">车牌号：</span>
				<el-input style="width:50%;" v-model="carNo" :controls="false" placeholder="请输入车牌号"></el-input>
			</div>
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">车辆品牌：</span>
				<el-input style="width:50%;" v-model="carBrand" :controls="false" placeholder="请输入车辆品牌"></el-input>
			</div>
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">车辆型号：</span>
				<el-input style="width:50%;" v-model="carModel" :controls="false" placeholder="请输入车辆型号"></el-input>
			</div>
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">服务技师名称：</span>
				<el-input style="width:50%;" v-model="serviceUserName" :controls="false"
					placeholder="请输入服务技师名称"></el-input>
			</div>
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">维修价格：</span>
				<el-input style="width:50%;" v-model="money" type="number" :min="0" :max="100" :controls="false"
					placeholder="请输入维修价格"></el-input>
			</div>
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">状态：</span>
				<el-radio-group v-model="status" style="display: inline-block;">
					<el-radio :label="1">服务中</el-radio>
					<el-radio :label="2">已完成</el-radio>
				</el-radio-group>
			</div>
			<div style="display: flex;align-items: center;margin: 10px;">
				<span style="display: inline-block;text-align: right;width: 200px;">维修前图片：</span>
				<div style="display: flex;">
					<div v-for="(item,index) of serviceStartImg" :key="index" style="display: inline-block;">
						<div style="position: relative;margin: 5px;" class="imgs imgs1">
							<img :src="item" class="avatar" style="width:148px;height: 148px;border-radius: 6px;" />
							<div @click="clear(index)" class="divhove dels dels1" v-if="serviceStartImg">
								<i class="el-icon-delete" style="margin: 0;font-size: 18px;color: #fff;"></i>
							</div>
						</div>
					</div>
					<el-upload class="avatar-uploader"
						style="width:148px;height:148px;background-color: #fbfdff; border: 1px dashed #c0ccda;border-radius: 6px;text-align: center;line-height: 148px;"
						:action="$http.adornUrlUp('alioss/upload')" :show-file-list="false"
						:on-success="handleUploadSuccess" :on-change="handleChange">
						<i class="el-icon-plus"></i>
					</el-upload>
				</div>
			</div>
			<div style="display: flex;align-items: center;margin: 10px;">
				<span style="display: inline-block;text-align: right;width: 200px;">维修后图片：</span>
				<div style="display: flex;">
					<div v-for="(item,index) of serviceEndImg" :key="index" style="display: inline-block;">
						<div style="position: relative;margin: 5px;" class="imgs imgs1">
							<img :src="item" class="avatar" style="width:148px;height: 148px;border-radius: 6px;" />
							<div @click="clear1(index)" class="divhove dels dels1"  v-if="serviceEndImg">
								<i class="el-icon-delete" style="margin: 0;font-size: 18px;color: #fff;"></i>
							</div>
						</div>
					</div>
					<el-upload class="avatar-uploader"
						style="width:148px;height:148px;background-color: #fbfdff; border: 1px dashed #c0ccda;border-radius: 6px;text-align: center;line-height: 148px;"
						:action="$http.adornUrlUp('alioss/upload')" :show-file-list="false"
						:on-success="handleUploadSuccess1" :on-change="handleChange1">
						<i class="el-icon-plus"></i>
					</el-upload>
				</div>
			</div>
			<div slot="footer" class="dialog-footer">
				<el-button @click="dialogFormVisibleXx = false">取 消</el-button>
				<el-button type="primary" @click="StairNoticeToXx()">确 定</el-button>
			</div>
		</el-dialog>
		<!-- 添加维修 弹框 -->
		<el-dialog title="完成订单" :visible.sync="dialogFormVisibleWc" center width="70%">
			<div style="display: flex;align-items: center;margin: 10px;">
				<span style="display: inline-block;text-align: left;width: 200px;">维修后图片：</span>
				<div style="display: flex;">
					<div v-for="(item,index) of serviceEndImg" :key="index" style="display: inline-block;">
						<div style="position: relative;margin: 5px;">
							<img :src="item" class="avatar" style="width:148px;height: 148px;border-radius: 6px;" />
							<div @click="clear1(index)" class="divhove" v-if="serviceEndImg">
								<i class="el-icon-delete" style="margin: 0;font-size: 18px;color: #fff;"></i>
							</div>
						</div>
					</div>
					<el-upload class="avatar-uploader"
						style="width:148px;height:148px;background-color: #fbfdff; border: 1px dashed #c0ccda;border-radius: 6px;text-align: center;line-height: 148px;"
						:action="$http.adornUrlUp('alioss/upload')" :show-file-list="false"
						:on-success="handleUploadSuccess1" :on-change="handleChange1">
						<i class="el-icon-plus"></i>
					</el-upload>
				</div>
			</div>
			<div slot="footer" class="dialog-footer">
				<el-button @click="dialogFormVisibleWc = false">取 消</el-button>
				<el-button type="primary" @click="StairNoticeToWc()">确 定</el-button>
			</div>
		</el-dialog>
		<!-- 材料详情 弹框 -->
		<el-dialog title="材料详情" :visible.sync="dialogFormVisibleXq" center width="80%">
			<div style="margin:20px;text-align: right;">
				<el-button style='margin-left:15px;' size="mini" type="primary" plain icon="document" @click="xqclick">
					刷新
				</el-button>
				<el-button style='margin-left:15px;' size="mini" type="primary" icon="document"
					:disabled="!isAuth('orderCenter:add')" @click="xqAdd()">
					添加
				</el-button>
			</div>
			<el-table v-loading="tableDataLoadingU" :data="carOrdersDetailsList">
				<el-table-column fixed prop="carOrdersDetailsId" label="编号" width="80"></el-table-column>
				<el-table-column fixed prop="materialName" label="材料费" width="150">
				</el-table-column>
				<el-table-column label="材料图片" width="200">
					<template slot-scope="scope">
						<div v-if="scope.row.materialImg">
							<span v-for="(item,index) in scope.row.materialImg.split(',')" :key="index">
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
				<el-table-column prop="materialMoney" label="材料费">
				</el-table-column>
				<el-table-column prop="wageMoney" label="手工费">
				</el-table-column>
				<el-table-column prop="videoUrl" label="视频" width="180">
					<template slot-scope="scope">
						<el-button style="margin: 10px 0;" size="mini" plain type="primary" icon="document"
							v-if="scope.row.videoUrl" @click="lookVid(scope.row.videoUrl)">查看</el-button>
						<span v-else>-</span>
					</template>
				</el-table-column>
				<el-table-column prop="createTime" label="创建时间">
				</el-table-column>
				<el-table-column label="操作" width="160">
					<template slot-scope="scope">
						<el-button style='margin:5px;' size="mini" type="primary" icon="document"
							:disabled="!isAuth('orderCenter:update')" @click="xqAdd(scope.row)">
							修改
						</el-button>
						<el-button style='margin:5px;' size="mini" type="warning" icon="document"
							:disabled="!isAuth('orderCenter:delete')" @click="xqDelete(scope.row)">
							删除
						</el-button>
					</template>
				</el-table-column>
			</el-table>
		</el-dialog>
		<!-- 添加维修 弹框 -->
		<el-dialog :title="titlse" :visible.sync="dialogFormVisibleXqAdd" center width="70%">
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">材料名称：</span>
				<el-input style="width:50%;" v-model="materialName" :controls="false" placeholder="请输入材料名称"></el-input>
			</div>
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">材料费：</span>
				<el-input style="width:50%;" v-model="materialMoney" :controls="false" placeholder="请输入材料费"></el-input>
			</div>
			<div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">工时费：</span>
				<el-input style="width:50%;" v-model="wageMoney" :controls="false" placeholder="请输入工时费"></el-input>
			</div>
			<div style="margin: 10px;display: flex;align-items: center;">
				<span style="display: inline-block;text-align: right;width: 200px;">材料图片：</span>
				<div style="display: flex;flex-wrap: wrap;">
					<div v-for="(item,index) of materialImg" :key="index" style="display: inline-block;">
						<div style="position: relative;margin: 5px;" class="imgs imgs1">
							<img :src="item" class="avatar" style="width:148px;height: 148px;border-radius: 6px;" />
							<div @click="clear2(index)" class="divhove dels dels1" v-if="materialImg">
								<i class="el-icon-delete" style="margin: 0;font-size: 18px;color: #fff;"></i>
							</div>
						</div>
					</div>
					<el-upload class="avatar-uploader"
						style="width:148px;height:148px;background-color: #fbfdff; border: 1px dashed #c0ccda;border-radius: 6px;text-align: center;line-height: 148px;"
						:action="$http.adornUrlUp('alioss/upload')" :show-file-list="false"
						:on-success="handleAvatarSuccess2">
						<i class="el-icon-plus"></i>
					</el-upload>
				</div>
			</div>
			<!-- <div style="margin: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">材料图片：</span>
				<div style="display: inline-block;">
					<el-upload class="avatar-uploader"
						style="width:148px;height:148px;background-color: #fbfdff; border: 1px dashed #c0ccda;border-radius: 6px;text-align: center;line-height: 148px;"
						:action="$http.adornUrlUp('alioss/upload')" :show-file-list="false"
						:on-success="handleAvatarSuccess2">
						<img v-if="materialImg" :src="materialImg" class="avatar"
							style="border-radius: 6px;width: 140px;height: 140px;" />
						<i v-else class="el-icon-plus avatar-uploader-icon"></i>
					</el-upload>
				</div>
			</div> -->
			<div style="margin-bottom: 10px;display: flex;align-items: center;">
				<span style="width: 200px;display: inline-block;text-align: right;">上传视频：</span>
				<div style="display: flex;flex-wrap: wrap;">
					<div v-for="(item,index) of videoUrl" :key="index"
						style="display: inline-block;">
						<div style="position: relative;margin: 5px;" class="imgs">
							<video v-if="item" :src="item" class="avatar" controls="controls"
								style="width: 200px;height:148px;">您的浏览器不支持视频播放</video>
							<!-- <img :src="item" class="avatar"
								style="width:148px;height: 148px;border-radius: 6px;" /> -->
							<div @click="clear3(index)" class="dels" v-if="item">
								<i class="el-icon-delete"
									style="margin: 0;font-size: 18px;color: #fff;"></i>
							</div>
						</div>
					</div>
					<el-upload class="avatar-uploader"
						style="width:148px;height:148px;background-color: #fbfdff; border: 1px dashed #c0ccda;border-radius: 6px;text-align: center;line-height: 148px;"
						:action="$http.adornUrlUp('alioss/upload')" :show-file-list="false":on-success="handleAvatarSuccess3"
						:before-upload="beforeUploadVideo" :on-progress="beforeUpload">
						<i class="el-icon-plus"></i>
					</el-upload>
				</div>
				
				
				<!-- <div
					style=" width:200px;height:148px;border: 1px dashed #c0ccda;border-radius: 6px;text-align: center;line-height: 148px;">
					<el-upload class="avatar-uploader" v-model="videoUrl" :action="$http.adornUrlUp('alioss/upload')"
						:show-file-list="false" multiple :on-success="handleAvatarSuccess3"
						:before-upload="beforeUploadVideo" :on-progress="beforeUpload">
						<video v-if="videoUrl" :src="videoUrl" class="avatar" controls="controls"
							style="width: 200px;height:148px;">您的浏览器不支持视频播放</video>
						<i v-else class="el-icon-plus avatar-uploader-icon iconss"></i>
						<el-progress type="circle" v-if="percentage3>0 && percentage3<=100" :percentage="percentage3"
							color="#efefef"></el-progress>
					</el-upload>
				</div> -->
			</div>
			<!-- <div style="margin-bottom: 10px;">
				<span style="width: 200px;display: inline-block;text-align: right;">视频链接：</span>
				<el-input v-model="videoUrl" style="width:50%;" placeholder="请输入视频链接"></el-input>
			</div> -->

			<div slot="footer" class="dialog-footer">
				<el-button @click="dialogFormVisibleXqAdd = false">取 消</el-button>
				<el-button type="primary" @click="StairNoticeToXq()">确 定</el-button>
			</div>
		</el-dialog>
		<!-- 服务视频 -->
		<el-dialog title="视频" :visible.sync="dialogFormVisibleVid" center>
			<div v-if="texts!=''">
				<div v-for="(item,index) in texts.split(',')" :key="index">
					<video v-if="item!=''&&item!=null" :src="item" ref="videoRef" width="400" controls style="margin: 30px 70px;"></video>
					<video v-else ref="videoRef" width="400" style="margin: 30px 70px;" type="audio/wav"
						controls="controls"></video>
				</div>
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
				state: 2,
				statusT: '',
				userName: '',
				ordersUserName: '',
				type: '',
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


				phone: '',
				content: '',
				startTime: '',
				endTime: '',

				activeName: 'first',
				tableDataLoading: false,
				dialogFormVisible2: false,
				dialogFormVisible: false,
				tableData: [],
				totalMoney: 0,
				info: {
					stockDate: this.getNowTime(), //日期
				},
				info2: {
					stockDate2: this.getNowTime2(), //日期
				},
				startTime: '',
				endTime: '',
				ordersType: '',
				ordersNoT: '',
				// 新增订单数据
				dialogFormVisibleO: false,
				dialogFormVisibleU: false,
				tableDataLoadingU: false,

				nickName2: '',
				inviterCode: '',
				phone1: '',
				roleType: 2,
				userIds: {}, //用户列表
				sizeU: 10,
				pageU: 1,

				dialogFormVisibleF: false,
				tableDataLoadingF: false,
				classify: '',
				classifyList: [{
						id: '',
						name: '全部'
					},
					{
						id: 1,
						name: '线上'
					},
					{
						id: 2,
						name: '线下'
					}
				],
				classifyIds: '',
				homeData1: [{
					id: 0,
					name: '全部'
				}],
				search: '',
				statusId: 0,
				statuss: [{
						id: '',
						title: '全部'
					},
					{
						id: 0,
						title: '进行中'
					},
					{
						id: 1,
						title: '待审核'
					},
					{
						id: 2,
						title: '已下架'
					},
					{
						id: 3,
						title: '拒绝'
					}
				],
				sizeF: 10,
				pageF: 1,
				choicenData: {},
				orderType: 1,
				ordersNo: '',

				fuwuName: '',
				orderNumber: 1,
				payMoney: 0,
				orderTakingMoney: 0,
				orderTakingId: '',
				remarks: '',
				isVip: '',
				userIdss: '',
				nickName1: '',
				isVipT: -1,
				isVipType: [{
						value: -1,
						label: '全部'
					},
					{
						value: 1,
						label: '是'
					},
					{
						value: 0,
						label: '否'
					},
				],

				dialogFormVisibleXd: false,
				times: '',
				is_busy: 0,
				timesList: [{
						roomTime: '00:00',
						type: 0
					}, {
						roomTime: '01:00',
						type: 0
					}, {
						roomTime: '02:00',
						type: 0
					}, {
						roomTime: '03:00',
						type: 0
					},
					{
						roomTime: '04:00',
						type: 0
					}, {
						roomTime: '05:00',
						type: 0
					}, {
						roomTime: '06:00',
						type: 0
					}, {
						roomTime: '07:00',
						type: 0
					},
					{
						roomTime: '08:00',
						type: 0
					}, {
						roomTime: '09:00',
						type: 0
					}, {
						roomTime: '10:00',
						type: 0
					}, {
						roomTime: '11:00',
						type: 0
					},
					{
						roomTime: '12:00',
						type: 0
					}, {
						roomTime: '13:00',
						type: 0
					}, {
						roomTime: '14:00',
						type: 0
					}, {
						roomTime: '15:00',
						type: 0
					},
					{
						roomTime: '16:00',
						type: 0
					}, {
						roomTime: '17:00',
						type: 0
					}, {
						roomTime: '18:00',
						type: 0
					}, {
						roomTime: '19:00',
						type: 0
					},
					{
						roomTime: '20:00',
						type: 0
					}, {
						roomTime: '21:00',
						type: 0
					}, {
						roomTime: '22:00',
						type: 0
					}, {
						roomTime: '23:00',
						type: 0
					},

				],
				xudanTime: '',
				year_time: '',
				orderId: '',
				end_time: '',
				xudanList: [],
				tableDataLoadingX: false,
				dialogFormVisibleXdL: false,
				dialogFormVisibleBz: false,

				dialogFormVisibleXx: false,
				dialogFormVisibleWc: false,

				carOrdersId: 1,
				serviceId: "", //服务id
				serviceName: "", //服务名称
				carUserName: "", //客户名称
				carUserPhone: "", //客户电话
				carNo: "", //车牌号
				carBrand: "", //车辆品牌
				carModel: "", //车辆型号
				serviceUserName: "", //服务技师名称
				serviceStartImg: [], //维修前图片
				serviceEndImg: [], //微信后图片
				money: 1, //维修价格
				status: 1, //状态 1服务中 2已完成
				userId: 1, //服务用户id
				userNameA: "",
				phoneA: "",
				titlse: '添加',
				tableDataLx: [],

				carNoT: '',
				carUserNameT: '',
				carUserPhoneT: '',
				serviceUserNameT: '',
				serviceNameT: '',
				ordersTypeT: '',
				userNameT: '',
				dialogFormVisibleXq: false,
				carOrdersDetailsList: [],
				dialogFormVisibleXqAdd: false,
				materialName: '',
				materialMoney: '',
				wageMoney: '',
				materialImg: [],
				roleTypenum: [{
						value: 2,
						label: '员工用户'
					},
					{
						value: 4,
						label: '渠道用户'
					},

				],
				channelPhoneT: '',
				channelUserNameT: '',
				channelPhone: '',
				channelUserName: '',
				channelUserId: '',
				masterUserName: '',
				masterPhone: '',
				masterUserId: '',
				masterUserNameT: '',
				masterPhoneT: '',


				percentage3: 0,
				videoUrl: [],
				texts: '',
				dialogFormVisibleVid: false,
				loading: false,
				fileList: [],


			}
		},
		methods: {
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
				var hh = now.getHours() < 10 ? "0" + now.getHours() : now.getHours();
				var mm = now.getMinutes() < 10 ? "0" + now.getMinutes() : now.getMinutes();
				var ss = now.getSeconds() < 10 ? "0" + now.getSeconds() : now.getSeconds();
				month = month + 1;
				month = month.toString().padStart(2, "0");
				date = date.toString().padStart(2, "0");
				var defaultDate = `${year}-${month}-${date} ${hh}:${mm}:${ss}`;
				return defaultDate
				this.$set(this.info, 'stockDate', defaultDate)
			},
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
				if (tab._props.label == '全部订单') {
					this.page = 1
					this.limit = 10
					this.ordersType = 1
					this.type = ''
					this.dataSelect()
				}

			},


			// 获取数据列表
			dataSelect() {
				this.tableDataLoading = true
				this.totalMoney = 0

				this.$http({
					url: this.$http.adornUrl('carOrders/selectCarOrdersList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.limit,
						'phone': this.ordersTypeT,
						'userName': this.userNameT,
						'status': this.statusT,
						'startTime': this.startTime,
						'endTime': this.endTime,
						'carNo': this.carNoT,
						'carUserName': this.carUserNameT,
						'carUserPhone': this.carUserPhoneT,
						'serviceUserName': this.serviceUserNameT,
						'serviceName': this.serviceNameT,
						'channelPhone': this.channelPhoneT,
						'channelUserName': this.channelUserNameT,
						'masterUserName': this.masterUserNameT,
						'masterPhone': this.masterPhoneT,




					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					for (var i in data.data.list) {
						if (data.data.list[i].payMoney) {
							this.totalMoney = this.totalMoney + data.data.list[i].payMoney
						}
					}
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
				this.userNameT = ''
				this.ordersTypeT = ''
				this.ordersUserName = ''
				this.ordersNoT = ''
				this.statusT = ''
				this.startTime = ''
				this.endTime = ''
				this.channelPhoneT = ''
				this.channelUserNameT = ''
				this.masterUserNameT = ''
				this.masterPhoneT = ''


				this.carNoT = ''
				this.carUserNameT = ''
				this.carUserPhoneT = ''
				this.serviceUserNameT = ''
				this.serviceNameT = ''
				this.dataSelect()
			},

			// 导出
			exportBtn() {
				this.$http({
					url: this.$http.adornUrl('orders/excelOrders'),
					method: 'get',
					responseType: 'blob',
					params: this.$http.adornParams({
						// 'page': page,
						// 'size': this.size,
						'phone': this.ordersType,
						'userName': this.userName,
						'goodsName': this.ordersUserName,
						'ordersNo': this.ordersNoT,
						'status': this.statusT,
						'startTime': this.startTime,
						'endTime': this.endTime
					})
				}).then(({
					data
				}) => {
					let blob = new Blob([data], {
						type: 'application/vnd.ms-excel,application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
					})
					if (window.navigator.msSaveOrOpenBlob) {
						navigator.msSaveBlob(blob)
					} else {
						let url = window.URL.createObjectURL(blob)
						let elink = document.createElement('a')
						elink.download = '订单列表.xlsx'
						elink.style.display = 'none'
						elink.href = url
						document.body.appendChild(elink)
						elink.click()
						document.body.removeChild(elink)
					}
				})
			},
			// 新增订单弹框
			orderAdd() {
				this.fuwuName = ''
				this.orderNumber = 1
				this.payMoney = 0
				this.orderTakingMoney = 0
				this.orderTakingId = ''
				this.remarks = ''
				this.isVip = ''
				this.userIdss = ''
				this.nickName1 = ''
				this.dialogFormVisibleO = true
			},
			// 获取用户列表弹框
			userselect(index) {
				this.phone1 = ''
				this.nickName2 = ''
				this.inviterCode = ''
				this.isVipT = -1
				this.isVip = ''
				this.pageU = 1
				this.roleType = index
				this.dialogFormVisibleU = true

				this.userClass()
			},
			// 获取用户列表
			userClass() {

				this.tableDataLoadingU = true
				this.$http({
					url: this.$http.adornUrl('user/selectUserList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.pageU,
						'limit': this.sizeU,
						'userName': this.nickName2,
						'startTime': '',
						'endTime': '',
						'roleType': this.roleType,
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
				this.inviterCode = ''
				this.isVipT = -1
				this.isVip = ''
				this.pageU = 1
				this.userClass()
			},
			// 确定用户
			confirm(row) {
				if (this.roleType == 2) {
					this.userId = row.userId
					this.userNameA = row.userName
					this.phoneA = row.phone
				} else if (this.roleType == 4) {
					this.channelUserId = row.userId
					this.channelUserName = row.userName
					this.channelPhone = row.phone
				} else if (this.roleType == 5) {
					this.masterUserId = row.userId
					this.masterUserName = row.userName
					this.masterPhone = row.phone
				}


				this.dialogFormVisibleU = false
			},

			// 结束订单
			jiehshuClick(row) {
				this.$confirm(`确定要删除订单?`, '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$http({
						url: this.$http.adornUrl('carOrders/deleteCarOrders'),
						method: 'post',
						params: this.$http.adornParams({
							'carOrdersId': row.carOrdersId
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
				}).catch(() => {})
			},
			// 退款
			refundClick(row) {
				this.$confirm(`确定退款?`, '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$http({
						url: this.$http.adornUrl('orders/refundOrders'),
						method: 'post',
						params: this.$http.adornParams({
							'ordersNo': row.ordersNo
						})
					}).then(({
						data
					}) => {
						if (data.code == 0) {
							this.$message({
								message: '退款成功',
								type: 'success',
								duration: 1500,
								onClose: () => {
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
				}).catch(() => {})
			},

			// 添加 弹框
			addBtn(row) {
				if (row) {
					this.titlse = '修改'
					this.carOrdersId = row.carOrdersId
					this.serviceId = Number(row.serviceId)
					this.serviceName = row.serviceName
					this.carUserName = row.carUserName
					this.carUserPhone = row.carUserPhone
					this.carNo = row.carNo
					this.carBrand = row.carBrand
					this.carModel = row.carModel
					this.serviceUserName = row.serviceUserName
					if (row.serviceStartImg) {
						this.serviceStartImg = row.serviceStartImg.split(',')
					} else {
						this.serviceStartImg = []
					}
					if (row.serviceEndImg) {
						this.serviceEndImg = row.serviceEndImg.split(',')
					} else {
						this.serviceEndImg = []
					}

					this.money = row.money
					this.status = row.status
					this.userId = row.userId
					this.userNameA = row.userName
					this.phoneA = row.phone
					if (row.channelUserName) {
						this.channelUserName = row.channelUserName
					} else {
						this.channelUserName = ''
					}
					if (row.channelUserId) {
						this.channelUserId = row.channelUserId
					} else {
						this.channelUserId = ''
					}
					if (row.masterUserName) {
						this.masterUserName = row.masterUserName
					} else {
						this.masterUserName = ''
					}
					if (row.masterUserId) {
						this.masterUserId = row.masterUserId
					} else {
						this.masterUserId = ''
					}



				} else {
					this.titlse = '添加'
					this.carOrdersId = ''
					this.serviceId = ''
					this.serviceName = ''
					this.carUserName = ''
					this.carUserPhone = ''
					this.carNo = ''
					this.carBrand = ''
					this.carModel = ''
					this.serviceUserName = ''
					this.serviceStartImg = [] //维修前图片
					this.serviceEndImg = [] //微信后图片
					this.money = ''
					this.status = 1
					this.userId = ''
					this.userNameA = ''
					this.phoneA = ''
					this.channelPhone = ''
					this.channelUserName = ''
					this.channelUserId = ''
					this.masterUserId = ''
					this.masterUserName = ''
					this.masterPhone = ''
				}

				this.dialogFormVisibleXx = true
			},
			// 确认添加
			StairNoticeToXx() {


				// if (this.roleType.length ==0) {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '请选择用户角色',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				// if (this.userName === '') {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '用户昵称不能为空',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				// if (this.phone === '') {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '手机号不能为空',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				// if (this.password === '') {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '密码不能为空',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				// if (this.avatar === '') {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '请上传头像',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				// if (this.rate === '') {
				// 	this.$notify({
				// 		title: '提示',
				// 		duration: 1800,
				// 		message: '请输入股东分红比例',
				// 		type: 'warning'
				// 	})
				// 	return
				// }
				if (this.titlse == '添加') {
					var url = 'carOrders/insertCarOrders'
				} else {
					var url = 'carOrders/updateCarOrders'
				}
				this.$http({
					url: this.$http.adornUrl(url),
					method: 'post',
					data: this.$http.adornData({
						'carOrdersId': this.carOrdersId,
						'serviceId': this.serviceId,
						'serviceName': this.serviceName,
						'carUserName': this.carUserName,
						'carUserPhone': this.carUserPhone,
						'carNo': this.carNo,
						'carBrand': this.carBrand,
						'carModel': this.carModel,
						'serviceUserName': this.serviceUserName,
						'serviceStartImg': this.serviceStartImg.toString(),
						'serviceEndImg': this.serviceEndImg.toString(),
						'money': this.money,
						'status': this.status,
						'userId': this.userId,
						'channelUserId': this.channelUserId,
						'masterUserId': this.masterUserId,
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
								this.dataSelect()
							}
						})
						this.dialogFormVisibleXx = false
					} else {
						this.$message.error(data.msg)
					}
				})
			},
			//上传成功
			handleUploadSuccess(file, fileList) {
				this.serviceStartImg.push(file.data)
			},
			handleChange(e) {
				console.log(e)
			},
			// 删除
			clear(index) {
				this.serviceStartImg.splice(index, 1);
			},
			handleAvatarSuccess1(file) {
				this.avatar = file.data;
			},
			handleAvatarSuccess2(file) {
				this.materialImg.push(file.data)
			},
			// 删除
			clear2(index) {
				this.materialImg.splice(index, 1);
			},
			handleUploadSuccess1(file, fileList) {
				this.serviceEndImg.push(file.data)
			},
			handleChange1(e) {
				console.log(e)
			},
			// 删除
			clear1(index) {
				this.serviceEndImg.splice(index, 1);
			},
			// 获取数据列表
			dataSelectlx() {
				this.$http({
					url: this.$http.adornUrl('banner/selectBannerPage'),
					method: 'get',
					params: this.$http.adornParams({
						'page': 1,
						'limit': 50,
						'state': -1,
						'classify': 10,
					})
				}).then(({
					data
				}) => {
					if (data && data.code === 0) {
						let returnData = data.data
						this.tableDataLx = returnData.list
					}

				})
			},
			serviceBtn() {
				for (var i in this.tableDataLx) {
					if (this.serviceId == this.tableDataLx[i].id) {
						this.serviceName = this.tableDataLx[i].name
					}
				}
			},
			// 结束订单
			StairNoticeToWc() {
				this.$confirm(`确定要完成订单?`, '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$http({
						url: this.$http.adornUrl('carOrders/accomplishCarOrders'),
						method: 'post',
						params: this.$http.adornParams({
							'carOrdersId': this.carOrdersId,
							'serviceEndImg': this.serviceEndImg.toString(),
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
									this.dataSelect()
									this.dialogFormVisibleWc = false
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
				}).catch(() => {})
			},
			wanchengClick(row) {
				this.carOrdersId = row.carOrdersId
				this.serviceEndImg = []
				this.dialogFormVisibleWc = true

			},
			// 维修详情 弹框
			xiangqingBtn(row) {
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
					if (data.code == 0) {
						this.carOrdersDetailsList = data.data.carOrdersDetailsList
					}


				})
			},
			xqclick() {
				this.xiangqingSelect()
			},
			xqAdd(row) {
				if (row) {
					this.titlse = '修改'
					this.carOrdersDetailsId = row.carOrdersDetailsId
					this.materialName = row.materialName
					this.materialMoney = row.materialMoney
					this.wageMoney = row.wageMoney
					if(row.materialImg){
						this.materialImg = row.materialImg.split(',')
					}else{
						this.materialImg = []
					}
					if(row.videoUrl){
						this.videoUrl = row.videoUrl.split(',')
					}else{
						this.videoUrl = []
					}
					
				} else {
					this.titlse = '添加'
					this.carOrdersDetailsId = ''
					this.materialName = ''
					this.materialMoney = ''
					this.wageMoney = ''
					this.materialImg = []
					this.videoUrl = []
				}

				this.dialogFormVisibleXqAdd = true
			},
			StairNoticeToXq() {

				if (this.materialName === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入材料名称',
						type: 'warning'
					})
					return
				}
				if (this.materialMoney === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入材料费',
						type: 'warning'
					})
					return
				}
				if (this.wageMoney === '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入工时费',
						type: 'warning'
					})
					return
				}
				if (this.materialImg.length ==0) {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请上传材料图片',
						type: 'warning'
					})
					return
				}
				if (this.titlse == '添加') {
					var url = 'carOrders/insertCarOrdersDetails'
				} else {
					var url = 'carOrders/updateCarOrdersDetails'
				}
				this.$http({
					url: this.$http.adornUrl(url),
					method: 'post',
					data: this.$http.adornData({
						'carOrdersId': this.carOrdersId,
						'carOrdersDetailsId': this.carOrdersDetailsId,
						'materialName': this.materialName,
						'materialMoney': this.materialMoney,
						'wageMoney': this.wageMoney,
						'materialImg': this.materialImg.toString(),
						'videoUrl': this.videoUrl.toString(),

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
								this.xiangqingSelect()
							}
						})
						this.dialogFormVisibleXqAdd = false
					} else {
						this.$message.error(data.msg)
					}
				})
			},
			// 删除材料
			xqDelete(row) {
				this.$confirm(`确定要删除此数据?`, '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$http({
						url: this.$http.adornUrl('carOrders/deleteCarOrdersDetails'),
						method: 'post',
						params: this.$http.adornParams({
							'carOrdersDetailsId': row.carOrdersDetailsId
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
									this.xiangqingSelect()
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
				}).catch(() => {})
			},
			// 视频上传
			handleAvatarSuccess3(file) {
				this.videoUrl.push(file.data);
				this.percentage3 = 0
			},
			clear3(index) {
				this.videoUrl.splice(index, 1);
			},
			// 限制上传格式
			beforeUploadVideo(file) {
				const isLt10M = file.size / 1024 / 1024 < 1024;
				if (['video/mp4', 'video/ogg', 'video/flv', 'video/avi', 'video/wmv', 'video/rmvb'].indexOf(file.type) == -
					1) {
					this.$message.error('请上传正确的视频格式');
					return false;
				}
				if (!isLt10M) {
					this.$message.error('上传视频大小不能超过1G哦!');
					return false;
					// // 低于10m不分片
					// // 分片大小
					// const chunkSize = 10 * 1024 * 1024
					// // 分片数量
					// const totalChunks = Math.ceil(file.size / chunkSize)
					// // 分片id
					// let identifier = new Date().getTime() + ((Math.random() * 999) | 0)
					// // 分片请求
					// const readChunk = (index => {
					// 	let start = (index - 1) * chunkSize
					// 	let end = Math.min(file.size, start + chunkSize)
					// 	// 分片文件
					// 	let chunk = file.slice(start, end)
					// 	// 请求参数
					// 	let formData = new FormData()
					// 	formData.set('chunkNumber', index)
					// 	formData.set('chunkSize', chunkSize)
					// 	formData.set('totalChunks', totalChunks)
					// 	formData.set('identifier', identifier)
					// 	formData.set('file', chunk)
					// 	formData.set('fileName', file.name)
					// 	// 发请求
					// 	return uploadChunk(file, '===', formData, index)
					// })
					// // 接口请求
					// const uploadChunk = (formData, idx) => {
					// 	return new Promise((resolve, reject) => {
					// 		console.log(file, resolve)
					// 		this.$http({
					// 			url: this.$http.adornUrlUp('alioss/upload'),
					// 			method: 'post',
					// 			params: this.$http.adornParams(file)
					// 		}).then(({
					// 			data
					// 		}) => {
					// 			if (data.code == 407) {
					// 				// 上传失败，重新上传chunkNumber、identifier不需要变
					// 				uploadChunk(formData, idx)
					// 			} else if (data.code == 200) {
					// 				// 上传成功
					// 				// 进度条
					// 				this.percentage3 = idx * parseInt(100 / totalChunks)
					// 				if (idx == totalChunks) {
					// 					// 上传结束之后关闭遮盖层且回显数据
					// 					let fileData = data.result
					// 					if (JSON.stringify(this.fileList).indexOf(JSON.stringify(
					// 							fileData)) == -1) {
					// 						this.fileList.push(fileData);
					// 						this.loading = false
					// 					}
					// 					this.$message.success('文件上传成功！');
					// 				}
					// 				return resolve(data)
					// 			} else {
					// 				// 上传失败，重新上传
					// 				this.loading = false
					// 				this.$message.error('文件上传失败，请重新上传！');
					// 			}
					// 		})


					// 	})
					// }

					// // 遍历分片数量
					// for (let i = 1; i < totalChunks + 1; i++) {
					// 	// 启动遮盖层
					// 	this.loading = true
					// 	// 依次发请求
					// 	readChunk(i);
					// }
				}
			},
			beforeUpload(file) {
				// this.videoUrl = []
				this.percentage3 = Math.ceil(file.percent)
			},
			// 查看服务详情
			lookVid(text) {
				this.texts = text
				this.dialogFormVisibleVid = true

			},

		},
		mounted() {
			this.dataSelect()
			this.dataSelectlx()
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
	.imgs {
		position: relative;
		border-radius: 6px;
		width: 200px;
		height: 148px;
		margin-right: 10px;
		display: inline-block;
	}
	.imgs1 {
		width: 148px;
	}
	
	.dels {
		position: absolute;
		top: 0;
		left: 0;
		display: none;
	}
	
	.dels .el-icon-delete {
		line-height: 148px;
		padding-left: 99px;
		font-size: 25px;
		color: #fff;
	}
	.dels1 .el-icon-delete {
		padding-left: 55px;
	}
	
	.imgs:hover .dels {
		width: 100%;
		height: 100%;
		background: #000;
		display: block;
		opacity: 0.5;
	}
</style>