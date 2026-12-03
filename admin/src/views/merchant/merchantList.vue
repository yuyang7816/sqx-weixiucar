<template>
	<div>
		<div style="margin:2% 0;display: inline-block;">
			<span>球馆名称：</span>
			<el-input style="width: 160px;" @keydown.enter.native="selectList" clearable placeholder="请输入球馆名称"
				v-model="storeNameT"></el-input>&nbsp;&nbsp;&nbsp;&nbsp;
		</div>
		<!-- <div style="margin:5px;display: inline-block;">
			<span>球馆电话：</span>
			<el-input style="width: 160px;" @keydown.enter.native="selectList" clearable placeholder="请输入球馆电话"
				v-model="tearoomPhoneT"></el-input>&nbsp;&nbsp;&nbsp;&nbsp;
		</div> -->

		<div style="margin:5px;display: inline-block;">
			<span>用户昵称：</span>
			<el-input style="width: 160px;" @keydown.enter.native="selectList" clearable placeholder="请输入用户昵称"
				v-model="userNameT"></el-input>&nbsp;&nbsp;&nbsp;&nbsp;
		</div>
		<div style="display: inline-block;">

			<el-button style='margin-left:15px;' size="mini" type="primary" icon="document"
				@click="selectList">查询</el-button>
			<el-button style='margin-left:15px;' size="mini" type="primary" icon="document"
				@click="cleans">重置</el-button>
			<el-button style='margin-left:15px;' size="mini" type="primary" icon="document"
				@click="addtea">添加</el-button>
		</div>
		<el-table v-loading="tableDataLoading" :data="tableData.list">
			<el-table-column fixed="left" prop="tearoomId" label="编号" width="80">
			</el-table-column>
			<el-table-column prop="nickname" label="用户昵称" width="120">
				<template slot-scope="scope">
					<span style="color: #4f9dec;cursor: pointer;"
						@click="updates(scope.row.userId)">{{scope.row.userName ? scope.row.userName : '未绑定'}}</span>
				</template>
			</el-table-column>
			<el-table-column prop="tearoomName" fixed="left" label="球馆名称" width="120">
			</el-table-column>
			<el-table-column prop="tearoomPhone" label="球馆电话">
			</el-table-column>
			<el-table-column prop="tearoomTitleImage" label="球馆logo">
				<template slot-scope="scope">
					<span v-if="scope.row.tearoomTitleImage == null">暂无图片</span>
					<img v-else :src="scope.row.tearoomTitleImage" alt="" width="40" height="40">
				</template>
			</el-table-column>
			<el-table-column prop="tearoomCoverImage" label="球馆轮播图" width="200">
				<template slot-scope="scope">
					<div v-if="scope.row.tearoomCoverImage">
						<span v-for="(item,index) in scope.row.tearoomCoverImage.split(',')">
							<el-popover placement="top-start" title="" trigger="hover">
								<img style="width: 50px; height: 50px;margin: 3px;" :src="item" alt="" slot="reference">
								<img style="width: 300px; height: 300px" :src="item" alt="">
							</el-popover>
						</span>
					</div>
				</template>
			</el-table-column>
			<!-- <el-table-column prop="nickname" label="商户昵称" width="120">
				<template slot-scope="scope">
					<span style="color: #4f9dec;cursor: pointer;"
						@click="updates(scope.row.merchant_id)">{{scope.row.user_info ? scope.row.user_info.nickname : '未绑定'}}</span>
				</template>
			</el-table-column> -->
			<el-table-column prop="store_address" label="球馆地址" width="200">
				<template slot-scope="scope">
					<div>
						{{scope.row.tearoomProvince}}{{scope.row.tearoomCity}}{{scope.row.tearoomDistrict}}{{scope.row.tearoomAddress}}
					</div>
					<div>经度：{{scope.row.tearoomLongitude ? scope.row.tearoomLongitude : '未绑定'}}</div>
					<div>纬度：{{scope.row.tearoomLatitude ? scope.row.tearoomLatitude : '未绑定'}}</div>
				</template>
			</el-table-column>
			<el-table-column prop="startTime" label="营业时间" width="100">
				<template slot-scope="scope">
					<div>{{scope.row.startTime}}--{{scope.row.endTime}}</div>
				</template>
			</el-table-column>
			<el-table-column prop="tearoomLabel" label="球馆标签">
			</el-table-column>
			<el-table-column prop="shopPoiId" label="快手球馆ID">
			</el-table-column>
			<el-table-column prop="sales" label="销量">
				<template slot-scope="scope">
					<span>{{scope.row.sales ? scope.row.sales : '0'}}</span>
				</template>
			</el-table-column>
			<el-table-column prop="score" label="球馆评分">
			</el-table-column>
			<el-table-column prop="status" fixed="right" label="状态" width="80">
				<template slot-scope="scope">
					<span style="color: #13ce66;" v-if="scope.row.status == 1">正常</span>
					<span style="color: #F56C6C;" v-if="scope.row.status == 2">打烊</span>
					<span style="color: #3E8EF7;" v-if="scope.row.status == 3">今日已满</span>
					<!-- <el-switch v-model="scope.row.ban_status" @change="change(scope.row.ban_status,scope.row)"
						:active-value="openValue" :inactive-value="closeValue" active-color="#13ce66"
						inactive-color="#ff4949">
					</el-switch> -->
				</template>
			</el-table-column>
			<!-- <el-table-column prop="margin_type" label="保证金类型" width="90">
        <template slot-scope="scope">
          <span style="color: #F56C6C;" v-if="scope.row.margin_type == 1">永久</span>
          <span style="color: #3E8EF7;" v-if="scope.row.margin_type == 2">年费</span>
          <span style="color: #3E8EF7;" v-if="scope.row.margin_type == null">未知</span>
        </template>
      </el-table-column>
      <el-table-column prop="margin_status" label="保证金状态" width="90">
        <template slot-scope="scope">
          <span style="color: #F56C6C;" v-if="scope.row.margin_status == 1">未缴纳</span>
          <span style="color: #3E8EF7;" v-if="scope.row.margin_status == 2">已缴纳</span>
        </template>
      </el-table-column>
      <el-table-column prop="margin_status" label="商品手续费" width="90">
        <template slot-scope="scope">
          <span>{{scope.row.margin_charge?scope.row.margin_charge:'暂无'}}</span>
        </template>
      </el-table-column>
      <el-table-column prop="margin_money" label="已交保证金" width="90">
        <template slot-scope="scope">
          <span>{{scope.row.margin_money?scope.row.margin_money:'暂无'}}</span>
        </template>
      </el-table-column>
      <el-table-column prop="min_margin_money" label="最低保证金" width="90">
        <template slot-scope="scope">
          <span>{{scope.row.min_margin_money?scope.row.min_margin_money:'暂无'}}</span>
        </template>
      </el-table-column> -->
			<el-table-column prop="createTime" label="创建时间" width="160">
			</el-table-column>
			<el-table-column label="操作" width="100" fixed="right">
				<template slot-scope="scope">
					<!-- <el-button size="mini" type="primary" @click="merchLook(scope.row)">查看
					</el-button> -->
					<el-button size="mini" type="primary" @click="merchDetails(scope.row)">详情
					</el-button>
					<el-button size="mini" type="primary" plain :disabled="!isAuth('merchantList:update')"
						v-if="scope.row.status == 1" @click="deblocking(scope.row,1)">打烊
					</el-button>
					<el-button size="mini" type="primary" v-if="scope.row.status ==1"
						:disabled="!isAuth('merchantList:update')" @click="deblocking(scope.row,2)">今日已满
					</el-button>
					<el-button size="mini" type="danger" :disabled="!isAuth('merchantList:update')"
						v-if="scope.row.status == 3||scope.row.status == 2" @click="deblocking(scope.row,3)">正常营业
					</el-button>
				</template>
			</el-table-column>
		</el-table>
		<div style="text-align: center;margin-top: 10px;">
			<el-pagination @size-change="handleSizeChange" @current-change="handleCurrentChange"
				:page-sizes="[10, 20, 30, 50, 100]" :page-size="size" :current-page="page"
				layout="total,sizes, prev, pager, next" :total="tableData.totalCount">
			</el-pagination>
		</div>
		<!-- 查看弹框-->
		<el-dialog title="查看商家" :visible.sync="dialogFormVisible" center>
			<el-form :model="form">
				<el-form-item label="球馆名称：" :label-width="formLabelWidth">
					<el-input v-model="form.tearoomName" v-if="isshop" disabled style="width:65%;"></el-input>
					<el-input v-model="form.tearoomName" v-if="!isshop" style="width:65%;"></el-input>
				</el-form-item>
				<el-form-item label="球馆logo：" :label-width="formLabelWidth">
					<img v-if="isshop" :src="form.tearoomTitleImage" class="avatar"
						style="border-radius: 6px;width: 148px;height: 148px;" />
					<div v-if="!isshop"
						style=" width:148px;height:148px;border: 1px dashed #c0ccda;border-radius: 6px;text-align: center;line-height: 148px;">
						<el-upload class="avatar-uploader" v-model="form.tearoomTitleImage"
							:action="$http.adornUrlUp('alioss/upload')" :show-file-list="false"
							:on-success="handleAvatarSuccess">
							<img v-if="form.tearoomTitleImage" :src="form.tearoomTitleImage" class="avatar"
								style="border-radius: 6px;width: 148px;height: 148px;" />
							<i v-else class="el-icon-plus avatar-uploader-icon"></i>
						</el-upload>
					</div>
				</el-form-item>
				<el-form-item label="球馆发货地址：" :label-width="formLabelWidth">
					<el-input v-model="form.shipAddress" v-if="isshop" disabled style="width:65%;"></el-input>
					<el-input v-model="form.shipAddress" v-if="!isshop" style="width:65%;"></el-input>
				</el-form-item>
				<el-form-item label="球馆退货地址：" :label-width="formLabelWidth">
					<el-input v-model="form.refundAddress" v-if="isshop" disabled style="width:65%;"></el-input>
					<el-input v-model="form.refundAddress" v-if="!isshop" style="width:65%;"></el-input>
				</el-form-item>
				<el-form-item label="球馆退货收货人：" :label-width="formLabelWidth">
					<el-input v-model="form.refundContact" v-if="isshop" disabled style="width:65%;"></el-input>
					<el-input v-model="form.refundContact" v-if="!isshop" style="width:65%;"></el-input>
				</el-form-item>
				<el-form-item label="球馆退货手机号：" :label-width="formLabelWidth">
					<el-input v-model="form.refundMobile" v-if="isshop" disabled style="width:65%;"></el-input>
					<el-input v-model="form.refundMobile" v-if="!isshop" style="width:65%;"></el-input>
				</el-form-item>
			</el-form>
			<div slot="footer" class="dialog-footer" v-if="!isshop">
				<el-button @click="dialogFormVisible = false">取 消</el-button>
				<el-button type="primary" @click="disposeNoticeTo()">确 定</el-button>
			</div>
		</el-dialog>
		<!-- 添加弹框 -->
		<el-dialog title="添加球馆" :visible.sync="dialogFormVisible1" center width="80%">
			<el-form>
				<div class="shop_item">
					<div class="shop_content" style="max-width: 800px;margin: auto;">
						<div class="content_item" style="margin-bottom: 10px;">
							<div style="display: flex;align-items: center;margin: 2% 0;">
								<span style="display: inline-block;text-align: left;width: 120px;">球馆logo：</span>
								<div
									style="width:148px;height:148px;background-color: #fbfdff; border: 1px dashed #c0ccda;border-radius: 6px;text-align: center;line-height: 148px;">
									<el-upload class="avatar-uploader" v-model="tearoomTitleImage"
										:action="$http.adornUrlUp('alioss/upload')" :show-file-list="false"
										:on-success="handleAvatarSuccess3">
										<img v-if="tearoomTitleImage" :src="tearoomTitleImage" class="avatar"
											style="width: 148px;height: 148px;border-radius:6px;" />
										<i v-else class="el-icon-plus avatar-uploader-icon"
											style="font-size: 28px;color: #8c939d"></i>
									</el-upload>
								</div>
							</div>
						</div>
						<div class="content_item" style="margin-bottom: 10px;">
							<div style="display: flex;align-items: center;margin: 2% 0;">
								<span style="display: inline-block;text-align: left;width: 120px;">球馆轮播图：</span>
								<div style="display: flex;">
									<div v-for="(item,index) of tearoomCoverImage" :key="index"
										style="display: inline-block;">
										<div style="position: relative;margin: 5px;">
											<img :src="item" class="avatar"
												style="width:148px;height: 148px;border-radius: 6px;" />
											<div @click="clear(index)" class="divhove" v-if="tearoomCoverImage">
												<i class="el-icon-delete"
													style="margin: 0;font-size: 18px;color: #fff;"></i>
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
						</div>
						<div class="content_item" style="margin-bottom: 10px;">
							<span style="width: 120px;display: inline-block;text-align: left;">绑定用户：</span>
							<el-input v-model="nickName1" @focus="userselect()" style="width:50%;" class="margin15"
								placeholder="请选择绑定用户">
							</el-input>
						</div>
						<div class="content_item" style="margin-bottom: 10px;">
							<span style="width: 120px;text-align: left;display:inline-block;">球馆名称:</span>
							<el-input style="width:50%;" class="margin15" placeholder="请输入球馆名称" v-model="tearoomName"
								autosize></el-input>
						</div>
						<div class="content_item" style="margin-bottom: 10px;">
							<span style="width: 120px;text-align: left;display:inline-block;">球馆电话:</span>
							<el-input style="width:50%;" class="margin15" placeholder="请输入球馆电话" v-model="storephone"
								autosize></el-input>
						</div>
						<div class="content_item" style="margin-bottom: 10px;">
							<span style="display: inline-block;text-align: left;width: 120px;">快手球馆ID:</span>
							<el-input style="width:50%;" class="margin15" placeholder="请输入快手球馆ID" v-model="shopPoiId"
								autosize></el-input>
						</div>
						<!-- <div class="content_item" style="margin-bottom: 10px;">
							<span style="display: inline-block;text-align: left;width: 120px;">平台收费手续费:</span>
							<el-input style="width:50%;" class="margin15" placeholder="请输入平台收费手续费"
								v-model="margin_charge" autosize></el-input>
						</div> -->
						<div class="content_item" style="position: relative;margin: 10px 0;">
							<span style="display: inline-block;text-align: left;width: 120px;">店铺状态:</span>
							<div class="margin15" style="position: absolute;top: 0;">
								<el-radio-group v-model="banstatus" style="margin-left: 123px;">
									<el-radio :label="1">正常</el-radio>
									<el-radio :label="2">打烊</el-radio>
									<el-radio :label="3">今日已满</el-radio>
								</el-radio-group>
							</div>
						</div>
						<div class="content_item" style="margin-bottom: 10px;">
							<span style="display: inline-block;text-align: left;width: 120px;">球馆标签:</span>
							<div style="display: inline-block;width: auto;">
								<span v-if="tearoomLabel" style="display: inline-block;width: auto;">
									<el-tag v-for="(item,index) of tearoomLabel" :key="index" type="info" closable
										@close="bqClose(index)">{{item}}</el-tag>
								</span>
								<el-input style="width:133px;" class="margin15" placeholder="请输入标签" v-model="bq"
									autosize @keydown.enter.native="addBq"></el-input>
								<el-button type="primary" plain @click="addBq()">确定</el-button>
							</div>
						</div>
						<div class="content_item" style="margin-bottom: 10px;">
							<span span style="display: inline-block;text-align: left;width: 120px;">城市：</span>
							<el-cascader style="width:50%" size="large" :options="options" ref="cascaderAddr"
								v-model="storeAddress" :placeholder="storeAddre" @change="handleChange55"
								:value="storeAddre">
							</el-cascader>
						</div>
						<div class="content_item" style="margin-bottom: 10px;">
							<span style="display: inline-block;text-align: left;width: 120px;">球馆地址:</span>
							<el-input style="width:50%;" class="margin15" placeholder="请输入球馆地址" v-model="tearoomAddress"
								autosize @keydown.enter.native="selectDz"></el-input>
							<el-button type="info" plain @click="selectDz()">获取经纬度</el-button>
						</div>
						<div class="content_item" style="margin-bottom: 10px;">
							<span style="display: inline-block;text-align: left;width: 120px;">球馆经度:</span>
							<el-input style="width:50%;" class="margin15" disabled placeholder="请输入球馆经度"
								v-model="tearoomLatitude" autosize></el-input>
						</div>
						<div class="content_item" style="margin-bottom: 10px;">
							<span style="display: inline-block;text-align: left;width: 120px;">球馆纬度:</span>
							<el-input style="width:50%;" class="margin15" disabled placeholder="请输入球馆纬度"
								v-model="tearoomLongitude" autosize></el-input>

						</div>
						<div class="content_item" style="margin-bottom: 10px;">
							<span style="display: inline-block;text-align: left;width: 120px;">开店时间：</span>
							<!-- <el-input v-model="openTime" placeholder="请输入排序号" type="data" min="0" style="width:50%;"></el-input> -->
							<el-time-select v-model="startTime" :picker-options="{
						  start: '00:00',
						  step: '00:15',
						  end: '24:00'
						}" placeholder="选择开店时间" style="width:50%;">
							</el-time-select>
						</div>
						<div class="content_item" style="margin-bottom: 10px;">
							<span style="display: inline-block;text-align: left;width: 120px;">闭店时间：</span>
							<!-- <el-input v-model="closeTime" placeholder="请输入排序号" type="data" min="0" style="width:50%;"></el-input> -->
							<el-time-select v-model="endTime" :picker-options="{
						  start: '00:00',
						  step: '00:15',
						  end: '24:00'
						}" placeholder="选择闭店时间" style="width:50%;">
							</el-time-select>
						</div>
						<!-- <div class="content_item" style="margin-bottom: 10px;">
							<span style="display: inline-block;text-align: left;width: 120px;">营业时间:</span>
							<el-time-picker is-range v-model="store_time" range-separator="至" start-placeholder="开始时间"
								value-format="HH:mm" end-placeholder="结束时间" placeholder="选择时间范围">
							</el-time-picker>
						</div> -->
						<div>
							<div id="container1" style="width:80%;height:500px;margin-left: 10%;"></div>
						</div>
					</div>
				</div>
			</el-form>
			<div slot="footer" class="dialog-footer">
				<el-button @click="dialogFormVisible1 = false">取 消</el-button>
				<el-button type="primary" @click="addteaclassroom()">确 定</el-button>
			</div>
		</el-dialog>
		<!-- 用户列表 -->
		<el-dialog title="用户列表" :visible.sync="dialogFormVisible3" center>
			<div style="margin:2% 0;display: inline-block;">
				<span>手机号：</span>
				<el-input style="width: 150px;" @keydown.enter.native="userclick" clearable placeholder="请输入手机号"
					v-model="phone1"></el-input>&nbsp;&nbsp;&nbsp;&nbsp;
				<span>昵称：</span>
				<el-input style="width: 150px;" @keydown.enter.native="userclick" clearable placeholder="请输入昵称"
					v-model="nickName2"></el-input>
				<el-button style='margin-left:15px;' size="mini" type="primary" icon="document" @click="userclick">
					查询
				</el-button>
				<el-button style='margin-left:15px;' size="mini" type="primary" icon="document" @click="userclose">
					重置
				</el-button>
			</div>
			<el-table width="780px" v-loading="tableDataLoading4" :data="userIds.list">
				<el-table-column prop="userId" fixed label="编号" width="80">
				</el-table-column>
				<el-table-column prop="userName" label="昵称">
					<template slot-scope="scope">
						<span style="color: #f56c6c;">{{scope.row.userName ? scope.row.userName : '未设置'}}</span>
					</template>
				</el-table-column>
				<el-table-column prop="phone" label="手机号">
					<template slot-scope="scope">
						<span>{{scope.row.phone ? scope.row.phone : '未绑定'}}</span>
					</template>
				</el-table-column>
				<el-table-column prop="createTime" label="创建时间">
				</el-table-column>
				<el-table-column label="操作" fixed='right'>
					<template slot-scope="scope">
						<el-button size="mini" type="primary" @click="confirm(scope.row)">确定
						</el-button>

					</template>
				</el-table-column>
			</el-table>
			<div style="text-align: center;margin-top: 10px;">
				<el-pagination @size-change="handleSizeChange2" @current-change="handleCurrentChange2"
					:page-sizes="[5, 10, 15, 20]" :page-size="size1" :current-page="page1"
					layout="total,sizes, prev, pager, next,jumper" :total="userIds.totalCount">
				</el-pagination>
			</div>
		</el-dialog>
	</div>
</template>

<script>
	import {
		jsonp
	} from 'vue-jsonp'
	import {
		provinceAndCityData,
		regionData,
		provinceAndCityDataPlus,
		regionDataPlus,
		CodeToText,
		TextToCode
	} from 'element-china-area-data'
	var geocoder, map, markersArray = [];
	export default {
		data() {
			return {
				tearoomAddress: '',
				tearoomLatitude: '',
				tearoomLongitude: '',
				tearoomProvince: '',
				options: regionData,
				tearoomCity: '',
				tearoomDistrict: '',
				storeAddress: [],
				storeAddre: '请选择城市',
				storephone: '',
				tearoomTitleImage: '',
				tearoomCoverImage: [],
				storeNameT: '',
				shipAddress: '',
				margin_charge: '',
				banstatus: '',
				tearoomLabel: [],
				bq: '',
				img: '',
				store_time: '',
				startTime: '',
				endTime: '',
				size: 10,
				page: 1,
				tearoomName: '',
				banStatus: '',
				userNameT: '',
				tearoomPhoneT: '',
				shopPoiId: '',

				form: {
					storeId: '',
					merchantId: '',
					tearoomName: '',
					tearoomTitleImage: '',
					shipAddress: '',
					refundAddress: '',
					refundContact: '',
					refundMobile: '',
					createTime: ''
				},
				isshop: true,
				formLabelWidth: '200px',
				tableDataLoading: true,
				dialogFormVisible: false,
				dialogFormVisible1: false,
				tableData: [],
				openValue: 1,
				closeValue: 2,

				userId: '',
				phone1: '',
				nickName: '',
				nickName1: '', //球馆用户
				nickName2: '',
				nickName3: '', //团长用户
				userIds: {}, //用户列表
				size1: 10,
				page1: 1,
				dialogFormVisible3: false,
				tableDataLoading4: false,

			}
		},
		methods: {
			//上传成功
			handleAvatarSuccess3(file, fileList) {
				console.log(file)
				this.tearoomTitleImage = file.data
			},
			// 图标上传
			handleAvatarSuccess1(file) {
				this.img = file.data;
			},
			// 图标上传
			handleAvatarSuccess2(file) {
				this.form.img = file.data;
			},
			//上传成功
			handleUploadSuccess(file, fileList) {
				this.tearoomCoverImage.push(file.data)
			},
			handleChange(e) {
				console.log(e)
				// this.hideUpload = fileList.length >= this.limit;
			},
			handleRemove(file, fileList) {
				this.hideUpload = fileList.length >= this.limit;
			},
			// 删除
			clear(index) {
				this.tearoomCoverImage.splice(index, 1);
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
			handleSizeChange(val) {
				this.size = val
				this.dataSelect()
			},
			handleCurrentChange(val) {
				this.page = val
				this.dataSelect()
			},
			handleSizeChange2(val) {
				this.size1 = val
				this.userClass()
			},
			handleCurrentChange2(val) {
				this.page1 = val
				this.userClass()
			},
			selectTrigger() {
				this.dataSelect()
			},
			// 查询
			selectList() {
				this.dataSelect()
			},
			// 重置
			cleans() {
				this.page = 1
				this.storeNameT = ''
				this.tearoomPhoneT = ''
				this.userNameT = ''
				this.dataSelect()
			},
			// 图标上传
			handleAvatarSuccess(file) {
				this.form.tearoomTitleImage = file.data;
			},
			// 商户详情跳转
			merchDetails(rows) {
				this.$router.push({
					path: '/merchIncome',
					query: {
						merchantId: rows.merchant_id,
						storeId: rows.tearoomId,
						storeName: rows.tearoomName
					}
				});
			},
			// 封禁/解封
			deblocking(row, index) {
				if (index == 1) {
					this.banStatus = 2
				} else if (index == 2) {
					this.banStatus = 3
				} else {
					this.banStatus = 1
				}
				this.$confirm(`确定执行此操作?`, '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					this.$http({
						url: this.$http.adornUrl('tearoom/updateTearoom'),
						method: 'post',
						data: this.$http.adornParams({
							'tearoomId': row.tearoomId,
							'status': this.banStatus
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
						}
					})
				}).catch(() => {})
			},
			// 查看
			merchLook(row) {
				console.log(row)
				this.dialogFormVisible = true
				this.form.storeId = row.store_id
				this.form.merchantId = row.merchant_id
				this.form.tearoomName = row.tearoomName
				this.form.tearoomTitleImage = row.tearoomTitleImage
				this.form.shipAddress = row.ship_address
				this.form.refundAddress = row.refund_address
				this.form.refundContact = row.refund_contact
				this.form.refundMobile = row.refund_mobile
				this.form.createTime = row.create_time
			},
			// 获取数据列表
			dataSelect() {
				this.tableDataLoading = true
				this.$http({
					url: this.$http.adornUrl('tearoom/selectTearoomList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page,
						'limit': this.size,
						'tearoomName': this.storeNameT,
						'tearoomPhone': this.tearoomPhoneT,
						'userName': this.userNameT,
						'city': '',
						'status': '',

					})
				}).then(({
					data
				}) => {
					this.tableDataLoading = false
					let returnData = data.data
					this.tableData = returnData
				})
			},
			// 修改状态
			change(val, row) {
				this.$http({
					url: this.$http.adornUrl('admin/storecomplain/status_store'),
					method: 'post',
					params: this.$http.adornParams({
						'store_id': row.store_id,
						'status': row.status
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
							type: 'warning',
							duration: 1500,
							onClose: () => {
								this.dataSelect()
							}
						})
					}
				})
			},
			// 添加标签
			addBq() {
				if (this.bq == '' || this.bq == ' ') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请输入标签名',
						type: 'warning'
					});
					return
				} else {
					console.log('this.bq', this.bq)
					this.tearoomLabel.push(this.bq)
					this.bq = ''
				}
			},
			// 删除标签
			bqClose(index) {
				this.tearoomLabel.splice(index, 1);
			},
			// 获取省市区
			handleChange55(value) {
				console.log(this.$refs['cascaderAddr'].currentLabels)
				value = this.$refs['cascaderAddr'].currentLabels
				if (value) {

					this.tearoomProvince = value[0]
					this.tearoomCity = value[1]
					this.tearoomDistrict = value[2]
					// this.form.city = value[1]
					if (this.tearoomCity == '市辖区') {
						this.tearoomCity = this.tearoomProvince
					}
				}
				// return

				// var value1 = this.$refs['cascaderAddr'].getCheckedNodes()
				// if (value1) {
				// 	var val2 = value1[0].pathLabels
				// 	console.log('val2', val2)
				// 	this.tearoomProvince = val2[0]
				// 	this.tearoomCity = val2[1]
				// 	this.tearoomDistrict = val2[2]
				// 	// this.form.city = value[1]
				// 	if (this.tearoomCity == '市辖区') {
				// 		this.tearoomCity = this.tearoomProvince
				// 	}
				// }
			},
			addtea() {
				this.storeAddress = []
				this.storeAddre = '请选择城市'
				this.margin_charge = ''
				this.banstatus = ''
				this.tearoomTitleImage = ''
				this.storephone = ''
				this.tearoomCoverImage = []
				this.tearoomName = ''
				this.tearoomAddress = ''
				this.tearoomLongitude = ''
				this.tearoomLatitude = ''
				this.startTime = ''
				this.endTime = ''
				this.tearoomLabel = []
				this.tearoomProvince = ''
				this.tearoomCity = ''
				this.tearoomDistrict = ''
				this.userId = ''
				this.nickName1 = ''
				this.shopPoiId = ''
				this.getMyLocation();
				this.dialogFormVisible1 = true
			},
			addteaclassroom() {
				console.log(this.tearoomAddress)
				console.log(this.tearoomDistrict)
				console.log(this.tearoomCity)
				console.log(this.tearoomProvince)
				var time = this.store_time.toString()
				var newtime = time.replace(",", "-")
				console.log(newtime)
				// if (this.margin_charge == '') {
				// 	this.$notify({
				// 		message: '请填写平台抽取手续费',
				// 		type: 'error',
				// 		duration: 1500
				// 	})
				// 	return
				// }
				if (this.tearoomTitleImage == '') {
					this.$notify({
						message: '请添加球馆logo',
						type: 'error',
						duration: 1500
					})
					return
				}
				if (this.tearoomCoverImage == '') {
					this.$notify({
						message: '请添加球馆轮播图',
						type: 'error',
						duration: 1500
					})
					return
				}
				if (this.storephone == '') {
					this.$notify({
						message: '请填写球馆电话',
						type: 'error',
						duration: 1500
					})
					return
				}
				if (this.tearoomName == '') {
					this.$notify({
						message: '请填写球馆名称',
						type: 'error',
						duration: 1500
					})
					return
				}
				if (this.tearoomAddress == '') {
					this.$notify({
						message: '请完善球馆位置,经纬度进行选择',
						type: 'error',
						duration: 1500
					})
					return
				}
				if (this.startTime == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请选择开店时间',
						type: 'warning'
					})
					return
				}
				if (this.endTime == '') {
					this.$notify({
						title: '提示',
						duration: 1800,
						message: '请选择闭店时间',
						type: 'warning'
					})
					return
				}
				if (this.tearoomLabel == '') {
					this.$notify({
						message: '请填写球馆标签',
						type: 'warning',
						duration: 1500
					})
					return
				}
				if (this.banstatus === '') {
					this.$notify({
						message: '请选择店铺状态',
						type: 'warning',
						duration: 1500
					})
					return
				}
				// var titmes = this.openTime + '-' + this.closeTime
				let userid = this.$cookie.get('userId')
				this.$http({
					url: this.$http.adornUrl('tearoom/insertTearoom'),
					method: 'post',
					data: this.$http.adornParams({
						'userid': userid,
						'rate': this.margin_charge,
						'status': this.banstatus,
						'tearoomTitleImage': this.tearoomTitleImage,
						'tearoomPhone': this.storephone,
						'tearoomCoverImage': this.tearoomCoverImage.toString(),
						'tearoomName': this.tearoomName,
						'tearoomAddress': this.tearoomAddress,
						'tearoomLongitude': this.tearoomLongitude,
						'tearoomLatitude': this.tearoomLatitude,
						'startTime': this.startTime,
						'endTime': this.endTime,
						'tearoomLabel': this.tearoomLabel.toString(),
						'tearoomProvince': this.tearoomProvince,
						'tearoomCity': this.tearoomCity,
						'tearoomDistrict': this.tearoomDistrict,
						'userId': this.userId,
						'shopPoiId': this.shopPoiId,
					})
				}).then(({
					data
				}) => {
					if (data.code == 0) {
						this.$message({
							message: '添加成功',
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
							type: 'warning',
							duration: 1500,
							onClose: () => {}
						})
					}

				})
			},
			//定位获得当前位置信息
			getMyLocation() {
				var geolocation = new qq.maps.Geolocation("ZBABZ-ZWECU-UQTVV-4LYDR-COK3F-5SF75", "来点小收入");
				geolocation.getIpLocation(this.showPosition, this.showErr);
				// geolocation.getLocation(this.showPosition, this.showErr);//或者用getLocation精确度比较高
			},
			showPosition(position) {
				console.log(position);
				this.setMap();
			},
			showErr(e) {
				console.log("定位失败", e);
				this.getMyLocation(); //定位失败再请求定位，测试使用
			},
			//位置信息在地图上展示
			setMap() {
				//步骤：定义map变量 调用 qq.maps.Map() 构造函数   获取地图显示容器
				//设置地图中心点
				var myLatlng = new qq.maps.LatLng(this.tearoomLatitude, this.tearoomLongitude);
				//定义工厂模式函数
				var myOptions = {
					zoom: 13, //设置地图缩放级别
					center: myLatlng, //设置中心点样式
					mapTypeId: qq.maps.MapTypeId.ROADMAP //设置地图样式详情参见MapType
				}
				// //获取dom元素添加地图信息
				var map = new qq.maps.Map(document.getElementById("container1"), myOptions);
				//给地图添加点击事件

				//给定位的位置添加图片标注
				var marker = new qq.maps.Marker({
					position: myLatlng,
					map: map
				});
				// `````````````
				var that = this;
				if (that.tearoomLongitude == '') {
					var center = new qq.maps.LatLng(34.34281541842994, 108.93970884382725);
				} else {
					var center = new qq.maps.LatLng(that.tearoomLatitude, that.tearoomLongitude);
				}
				var map = new qq.maps.Map(document.getElementById("container1"), {
					center: center,
					zoom: 13
				});
				var marker = new qq.maps.Marker({
					position: center,
					map: map
				});
				var latlngBounds = new qq.maps.LatLngBounds();
				qq.maps.event.addListener(map, "click", function(event) {
					console.log(event, qq.maps);
					that.tearoomLongitude = event.latLng.getLng(); // 经度
					that.tearoomLatitude = event.latLng.getLat(); // 纬度
					jsonp('https://apis.map.qq.com/ws/geocoder/v1/?location=' + event.latLng.getLat() + ',' + event
						.latLng
						.getLng() + '&key=ZBABZ-ZWECU-UQTVV-4LYDR-COK3F-5SF75&get_poi=1&output=jsonp', {
							myCustomUrlParam: 'veryNice'
						}).then(response => {
						console.log('response', response)
						that.tearoomAddress = response.result.formatted_addresses.recommend
						that.tearoomProvince = response.result.ad_info.province
						that.tearoomCity = response.result.ad_info.city
						that.tearoomDistrict = response.result.ad_info.district

					}).catch(error => {
						// handle error
					}).then(() => {
						// always executed
					});
					if (markersArray) {
						for (let i in markersArray) {
							markersArray[i].setMap(null);
						}
					}
					var marker = new qq.maps.Marker({
						map: map,
						position: event.latLng
					});
					markersArray.push(marker);
				});
				geocoder = new qq.maps.Geocoder({
					complete: function(result) {
						console.log(result);
						that.tearoomLongitude = result.detail.location.lng;
						that.tearoomLatitude = result.detail.location.lat;
						map.setCenter(result.detail.location);
						var marker = new qq.maps.Marker({
							map: map,
							position: result.detail.location
						});
						markersArray.push(marker);
					}
				});
			},
			// 地图定位
			selectDz() {
				console.log('搜索地址：', this.tearoomProvince + this.tearoomCity + this.tearoomDistrict + this.tearoomAddress)
				var addr = this.tearoomProvince + this.tearoomCity + this.tearoomDistrict + this.tearoomAddress //
				let that = this
				jsonp('https://apis.map.qq.com/ws/geocoder/v1/?address==' + addr +
					'&key=ZBABZ-ZWECU-UQTVV-4LYDR-COK3F-5SF75&get_poi=1&output=jsonp', {
						myCustomUrlParam: 'veryNice'
					}).then(response => {
					// handle success
					console.log('response', response)
					that.tearoomLongitude = response.result.location.lng; // 经度
					that.tearoomLatitude = response.result.location.lat; // 纬度
					// that.address = response.result.title
					that.setMap()
				}).catch(error => {
					// handle error
				}).then(() => {
					// always executed
				});
			},
			// 获取用户列表弹框
			userselect() {
				this.dialogFormVisible3 = true
				this.tableDataLoading4 = true
				this.page1 = 1
				this.phone1 = ''
				this.nickName2 = ''
				this.userClass()
			},
			// 获取用户列表
			userClass() {
				this.tableDataLoading4 = true
				this.$http({
					url: this.$http.adornUrl('user/selectUserList'),
					method: 'get',
					params: this.$http.adornParams({
						'page': this.page1,
						'limit': this.size1,
						'userName': this.nickName2,
						'inviterCode': '',
						'startTime': '',
						'endTime': '',
						'isAuthentication': '',
						'phone': this.phone1
					})

				}).then(({
					data
				}) => {
					this.tableDataLoading4 = false
					let returnData = data.data
					this.userIds = returnData
				})
			},
			// 查询用户列表
			userclick() {
				this.page1 = 1
				this.userClass()
			},
			// 重置用户列表数据
			userclose() {
				this.phone1 = ''
				this.nickName2 = ''
				this.userClass()
			},
			// 确定用户
			confirm(row) {
				this.userId = row.userId
				this.nickName1 = row.userName
				this.dialogFormVisible3 = false
			},
		},
		mounted() {
			this.dataSelect()
		}
	}
</script>

<style scoped="scoped">
	.el-button+.el-button {
		margin-left: 0 !important;
		margin-top: 5px !important;
	}
</style>