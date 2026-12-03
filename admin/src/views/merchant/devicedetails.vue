<template>
  <div>
    <el-page-header @back="goBack" content="设备列表">
    </el-page-header>
    <el-tabs>
      <div style="margin:2% 0;display: inline-block;">
        <span>场地标题：</span>
        <el-input style="width: 150px;" @keydown.enter.native="select" clearable placeholder="请输入场地标题" v-model="title">
        </el-input>&nbsp;&nbsp;&nbsp;&nbsp;
        <span>场地状态：</span>
        <el-select v-model="statusT" placeholder="请选择场地状态" style="width:150px;" @change="select(statusT)">
          <el-option v-for="item in statusmain" :key="item.value" :label="item.label" :value="item.value">
          </el-option>
        </el-select>&nbsp;&nbsp;&nbsp;&nbsp;
      </div>
      <div style="display: inline-block;">
        <el-button style='margin-left:15px;' size="mini" type="primary" icon="document" @click="select">查询
        </el-button>
        <el-button style='margin-left:15px;' size="mini" type="primary" icon="document" @click="cleans">重置
        </el-button>
        <el-button style='margin-left:15px;' size="mini" type="primary" icon="document" @click="refresh">刷新
        </el-button>
      </div>
      <el-table v-loading="tableDataLoading" :data="shopData.list">
        <el-table-column fixed prop="goodsId" label="编号" width="80">
        </el-table-column>
        <el-table-column fixed prop="goodsCoverImage" label="场地图片">
          <template slot-scope="scope">
            <img :src="scope.row.goodsCoverImage" alt="" width="60" height="60">
          </template>
        </el-table-column>
        <el-table-column prop="goodsName" label="场地名称" width="200">
        </el-table-column>
        <el-table-column prop="counts" label="绑定设备数量" width="80">
          <!-- <template slot-scope="scope">

            <span style="color: #F56C6C;" v-if="scope.row.counts == 0">未绑定</span>
            <span style="color: #3E8EF7;" v-else>已绑定</span>
          </template> -->
        </el-table-column>
        <!-- <el-table-column prop="is_door_equipment" label="场地大门设备" width="80">
          <template slot-scope="scope">
            <span style="color: #3E8EF7;" v-if="scope.row.is_door_equipment  == 1">已绑定</span>
            <span style="color: #F56C6C;" v-if="scope.row.is_door_equipment  == 0">未绑定</span>
          </template>
        </el-table-column> -->
        <!-- <el-table-column prop="roomPwd" label="开门密码">
        </el-table-column> -->
        <el-table-column prop="roomNo" label="房间号码">
        </el-table-column>
        <el-table-column prop="roomWifi" label="wiFi密码">
        </el-table-column>
        <el-table-column prop="createTime" label="创建时间" width="160">
        </el-table-column>
        <el-table-column fixed='right' label="上下架">
          <template slot-scope="scope">
            <el-switch v-model="scope.row.status" @change="change(scope.row.id,scope.row.status)"
              :active-value="openValue" :inactive-value="closeValue" active-color="#13ce66" inactive-color="#ff4949"
              v-if="scope.row.status == 1|| scope.row.status == 2">
            </el-switch>
            <span style="color: #4f9dec;cursor: pointer;" v-else-if="scope.row.status == 3 ">清洁中</span>
            <span style="color: orange;cursor: pointer;" v-else-if="scope.row.status == 4 ">维护中</span>
            <span style="color: #999;cursor: pointer;" v-else-if="scope.row.status == 5 ">已打烊</span>
          </template>
        </el-table-column>
        <el-table-column fixed="right" label="操作" width="200" style="line-height: 33px;">
          <template slot-scope="scope">
            <el-button size="mini" type="primary" @click="updatesshebei(scope.row)">修改设备
            </el-button>
            <el-button size="mini" type="primary" @click="switchkg(scope.row)"
              :disabled="!isAuth('merchantList:update')">设备详情</el-button>
          </template>
        </el-table-column>
      </el-table>
      <div style="text-align: center;margin-top: 10px;">
        <el-pagination @size-change="handleSizeChange1" @current-change="handleCurrentChange1"
          :page-sizes="[10, 20, 30, 50, 100]" :page-size="size" :current-page="page"
          layout="total,sizes, prev, pager, next" :total="shopData.totalCount">
        </el-pagination>
      </div>
      <el-dialog title="设备清单" :visible.sync="dialogFormVisible10" center width="80%">
        <!-- 开关列表 -->
        <div>
          <div style="margin-bottom: 10px;">
            <el-button type="primary" size="small" @click="addshebei()"
              :disabled="!isAuth('devices:add')">添加</el-button>
          </div>
          <el-table :data="tableData">
            <el-table-column prop="roomId" label="编号" width="150">
            </el-table-column>
            <el-table-column prop="roomName" label="设备名称">
            </el-table-column>
            <el-table-column prop="roomNo" label="设备编号">
            </el-table-column>
            <el-table-column prop="roomType" label="设备类型">
              <template slot-scope="scope">
                <span v-if="scope.row.roomType==2">球馆大门</span>
                <span v-if="scope.row.roomType==1">场地门</span>
                <span v-if="scope.row.roomType==3">其他</span>
                <span v-if="scope.row.roomType==4">迎宾灯</span>
                <span v-if="scope.row.roomType==5">电源</span>
              </template>
            </el-table-column>
            <el-table-column label="操作" width="160">
              <template slot-scope="scope">
                <el-button type="primary" size="small" @click="handcilckxiugai(scope.row)"
                  :disabled="!isAuth('devices:update')">修改</el-button>
                <el-button type="warning" size="small" @click="handcilckDel(scope.row)"
                  :disabled="!isAuth('devices:update')">删除</el-button>
              </template>
            </el-table-column>
          </el-table>
        </div>
        <div slot="footer" class="dialog-footer">
          <el-button @click="dialogFormVisible10 = false">取 消</el-button>
          <el-button type="primary" @click="switchamendNoticeTo()">确 定</el-button>
        </div>
      </el-dialog>
      <el-dialog title="添加设备" :visible.sync="dialogFormVisible12" center>
        <el-form>
          <el-form-item label="设备：" :label-width="formLabelWidth">
            <el-select v-model="bianhao" placeholder="请选择设备" style="width:250px;" @change="shebeiBtn()">
              <el-option v-for="item in bianhaoList" :key="item.vmsDeviceNo" :label="item.vmsDeviceNote"
                :value="item.vmsDeviceNo">
              </el-option>
            </el-select>
          </el-form-item>
          <el-form-item label="设备类型：" :label-width="formLabelWidth">
            <el-radio-group v-model="status">
              <el-radio :label="1">场地门</el-radio>
              <!-- <el-radio :label="2">球馆大门</el-radio> -->
              <el-radio :label="4">迎宾灯</el-radio>
              <el-radio :label="5">电源</el-radio>
              <el-radio :label="3">其他</el-radio>
            </el-radio-group>
          </el-form-item>
        </el-form>
        <div slot="footer" class="dialog-footer">
          <el-button @click="dialogFormVisible12= false">取 消</el-button>
          <el-button type="primary" @click="handcilckaddshebei()">确 定</el-button>
        </div>
      </el-dialog>
      <el-dialog title="修改设备" :visible.sync="dialogFormVisible11" center>
        <el-form :model="couponform">
          <el-form-item label="设备：" :label-width="formLabelWidth">
            <el-select v-model="couponform.bianhao" placeholder="请选择设备" style="width:250px;" @change="shebeiBtn()">
              <el-option v-for="item in bianhaoList" :key="item.vmsDeviceNo" :label="item.vmsDeviceNote"
                :value="item.vmsDeviceNo">
              </el-option>
            </el-select>
          </el-form-item>
          <el-form-item label="设备类型：" :label-width="formLabelWidth">
            <el-radio-group v-model="couponform.status">
              <el-radio :label="1">场地门</el-radio>
              <!-- <el-radio :label="2">球馆大门</el-radio> -->
              <el-radio :label="4">迎宾灯</el-radio>
              <el-radio :label="5">电源</el-radio>
              <el-radio :label="3">其他</el-radio>
            </el-radio-group>
          </el-form-item>
        </el-form>
        <div slot="footer" class="dialog-footer">
          <el-button @click="dialogFormVisible11= false">取 消</el-button>
          <el-button type="primary" @click="handcilckxiugaishebei()">确 定</el-button>
        </div>
      </el-dialog>
      <!-- 设备 -->
      <el-dialog title="修改设备" :visible.sync="dialogFormVisibleshebie" center>
        <div style="margin-bottom: 10px;">
          <span style="width: 200px;display: inline-block;text-align: right;">设备：</span>
          <el-select v-model="innerCode" placeholder="请选择设备" style="width:250px;">
            <el-option v-for="item in bianhaoList1" :key="item.innerCode" :label="item.vmsGroupName"
              :value="item.innerCode">
            </el-option>
          </el-select>
        </div>
        <div slot="footer" class="dialog-footer">
          <el-button @click="dialogFormVisibleshebie = false">取 消</el-button>
          <el-button type="primary" @click="disposeNoticeToshiebei()">确 定</el-button>
        </div>
      </el-dialog>
    </el-tabs>
  </div>
</template>
<script>
  export default {
    data() {
      return {
        type: 0,

        tableData: [],
        bianhao: '',
        status: '',
        roomName: '',
        couponform: {
          bianhao: '',
          status: '',
          equipment_id: '',
          roomName: '',
        },
        formLabelWidth: '200px',
        activeName: 'shop',
        size: 10,
        page: 1,
        id: '',
        shopData: {},

        classDatas: [],
        title: '',
        statusT: 0,
        statusmain: [{
            value: 0,
            label: '全部'
          },
          {
            value: 1,
            label: '上架'
          },
          {
            value: 2,
            label: '下架'
          }
        ],
        formLabelWidth: '200px',
        tableDataLoading: false,
        dialogFormVisible10: false,
        dialogFormVisible11: false,
        dialogFormVisible12: false,
        openValue: 1,
        closeValue: 2,
        equipment_id: '',
        bianhaoList: [],

        equipment_sn: '',
        merchant_id: '',
        goods_id: '',
        store_id: '',
        dialogFormVisibleshebie: false,

        innerCode:'',
        bianhaoList1:[],

      }
    },
    filters: {
      numFilter(value) {
        let realVal = ''
        if (!isNaN(value) && value !== '') {
          // 截取当前数据到小数点后两位
          realVal = parseFloat(value).toFixed(2)
        } else {
          realVal = '--'
        }
        return realVal
      },
      //时间戳转换为YYYY-MM-DD HH:mm:ss
      formateDate(time) {
        var date = new Date(time * 1000); //时间戳为10位需*1000，时间戳为13位的话不需乘1000
        var Y = date.getFullYear() + '-';
        var M = (date.getMonth() + 1 < 10 ? '0' + (date.getMonth() + 1) : date.getMonth() + 1) + '-';
        var D = date.getDate() + ' ';
        var h = date.getHours() + ':';
        var m = date.getMinutes() + ':';
        var s = date.getSeconds();
        return Y + M + D + h + m + s;
      }
    },
    methods: {
      goBack() {
        this.$router.back()
      },
      // 刷新（场地管理）
      refresh() {
        this.shopSelect()
      },
      handleSizeChange1(val) {
        this.size = val
        this.shopSelect()
      },
      handleCurrentChange1(val) {
        this.page = val
        this.shopSelect()
      },
      select() {
        this.shopSelect()
      },
      cleans() {
        this.title = ''
        this.statusT = 0
        this.typeId = ''
        this.value = []
        this.shopSelect()
      },
      classSelect() {
        this.tableDataLoading = true
        this.$http({
          url: this.$http.adornUrl2('/admin/storegoods/goods_cate'),
          method: 'get',
          params: this.$http.adornParams({})
        }).then(({
          data
        }) => {
          this.tableDataLoading = false
          let returnData = data.data;
          // returnData = JSON.parse(JSON.stringify(returnData).replace(/"id"/g, '"value"'))
          // returnData = JSON.parse(JSON.stringify(returnData).replace(/"name"/g, '"label"'))
          this.classDatas = returnData
          // console.log(this.classDatas)
        })
      },
      shopSelect() {
        let storeId = this.$route.query.storeId
        this.tableDataLoading = true
        this.$http({
          url: this.$http.adornUrl('goods/selectGoodsList'),
          method: 'get',
          params: this.$http.adornParams({
            'page': this.page,
            'limit': this.size,
            'goodsName': this.title,
            'status': this.statusT,
            'tearoomId': storeId
          })

        }).then(({
          data
        }) => {
          this.tableDataLoading = false
          let returnData = data.data;
          this.shopData = returnData
          this.shebeidata = returnData.data
        })
      },
      change(id, type) {
        let types = type
        this.$http({
          url: this.$http.adornUrl2('/admin/goods/edit_goods_status'),
          method: 'get',
          params: this.$http.adornParams({
            'goods_id': id,
            'type': types
          })
        }).then(({
          data
        }) => {
          if (data && data.code == 0) {
            this.$message({
              message: '操作成功',
              type: 'success',
              duration: 1500,
            })
            this.shopSelect()
          }
        })
      },
      //开关管理
      switchkg(row) {
        console.log(row)
        this.goods_id = row.goodsId
        this.innerCode = row.innerCode
        this.dataSelect()
        this.dialogFormVisible10 = true
      },
      // 获取已绑定设备列表
      dataSelect() {
        let storeId = this.$route.query.storeId
        this.$http({
          url: this.$http.adornUrl('room/selectRoomList'),
          method: 'get',
          params: this.$http.adornParams({
            'page': 1,
            'limit': 20,
            'roomName': '',
            'goodsId': this.goods_id,
          })
        }).then(({
          data
        }) => {
          let returnData = data.data;
          this.tableData = returnData.list
        })
      },
      switchamendNoticeTo() {
        this.dialogFormVisible10 = false
      },
      // 获取设备列表
      shebeiSelect() {
        let storeId = this.$route.query.storeId
        this.$http({
          url: this.$http.adornUrl('room/selectGroup'),
          method: 'get',
          params: this.$http.adornParams({
            'innerCode': this.innerCode,
          })
        }).then(({
          data
        }) => {
          let returnData = data.data.result;
          var arrList = []
          if(returnData[0].devices){
            for(var i in returnData[0].devices){
              if(returnData[0].devices[i].vmsDeviceTypeCh=='DTU'||returnData[0].devices[i].vmsDeviceTypeCh=='核心控制器'){
                
              }else{
                arrList.push(returnData[0].devices[i])
              }
            }
            this.bianhaoList = arrList
          }

        })
      },
      // 添加设备
      addshebei() {
        this.bianhao = ''
        this.status = ''
        this.shebeiSelect()
        this.dialogFormVisible12 = true
      },
      shebeiBtn() {
        for (var i in this.bianhaoList) {
          if (this.bianhao == this.bianhaoList[i].vmsDeviceNo) {
            this.roomName = this.bianhaoList[i].vmsDeviceTypeCh
          }
          if (this.couponform.bianhao == this.bianhaoList[i].vmsDeviceNo) {
            this.roomName = this.bianhaoList[i].vmsDeviceTypeCh
          }
        }

      },
      handcilckaddshebei() {
        if (this.bianhao == '') {
          this.$notify({
            title: '提示',
            duration: 1800,
            message: '请选择设备',
            type: 'warning'
          });
          return
        }
        if (this.status === '') {
          this.$notify({
            title: '提示',
            duration: 1800,
            message: '请选择设备类型',
            type: 'warning'
          });
          return
        }
        this.$http({
          url: this.$http.adornUrl('room/insertRoom'),
          method: 'post',
          data: this.$http.adornData({
            // 'store_id': this.store_id,
            'goodsId': this.goods_id,
            'roomNo': this.bianhao,
            'roomType': this.status,
            'roomName': this.roomName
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
            this.dialogFormVisible12 = false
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
      //修改设备
      handcilckxiugai(rows) {
        console.log(rows)
        this.couponform.bianhao = rows.roomNo
        this.couponform.equipment_id = rows.roomId
        this.couponform.status = Number(rows.roomType)
        this.roomName = rows.roomName
        this.goods_id = rows.goodsId
        this.shebeiSelect()
        this.dialogFormVisible11 = true
      },
      handcilckxiugaishebei() {
        this.$http({
          url: this.$http.adornUrl('room/updateRoom'),
          method: 'post',
          data: this.$http.adornData({
            'roomId': this.couponform.equipment_id,
            'roomNo': this.couponform.bianhao,
            'roomType': this.couponform.status,
            'roomName': this.roomName,
            'goodsId': this.goods_id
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
            this.dialogFormVisible11 = false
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
      // 删除设备
      handcilckDel(row) {
        this.$confirm(`确定要删除该设备?`, '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(() => {
          this.$http({
            url: this.$http.adornUrl('room/deleteRoomById'),
            method: 'post',
            params: this.$http.adornParams({
              'roomId': row.roomId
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
                onClose: () => {}
              })
            }
          })
        })
      },

      // 修改设备
      updatesshebei(rows) {
        console.log(rows)
        this.shebeiSelect1()
        this.dialogFormVisibleshebie = true
        this.goods_id = rows.goodsId
        // this.tearoomId = rows.tearoomId
        this.innerCode = rows.innerCode
      },
      // 获取设备列表
      shebeiSelect1() {
        let storeId = this.$route.query.storeId
        this.$http({
          url: this.$http.adornUrl('room/selectGroup'),
          method: 'get',
          params: this.$http.adornParams({
            'innerCode': this.equipment_sn,
          })
        }).then(({
          data
        }) => {
          let returnData = data.data.result;
          this.bianhaoList1 = returnData
        })
      },
      disposeNoticeToshiebei() {
        this.$http({
          url: this.$http.adornUrl('goods/bindInnerCode'),
          method: 'post',
          data: this.$http.adornData({
            // 'type': this.type,
            'goodsId': this.goods_id,
            'innerCode': this.innerCode,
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
                this.shopSelect()
                this.dialogFormVisibleshebie = false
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
    },

    activated() {
      let activeName = this.$route.query.activeName
      this.equipment_sn = this.$route.query.equipment_sn
      this.merchant_id = this.$route.query.merchantId
      this.store_id = this.$route.query.storeId
      if (activeName) {
        this.activeName = activeName
        this.shopSelect()
        this.classSelect()
      }
      this.shopSelect()
    }
  }
</script>
<style scoped="scoped">
  /deep/.el-dialog el-dialog--center {
    width: 70%;
  }

  .menusStateTrue {
    background: #5B7BFA;
    color: white;
  }

  .menusStateTrue:hover {
    background: #5B7BFA;
    color: white;
  }

  .content_item {
    margin-bottom: 20px;
  }

  /* .content_item span {
		display: inline-block;
		width: 120px;
		text-align: left;
	} */

  .box {
    height: 110px;
    padding: 24px;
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

  .divhove {
    position: absolute;
    width: 100%;
    height: 100%;
    left: 0;
    top: 0;
    opacity: 0;
    cursor: default;
    text-align: center;
    padding-top: 50%;
    border-radius: 6px;
    background-color: rgba(0, 0, 0, .5);
    -webkit-transition: opacity .3s;
    transition: opacity .3s;
  }

  .el-tag--medium {
    margin-right: 10px;
  }

  .divhove:hover {
    opacity: 0.8;
  }

  .text_color span {
    margin-right: 5px;
  }

  .shop_item {
    margin-top: 60px;
    padding-left: 20px;
  }

  /* 规格 */
  .customWidth {
    width: 60% !important;
  }

  .ruleitem {
    padding-left: 10px;
    margin-top: 15px;
  }

  .ruleitem .ruleicon {
    position: relative;
    top: 3px;
    left: 2px;
    width: 1.2em;
    height: 1.2em;
  }

  .el-tag+.el-tag {
    margin-left: 10px;
  }

  .button-new-tag {
    height: 32px;
    line-height: 31px;
    padding-top: 0;
    padding-bottom: 0;
    border-radius: 4px;
    border-top-left-radius: 0;
    border-bottom-left-radius: 0;
    background-color: #f5f7fa;
    position: relative;
    left: -5px;
    border-color: #dcdfe6;
    border: 1px solid #dcdfe6;
  }

  .input-new-tag {
    width: 90px;
    margin-left: 10px;
    vertical-align: bottom;
  }

  .el-input--small .el-input__inner {
    border-top-right-radius: 0;
    border-bottom-right-radius: 0;
  }

  /* switch按钮样式 */
  /deep/.switchClass .el-switch__label {
    position: absolute;
    display: none;
    color: #fff !important;
  }

  /*打开时文字位置设置*/
  /deep/.switchClass .el-switch__label--right {
    z-index: 1;
  }

  /* 调整打开时文字的显示位子 */
  /deep/.switchClass .el-switch__label--right span {
    margin-right: 13px;
    font-size: 12px;

  }

  /*关闭时文字位置设置*/
  /deep/.switchClass .el-switch__label--left {
    z-index: 1;
  }

  /* 调整关闭时文字的显示位子 */
  /deep/.switchClass .el-switch__label--left span {
    margin-left: 17px;
    font-size: 12px;
  }

  /*显示文字*/
  /deep/.switchClass .el-switch__label.is-active {
    display: block;
  }

  /* 调整按钮的宽度 */
  /deep/.switchClass.el-switch .el-switch__core,
  .el-switch .el-switch__label {
    width: 42px !important;
    margin: 0;
  }
</style>
