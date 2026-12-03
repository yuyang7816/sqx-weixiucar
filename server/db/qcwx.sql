/*
 Navicat Premium Data Transfer

 Source Server         : 服务器
 Source Server Type    : MySQL
 Source Server Version : 50744
 Source Host           : 127.0.0.1:3306
 Source Schema         : qcwx

 Target Server Type    : MySQL
 Target Server Version : 50744
 File Encoding         : 65001

 Date: 27/11/2026 16:47:27
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for app
-- ----------------------------
DROP TABLE IF EXISTS `app`;
CREATE TABLE `app`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'app升级配置',
  `android_wgt_url` varchar(600) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '安卓升级地址',
  `create_at` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '创建时间',
  `des` varchar(600) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '描述',
  `ios_version` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '苹果升级版本号',
  `ios_wgt_url` varchar(600) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '苹果升级地址',
  `method` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '是否强制升级',
  `version` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '安卓升级版本号',
  `wgt_url` varchar(600) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '通用下载地址',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = big5 COLLATE = big5_chinese_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of app
-- ----------------------------
INSERT INTO `app` VALUES (5, 'https://www.pgyer.com/hb2v', '2020-07-20 18:35:00', '升级', NULL, '', 'false', '1.0', 'https://www.pgyer.com/hb2v');

-- ----------------------------
-- Table structure for banner
-- ----------------------------
DROP TABLE IF EXISTS `banner`;
CREATE TABLE `banner`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'bannerid',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片地址',
  `state` int(2) NULL DEFAULT NULL COMMENT '状态1正常2隐藏',
  `classify` int(2) NULL DEFAULT NULL COMMENT '分类1banner图2金刚区分类',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '跳转地址 ',
  `sort` int(4) NULL DEFAULT NULL COMMENT '顺序',
  `describes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 65 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of banner
-- ----------------------------
INSERT INTO `banner` VALUES (19, '2024-07-10 19:54:29', '邀请背景图', 'https://qipaishi.xianmaxiong.com/file/uploadPath/2023/11/13/b636b584e3349501d25328e1baf720f3.png', 1, 5, 'https://qipaishi.xianmaxiong.com', NULL, '邀请背景图');
INSERT INTO `banner` VALUES (29, '2023-03-23 10:28:10', '互动轮播', 'https://pw.xianmxkj.com/file/uploadPath/2023/03/23/8f87dfa987e71d9378b178a58e99abde.png', 1, 6, 'https://xxpw.xianmxkj.com/file/uploadPath/2022/06/22/0faf8dabd35a6970d239d5934ed7d575.png', NULL, '互动轮播');
INSERT INTO `banner` VALUES (33, '2025-08-05 16:21:49', '录入汽车信息', 'https://taiqiu.xianmxkj.com/file/uploadPath/2025/08/05/537285c393ad1d71a74d0e303be73ddc.png', 1, 7, '/pages/renzheng/index', NULL, '查看');
INSERT INTO `banner` VALUES (34, '2025-08-05 16:21:49', '我的客户', 'https://taiqiu.xianmxkj.com/file/uploadPath/2025/08/05/d61e7aabc0de69657b0a9c46676b626c.png', 1, 7, '/pages/index/myCustomer', NULL, '查看');
INSERT INTO `banner` VALUES (35, '2023-11-06 13:44:28', '团购劵', 'https://pw.xianmxkj.com/file/uploadPath/2023/11/06/f719dd0f9994ef319e68b9ff3c36767c.png', 1, 8, '/my/tuangoujuan/tgj', NULL, '团购劵');
INSERT INTO `banner` VALUES (38, '2023-03-24 13:14:40', '我的接单', 'https://pw.xianmxkj.com/file/uploadPath/2023/03/24/a7deeee61693593142756db95c60c5ac.png', 1, 9, '/my/takeOrder/index', NULL, '我的接单');
INSERT INTO `banner` VALUES (39, '2023-03-24 13:14:40', '我的技能', 'https://pw.xianmxkj.com/file/uploadPath/2023/03/24/1adf8f9d2d0e10e371ec4f5a935f734e.png', 1, 9, '/my/publish/index', NULL, '我的技能');
INSERT INTO `banner` VALUES (40, '2025-07-07 15:45:46', '-', 'https://taiqiu.xianmxkj.com/file/uploadPath/2025/07/07/1920f72f6ef3057af388cdc01a417d45.png', 1, 1, '-', NULL, '-');
INSERT INTO `banner` VALUES (41, '2024-03-12 15:14:27', '-', 'https://qipaishi.xianmaxiong.com/file/uploadPath/2024/03/11/e75cdb219342595607efdda24f3404ca.png', 2, 1, '-', NULL, '-');
INSERT INTO `banner` VALUES (50, '2024-03-12 15:23:44', '234', 'https://qipaishi.xianmaxiong.com/file/uploadPath/2024/03/12/23cec0c909983f7ca70bf1fdbb2d63e4.jpg', 2, 1, '', NULL, '');
INSERT INTO `banner` VALUES (51, '2024-03-12 15:23:45', '234', 'https://qipaishi.xianmaxiong.com/file/uploadPath/2024/03/12/23cec0c909983f7ca70bf1fdbb2d63e4.jpg', 2, 1, '', NULL, '');
INSERT INTO `banner` VALUES (52, '2025-07-07 15:45:46', '立即预约', 'https://taiqiu.xianmxkj.com/file/uploadPath/2025/07/07/cf8c7f5faad6ef6437e95f1c2dd82997.png', 1, 2, '/pages/index/order?tearoomId=13', NULL, '');
INSERT INTO `banner` VALUES (53, '2025-07-07 15:45:46', '团购', 'https://taiqiu.xianmxkj.com/file/uploadPath/2025/07/07/8cf273cfdd7129df3042ef511fd44b4b.png', 1, 2, '/my/setting/yanjuan', NULL, '');
INSERT INTO `banner` VALUES (54, '2025-07-07 15:45:46', '积分商城', 'https://taiqiu.xianmxkj.com/file/uploadPath/2025/07/07/37dea8172be65120e51fb304686bce56.png', 1, 2, '/my/jifen/shopping', NULL, '');
INSERT INTO `banner` VALUES (55, '2025-07-07 15:45:46', '一键导航', 'https://taiqiu.xianmxkj.com/file/uploadPath/2025/07/07/687743b5233877ec416bfd11d0677dc0.png', 1, 2, '一键导航', NULL, '');
INSERT INTO `banner` VALUES (56, '2025-07-07 15:45:46', '加入社群', 'https://taiqiu.xianmxkj.com/file/uploadPath/2025/07/07/bccb60c87b7a8be2cbdd95de0fabab29.png', 1, 2, '/my/setting/qunma', NULL, '');
INSERT INTO `banner` VALUES (57, '2025-07-07 15:45:46', '申请入驻', 'https://taiqiu.xianmxkj.com/file/uploadPath/2025/07/07/5d9a5ab84b38c715d223c17f32cff354.png', 1, 2, '/my/setting/ruzhu', NULL, '');
INSERT INTO `banner` VALUES (58, '2025-07-07 15:45:46', '汽车维修', NULL, 1, 10, NULL, NULL, '');
INSERT INTO `banner` VALUES (59, '2025-07-07 15:45:46', '汽车保养', NULL, 1, 10, NULL, NULL, '');
INSERT INTO `banner` VALUES (60, '2025-07-07 15:45:46', '汽车精洗', NULL, 1, 10, NULL, NULL, '');
INSERT INTO `banner` VALUES (61, '2025-07-07 15:45:46', '汽车改装', NULL, 1, 10, NULL, NULL, '');
INSERT INTO `banner` VALUES (62, '2025-08-05 16:21:49', '我的维修', 'https://taiqiu.xianmxkj.com/file/uploadPath/2025/08/05/0630f672e448910612a5470432920347.png', 1, 7, '/pages/index/wxList', NULL, '查看');
INSERT INTO `banner` VALUES (63, '2025-08-25 16:07:50', '我的积分', 'https://taiqiu.xianmxkj.com/file/uploadPath/2025/08/25/61fe67587e673656a581e05b75ab0b28.png', 1, 7, '/my/jifen/index', NULL, '我的积分');
INSERT INTO `banner` VALUES (64, '2025-08-25 16:08:20', '积分商城', 'https://taiqiu.xianmxkj.com/file/uploadPath/2025/08/25/f2b57f49d17a9978e3e01211450161d6.png', 1, 7, '/my/jifen/Mall', NULL, '积分商城');

-- ----------------------------
-- Table structure for car_orders
-- ----------------------------
DROP TABLE IF EXISTS `car_orders`;
CREATE TABLE `car_orders`  (
  `car_orders_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '车辆维修订单',
  `service_id` int(11) NULL DEFAULT NULL COMMENT '服务id',
  `service_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '服务名称',
  `car_user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '客户名称',
  `car_user_phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '客户电话',
  `car_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '车牌号',
  `car_brand` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '车辆品牌',
  `car_model` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '车辆型号',
  `service_user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '服务技师名称',
  `service_start_img` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '维修前图片',
  `service_end_img` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信后图片',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '维修价格',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `accomplish_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '完成时间',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '员工id',
  `channel_user_id` int(11) NULL DEFAULT NULL COMMENT '渠道用户id',
  `master_user_id` int(11) NULL DEFAULT NULL COMMENT '师傅用户id',
  PRIMARY KEY (`car_orders_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 36 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of car_orders
-- ----------------------------

-- ----------------------------
-- Table structure for car_orders_details
-- ----------------------------
DROP TABLE IF EXISTS `car_orders_details`;
CREATE TABLE `car_orders_details`  (
  `car_orders_details_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '订单详情id',
  `car_orders_id` int(11) NULL DEFAULT NULL COMMENT '订单id',
  `material_img` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '材料图片',
  `material_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '材料名称',
  `material_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '材料费',
  `wage_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '工时费',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `video_url` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '维修视频',
  PRIMARY KEY (`car_orders_details_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 32 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of car_orders_details
-- ----------------------------
INSERT INTO `car_orders_details` VALUES (3, 14, 'https://wap.liyuedaojia.com/file/uploadPath/2025/08/06/02df24cc88149374254d1fc1e86daf0e.png', '火花塞', 80.00, 70.00, '2025-08-06 14:34:56', NULL);

-- ----------------------------
-- Table structure for cash_out
-- ----------------------------
DROP TABLE IF EXISTS `cash_out`;
CREATE TABLE `cash_out`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '申请提现id',
  `create_at` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '申请时间',
  `is_out` int(2) NULL DEFAULT NULL COMMENT '是否转账',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '提现金额',
  `out_at` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '转账时间',
  `relation_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '会员编号',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `zhifubao` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付宝账号',
  `zhifubao_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付宝姓名',
  `order_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单编号',
  `state` int(11) NULL DEFAULT NULL COMMENT '状态 0待转账 1成功 -1退款',
  `refund` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '退款原因',
  `classify` int(11) NULL DEFAULT NULL COMMENT '提现方式 1支付宝 2微信小程序  3微信公众号',
  `wx_img` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信图片',
  `rate` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '利息',
  `user_type` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 154 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cash_out
-- ----------------------------

-- ----------------------------
-- Table structure for chat_content
-- ----------------------------
DROP TABLE IF EXISTS `chat_content`;
CREATE TABLE `chat_content`  (
  `chat_content_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '聊天内容id',
  `chat_conversation_id` int(11) NULL DEFAULT NULL COMMENT '聊天会话id',
  `content` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '内容',
  `message_type` int(11) NULL DEFAULT NULL COMMENT '类型 1文字 2图片 3语音',
  `width` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片宽度',
  `height` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片高度',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '发送用户id',
  `status` int(11) NULL DEFAULT NULL COMMENT '0未读 1已读',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发送时间',
  `voice_length` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '语音时长',
  PRIMARY KEY (`chat_content_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1171 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of chat_content
-- ----------------------------
INSERT INTO `chat_content` VALUES (1146, 401, '[微笑]', 1, NULL, NULL, 746, 0, '2023-06-28 14:57:22', NULL);

-- ----------------------------
-- Table structure for chat_conversation
-- ----------------------------
DROP TABLE IF EXISTS `chat_conversation`;
CREATE TABLE `chat_conversation`  (
  `chat_conversation_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '聊天会话id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '发送用户id',
  `focused_user_id` int(11) NULL DEFAULT NULL COMMENT '接受用户id',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `is_send_msg` int(11) NULL DEFAULT NULL COMMENT '是否推送未读短信',
  `is_wx_msg` int(11) NULL DEFAULT NULL COMMENT '是否推送未读小程序消息',
  PRIMARY KEY (`chat_conversation_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 482 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of chat_conversation
-- ----------------------------

-- ----------------------------
-- Table structure for chats
-- ----------------------------
DROP TABLE IF EXISTS `chats`;
CREATE TABLE `chats`  (
  `chat_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '会话id',
  `create_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `user_count` int(20) NULL DEFAULT 0 COMMENT '用户未读条数',
  `user_count2` int(20) NULL DEFAULT 0 COMMENT '好友未读条数',
  `user_head` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户头像',
  `user_head2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '好友头像',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `user_id2` bigint(20) NULL DEFAULT NULL COMMENT '好友id',
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户昵称',
  `user_name2` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '好友昵称',
  `store_count` int(11) NULL DEFAULT 0 COMMENT '后台未读条数',
  `store_head` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '后台头像',
  `store_id` bigint(20) NULL DEFAULT NULL COMMENT '总后台id(总后台传0',
  `store_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商户昵称',
  PRIMARY KEY (`chat_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 235 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '聊天会话' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of chats
-- ----------------------------

-- ----------------------------
-- Table structure for chats_content
-- ----------------------------
DROP TABLE IF EXISTS `chats_content`;
CREATE TABLE `chats_content`  (
  `chat_content_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '会话内容id',
  `chat_id` bigint(20) NULL DEFAULT NULL COMMENT '会话Id',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '聊天内容',
  `create_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `send_type` bigint(20) NULL DEFAULT NULL COMMENT '消息来源（1用户消息 2好友消息）',
  `status` int(11) NULL DEFAULT 1 COMMENT '是否已读(1未读 2已读)',
  `type` int(1) NULL DEFAULT NULL COMMENT '类型（1文字 2图片 3链接）',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `user_id2` bigint(20) NULL DEFAULT NULL COMMENT '好友id',
  `store_id` bigint(20) NULL DEFAULT NULL COMMENT '后台id（总后台传0）',
  PRIMARY KEY (`chat_content_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1329 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '聊天会话内容' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of chats_content
-- ----------------------------
INSERT INTO `chats_content` VALUES (1001, 72, '你好啊', '2021-08-27 15:43:03', 1, 2, 1, 55, NULL, 0);

-- ----------------------------
-- Table structure for city
-- ----------------------------
DROP TABLE IF EXISTS `city`;
CREATE TABLE `city`  (
  `city_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '城市id',
  `city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '城市',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态 1开启 2关闭',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`city_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 79 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of city
-- ----------------------------
INSERT INTO `city` VALUES (2, '西安市', 1, '2024-04-12 16:46:56');
INSERT INTO `city` VALUES (69, '北京市', 1, '2023-12-01 10:38:00');
INSERT INTO `city` VALUES (71, '徐州市', 1, '2023-12-01 10:54:59');
INSERT INTO `city` VALUES (72, '福州市', 1, '2023-12-01 10:55:05');
INSERT INTO `city` VALUES (73, '厦门市', 1, '2023-12-01 11:18:12');
INSERT INTO `city` VALUES (74, '渭南市', 1, '2024-01-17 09:32:29');
INSERT INTO `city` VALUES (75, '沧州市', 1, '2024-01-18 13:33:21');
INSERT INTO `city` VALUES (76, '上饶市', 1, '2024-01-18 13:33:32');
INSERT INTO `city` VALUES (77, '广州市', 1, '2024-03-13 20:30:57');
INSERT INTO `city` VALUES (78, '深圳市', 1, '2024-04-09 16:14:33');

-- ----------------------------
-- Table structure for common_info
-- ----------------------------
DROP TABLE IF EXISTS `common_info`;
CREATE TABLE `common_info`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '配置文件id',
  `create_at` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '创建时间',
  `max` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL,
  `min` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '配置文件名称',
  `type` int(11) NULL DEFAULT NULL COMMENT '类型',
  `value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL COMMENT '值',
  `condition_from` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '分类',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1106 CHARACTER SET = big5 COLLATE = big5_chinese_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of common_info
-- ----------------------------
INSERT INTO `common_info` VALUES (1, '2022-03-10 20:38:39', NULL, '客服二维码', 1, '', 'image');
INSERT INTO `common_info` VALUES (2, '2020-02-21 21:17:17', NULL, '公众号二维码', 2, '', 'image');
INSERT INTO `common_info` VALUES (3, '2023-11-10 09:24:35', NULL, '邀请码是否必填', 3, '', 'kaiguan');
INSERT INTO `common_info` VALUES (4, '2023-11-10 09:24:35', NULL, '美团，抖音优惠券', 4, '', 'xitongs');
INSERT INTO `common_info` VALUES (6, '2020-07-09 17:59:45', NULL, '微信公众号APPID	', 5, '', 'weixin');
INSERT INTO `common_info` VALUES (7, '2021-03-15 21:16:30', NULL, '短信签名', 6, '', 'duanxin');
INSERT INTO `common_info` VALUES (16, '2020-02-25 20:43:38', NULL, '微信公众号秘钥	', 21, '', 'weixins');
INSERT INTO `common_info` VALUES (17, '2020-02-25 20:43:59', NULL, '公众号Token', 16, '', 'weixin');
INSERT INTO `common_info` VALUES (18, '2020-02-25 20:44:15', NULL, '公众号EncodingAESKey	', 17, '', 'weixin');
INSERT INTO `common_info` VALUES (20, '2024-07-04 10:56:41', NULL, '后台管理平台域名配置	', 20, '', 'xitong');
INSERT INTO `common_info` VALUES (21, '2024-07-04 10:56:27', NULL, 'h5服务域名配置	', 19, '', 'xitong');
INSERT INTO `common_info` VALUES (22, '2020-07-27 15:17', NULL, '短信服务商（1 腾讯云  2阿里云  3短信宝）', 79, '', 'duanxin');
INSERT INTO `common_info` VALUES (23, '2022-03-20 15:08:22', NULL, '后台服务名称	', 12, '', 'xitong');
INSERT INTO `common_info` VALUES (27, '2020-03-09 20:46:10', NULL, '通用APP下载地址	', 25, '', 'xitong');
INSERT INTO `common_info` VALUES (33, '2021-03-15 21:19:27', NULL, '腾讯云短信clientId	', 31, '', 'duanxin');
INSERT INTO `common_info` VALUES (34, '2020-03-28 00:47', NULL, '腾讯云短信clientSecret	', 32, '', 'duanxins');
INSERT INTO `common_info` VALUES (44, '2023-11-15 14:46:45', NULL, '客服微信号', 44, '', 'xitong');
INSERT INTO `common_info` VALUES (47, '2025-08-19 14:43:11', NULL, '微信小程序APPID', 45, '', 'weixin');
INSERT INTO `common_info` VALUES (48, '2025-08-19 14:43:21', NULL, '微信小程序秘钥', 46, '', 'weixin');
INSERT INTO `common_info` VALUES (51, '2020-03-29 00:21', NULL, '分享安卓下载地址', 49, '', 'xitong');
INSERT INTO `common_info` VALUES (52, '2020-03-29 00:21', NULL, '分享苹果下载地址', 50, '', 'xitong');
INSERT INTO `common_info` VALUES (58, '2020-03-29 00:21', NULL, '开启微信登录', 53, '', 'kaiguan');
INSERT INTO `common_info` VALUES (69, '2020-06-04 16:34', NULL, 'APP消息推送PushAppKey', 60, '', 'push');
INSERT INTO `common_info` VALUES (70, '2020-06-04 16:34', NULL, 'APP消息推送PushAppId', 61, '', 'push');
INSERT INTO `common_info` VALUES (71, '2020-06-04 16:34', NULL, 'APP消息推送PushMasterSecret', 62, '', 'push');
INSERT INTO `common_info` VALUES (72, '2020-06-04 16:34', NULL, '企业支付宝APPID', 63, '', 'zhifubao');
INSERT INTO `common_info` VALUES (73, '2020-06-04 16:34', NULL, '企业支付宝公钥', 64, '', 'zhifubaos');
INSERT INTO `common_info` VALUES (74, '2020-06-04 16:34', NULL, '企业支付宝商户秘钥', 65, '', 'zhifubaos');
INSERT INTO `common_info` VALUES (75, '2020-06-04 16:34', NULL, '支付宝支付方式1证书 2秘钥', 66, '', 'zhifubao');
INSERT INTO `common_info` VALUES (76, '2020-06-04 16:34', NULL, '支付宝证书地址', 67, '', 'zhifubao');
INSERT INTO `common_info` VALUES (77, '2021-03-15 21:22:30', NULL, '文件上传阿里云Endpoint', 68, '', 'oss');
INSERT INTO `common_info` VALUES (78, '2021-03-15 21:22:38', NULL, '文件上传阿里云账号accessKeyId', 69, '', 'oss');
INSERT INTO `common_info` VALUES (79, '2021-03-15 21:22:46', NULL, '文件上传阿里云账号accessKeySecret', 70, '', 'oss');
INSERT INTO `common_info` VALUES (80, '2021-03-15 21:22:53', NULL, '文件上传阿里云Bucket名称', 71, '', 'oss');
INSERT INTO `common_info` VALUES (81, '2021-03-15 21:23:00', NULL, '文件上传阿里云Bucket域名', 72, '', 'oss');
INSERT INTO `common_info` VALUES (83, '2020-07-27 15:17', NULL, '微信APPappId', 74, '', 'weixin');
INSERT INTO `common_info` VALUES (84, '2020-07-27 15:17', NULL, '微信商户key', 75, '', 'weixins');
INSERT INTO `common_info` VALUES (85, '2020-07-27 15:17', NULL, '微信商户号mchId', 76, '', 'weixin');
INSERT INTO `common_info` VALUES (96, '2020-07-27 15:17', NULL, '阿里云登陆或注册模板code（开启阿里云短信必须配置）', 80, '', 'duanxin');
INSERT INTO `common_info` VALUES (97, '2020-07-27 15:17', NULL, '阿里云找回密码模板code（开启阿里云短信必须配置）', 81, '', 'duanxin');
INSERT INTO `common_info` VALUES (98, '2020-07-27 15:17', NULL, '阿里云绑定手机号模板code（开启阿里云短信必须配置）', 82, '', 'duanxin');
INSERT INTO `common_info` VALUES (99, '2020-07-27 15:17', NULL, '阿里云短信accessKeyId', 83, '', 'duanxin');
INSERT INTO `common_info` VALUES (100, '2020-07-27 15:17', NULL, '阿里云短信accessSecret', 84, '', 'duanxins');
INSERT INTO `common_info` VALUES (101, '2022-07-06 20:53:43', NULL, '官方邀请码', 88, '', 'xitong');
INSERT INTO `common_info` VALUES (102, '2022-04-21 19:40:07', NULL, '转账方式 1支付宝证书  2支付宝秘钥 3手动', 98, '', 'zhifubao');
INSERT INTO `common_info` VALUES (108, '2021-12-22 18:17:12', NULL, '公众号是否自动登录', 108, '', 'kaiguan');
INSERT INTO `common_info` VALUES (118, '2025-08-21 17:51:18', NULL, '邀请赚钱推广内容', 101, '', 'xitong');
INSERT INTO `common_info` VALUES (120, '2020-07-27 15:17', NULL, '邀请赚钱微信分享内容', 103, '', 'xitongs');
INSERT INTO `common_info` VALUES (130, '2020-11-04 10:31:40', NULL, '提现最低额度', 112, '', 'fuwufei');
INSERT INTO `common_info` VALUES (134, '2022-08-11 15:23:51', NULL, '海报邀请语', 116, '', 'xitong');
INSERT INTO `common_info` VALUES (140, '2020-07-27 15:17', NULL, '腾讯地图key', 128, '', 'xitongs');
INSERT INTO `common_info` VALUES (154, '2020-11-04 10:31:40', NULL, '是否开启APP微信分享', 136, '', 'weixins');
INSERT INTO `common_info` VALUES (159, '2021-11-02 14:53:27', NULL, 'H5推广是否分享APP下载页面', 141, '', 'xitongs');
INSERT INTO `common_info` VALUES (170, '2023-11-10 16:38:13', NULL, '提现手续费（用户提现时候的手续费，可以作为平台服务费使用，设置0.3就是百分之30，举例提现100服务费30，到账70）', 152, '', 'fuwufei');
INSERT INTO `common_info` VALUES (171, '2021-09-06 16:19:51', NULL, '最高提现金额', 153, '', 'fuwufei');
INSERT INTO `common_info` VALUES (172, '2022-06-21 15:29:05', NULL, '提现金币比例', 154, '', 'fuwufeis');
INSERT INTO `common_info` VALUES (173, '2022-01-25 14:33:48', NULL, '平台费率（0.3表示百分之30举例比如陪玩发布100用户看到价格上浮30价格就是130）', 155, '', 'xitongs');
INSERT INTO `common_info` VALUES (174, '2022-08-19 13:25:59', NULL, '用户会员折扣费率（0.9表示百分之90）', 156, '', 'fuwufeis');
INSERT INTO `common_info` VALUES (182, '2022-03-20 15:06:28', NULL, '短信宝用户名', 164, '', 'duanxin');
INSERT INTO `common_info` VALUES (183, '2022-10-08 15:18:59', NULL, '短信宝密码', 165, '', 'duanxins');
INSERT INTO `common_info` VALUES (200, '2021-07-19 11:32:12', NULL, '帮助中心', 175, '', 'xieyis');
INSERT INTO `common_info` VALUES (201, '2022-04-18 14:05:03', NULL, '隐私政策', 176, '', 'xieyi');
INSERT INTO `common_info` VALUES (202, '2021-08-14 19:09:54', NULL, '注册协议', 177, '', 'xieyi');
INSERT INTO `common_info` VALUES (203, '2021-08-14 19:09:54', NULL, '关于我们', 187, '', 'xieyi');
INSERT INTO `common_info` VALUES (204, '2021-08-14 19:09:54', NULL, '登录是否获取手机号', 188, '', 'kaiguan');
INSERT INTO `common_info` VALUES (205, '2021-12-28 16:14:17', NULL, '邀请好友奖励金额', 189, '', 'fuwufei');
INSERT INTO `common_info` VALUES (217, '2020-07-27 15:17', NULL, '腾讯地图key', 217, '', 'xitong');
INSERT INTO `common_info` VALUES (234, '2020-11-04 10:31:40', NULL, '上传方式 1阿里云oss  2本地  3腾讯云', 234, '', 'oss');
INSERT INTO `common_info` VALUES (238, '2023-03-30 13:30:25', NULL, '是否开启我的余额', 301, '', 'kaiguan');
INSERT INTO `common_info` VALUES (239, '2024-03-19 18:47:51', NULL, '小程序是否发布（小程序上架规则处理）', 302, '', 'kaiguan');
INSERT INTO `common_info` VALUES (243, '2020-11-04 10:31:40', NULL, '是否开启微信提现', 243, '', 'kaiguan');
INSERT INTO `common_info` VALUES (244, '2021-12-22 10:11:36', NULL, '微信提现方式 1自动 2手动', 244, '', 'weixin');
INSERT INTO `common_info` VALUES (245, '2020-11-04 10:31:40', NULL, '是否开启支付宝提现', 245, '', 'zhifubao');
INSERT INTO `common_info` VALUES (246, '2020-10-28 16:57:07', NULL, '微信证书地址', 201, '', 'weixin');
INSERT INTO `common_info` VALUES (251, '2022-01-24 17:23:10', NULL, '用户佣金', 206, '', 'yongjins');
INSERT INTO `common_info` VALUES (252, '2023-11-13 09:31:31', NULL, '一级佣金', 207, '', 'yongjins');
INSERT INTO `common_info` VALUES (253, '2023-11-13 09:31:38', NULL, '二级佣金', 208, '', 'yongjins');
INSERT INTO `common_info` VALUES (286, '2023-03-30 09:19:55', NULL, '是否开启我的余额2', 311, '', 'kaiguan');
INSERT INTO `common_info` VALUES (287, '2024-04-18 17:27:59', NULL, '小程序是否发布（小程序上架规则处理）2', 312, '', 'kaiguan');
INSERT INTO `common_info` VALUES (299, '2022-06-21 16:47:57', NULL, '车辆查询api', 261, '', 'xitong');
INSERT INTO `common_info` VALUES (615, '2022-05-16 15:40:56', NULL, '投诉配置', 615, '', 'xitong');
INSERT INTO `common_info` VALUES (616, '2022-11-07 13:49:11', NULL, '客服链接', 616, '', 'xitong');
INSERT INTO `common_info` VALUES (617, '2022-11-07 13:48:59', NULL, '客服AppId', 617, '', 'xitong');
INSERT INTO `common_info` VALUES (618, '2023-12-06 15:24:01', NULL, '客服联系方式 1手机号 2企业客服 3微信客服 4二维码客服', 618, '', 'xitong');
INSERT INTO `common_info` VALUES (619, '2022-11-09 17:46:50', NULL, '客服手机号', 619, '', 'xitong');
INSERT INTO `common_info` VALUES (701, '2022-11-01 11:18:00', NULL, '风险地区', 701, '', 'xitong');
INSERT INTO `common_info` VALUES (800, '2022-11-01 11:18:00', NULL, '腾讯云oss AccessKey', 800, '', 'oss');
INSERT INTO `common_info` VALUES (801, '2022-11-01 11:18:00', NULL, '腾讯云oss SecretKey', 801, '', 'oss');
INSERT INTO `common_info` VALUES (802, '2022-11-01 11:18:00', NULL, '腾讯云oss bucket', 802, '', 'oss');
INSERT INTO `common_info` VALUES (803, '2022-11-01 11:18:00', NULL, '腾讯云oss bucketName', 803, '', 'oss');
INSERT INTO `common_info` VALUES (804, '2022-11-01 11:18:00', NULL, '腾讯云oss Bucket域名', 804, '', 'oss');
INSERT INTO `common_info` VALUES (806, '2022-11-01 11:18:00', NULL, '是否开启天网中心', 806, '', 'kaiguans');
INSERT INTO `common_info` VALUES (807, '2022-11-01 11:18:00', NULL, '设备网址', 807, '', 'xitongs');
INSERT INTO `common_info` VALUES (808, '2022-11-01 11:18:00', NULL, '设备账号', 808, '', 'xitongs');
INSERT INTO `common_info` VALUES (809, '2022-11-01 11:18:00', NULL, '设备密码', 809, '', 'xitongs');
INSERT INTO `common_info` VALUES (810, '2022-11-01 11:18:00', NULL, '小时配置', 810, '', 'xitongs');
INSERT INTO `common_info` VALUES (811, '2022-11-01 11:18:00', NULL, '用户注销协议', 811, '', 'xieyi');
INSERT INTO `common_info` VALUES (812, '2022-11-01 11:18:00', NULL, '每周基础积分', 812, '', 'xitongs');
INSERT INTO `common_info` VALUES (813, '2022-11-01 11:18:00', NULL, '连续签到叠加积分', 813, '', 'xitongs');
INSERT INTO `common_info` VALUES (814, '2022-11-01 11:18:00', NULL, '是否开启新人优惠券', 814, '', 'kaiguans');
INSERT INTO `common_info` VALUES (1103, '2023-01-17 18:05:41', NULL, '分红说明', 1103, '', 'xitong');
INSERT INTO `common_info` VALUES (1104, '2025-08-04 16:42:59', NULL, '提现文案说明', 1104, '', 'xitong');
INSERT INTO `common_info` VALUES (1105, '2025-08-21 17:39:04', NULL, '邀请海报图', 1105, '', 'image');

-- ----------------------------
-- Table structure for goods_type
-- ----------------------------
DROP TABLE IF EXISTS `goods_type`;
CREATE TABLE `goods_type`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '商品类型id',
  `create_at` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '创建时间',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '类型名称',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '图片',
  `parent_id` bigint(20) NULL DEFAULT NULL COMMENT '上级类型id',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 70 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of goods_type
-- ----------------------------
INSERT INTO `goods_type` VALUES (66, '2025-04-10 18:47:58', '蔬果', 'https://tu.mianyazuju.com/20250410/29dbcd6800df4933a252f1f99400210a.png', 0, 1);
INSERT INTO `goods_type` VALUES (67, '2025-04-10 18:49:08', '普罗旺斯西红柿', 'https://tu.mianyazuju.com/20250410/639aa45aac8e41e281961c84bd34df7e.png', 66, 1);
INSERT INTO `goods_type` VALUES (69, '2025-04-10 18:51:01', '紫皮茄子超好吃', 'https://tu.mianyazuju.com/20250410/21097ceccad0488e8d7fedb67860503f.png', 66, 2);

-- ----------------------------
-- Table structure for help_classify
-- ----------------------------
DROP TABLE IF EXISTS `help_classify`;
CREATE TABLE `help_classify`  (
  `help_classify_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '帮助中心分类',
  `help_classify_name` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分类名称',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `parent_id` int(11) NULL DEFAULT NULL COMMENT '上级id',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`help_classify_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of help_classify
-- ----------------------------
INSERT INTO `help_classify` VALUES (6, '注册&&登录问题', 0, NULL, '2022-06-20 10:20:33');
INSERT INTO `help_classify` VALUES (8, '实名认证', 1, NULL, '2022-06-20 10:20:41');
INSERT INTO `help_classify` VALUES (9, '发布版&&删除服务', 2, NULL, '2022-06-20 10:21:06');
INSERT INTO `help_classify` VALUES (10, '怎么购买团购劵呢', 3, NULL, '2023-11-14 16:12:18');
INSERT INTO `help_classify` VALUES (11, '如何获取优惠劵？', 5, NULL, '2024-07-09 09:49:43');

-- ----------------------------
-- Table structure for help_word
-- ----------------------------
DROP TABLE IF EXISTS `help_word`;
CREATE TABLE `help_word`  (
  `help_word_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '帮助文档id',
  `help_word_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '帮助标题',
  `help_word_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '帮助文档内容',
  `help_classify_id` int(11) NULL DEFAULT NULL COMMENT '帮助分类id',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`help_word_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of help_word
-- ----------------------------
INSERT INTO `help_word` VALUES (3, '已报名的活动可以取消吗', '可以，需要扣除百分之20', 3, 1, '2020-12-12 12:12:12');
INSERT INTO `help_word` VALUES (6, '规则，请查看', '<p>规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看规则，请查看</p>', 5, 0, '2022-06-07');
INSERT INTO `help_word` VALUES (7, '如何注册并且登录？', '<p>笨蛋啊，这个都不会，HIA好意思点开？？？</p>', 6, 0, '2022-06-20 10:21:51');
INSERT INTO `help_word` VALUES (9, '如何实名认证？？？', '<p>傻瓜啊，上传身份证照片等信息，等待系统审核，修改修改</p>', 8, 1, '2022-06-20 10:19:48');
INSERT INTO `help_word` VALUES (10, '用户如何购买及使用团购劵和优惠券呢?', '<p><img src=\"https://shopapiphp.xianmaxiong.com/uploads/20231114/b9150d65a8291d6bc540a4b2ea971a5a.png\"></p>', 10, 0, '2023-11-15 09:38:24');
INSERT INTO `help_word` VALUES (11, '用户如何获取抖音团购优惠劵？', '<p>怎么获取呢？<img src=\"https://taiqiu.xianmxkj.com/file/uploadPath/2024/07/09/e3a0af3a839e8dfe626d34529b0394fc.png\"></p>', 11, 1, '2024-07-09 09:50:48');

-- ----------------------------
-- Table structure for invite
-- ----------------------------
DROP TABLE IF EXISTS `invite`;
CREATE TABLE `invite`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '邀请者id',
  `invitee_user_id` int(11) NULL DEFAULT NULL COMMENT '被邀请者id',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '收益',
  `create_time` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `money_type` int(1) NULL DEFAULT NULL COMMENT '1会员2陪玩',
  `state` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1543 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '邀请信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of invite
-- ----------------------------
INSERT INTO `invite` VALUES (1061, 511, 518, 50.00, '2022-08-19 10:26:24', NULL, 1);

-- ----------------------------
-- Table structure for invite_money
-- ----------------------------
DROP TABLE IF EXISTS `invite_money`;
CREATE TABLE `invite_money`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '收益钱包id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `money_sum` decimal(10, 2) NULL DEFAULT NULL COMMENT '总获取收益',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '当前金额',
  `cash_out` decimal(10, 2) NULL DEFAULT NULL COMMENT '累计提现',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 135 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of invite_money
-- ----------------------------

-- ----------------------------
-- Table structure for message_info
-- ----------------------------
DROP TABLE IF EXISTS `message_info`;
CREATE TABLE `message_info`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '消息id',
  `content` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '内容',
  `create_at` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '创建时间',
  `image` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '图片',
  `is_see` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '是否已读',
  `send_state` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '未用到',
  `send_time` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '未用到',
  `state` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '分类',
  `title` varchar(600) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL COMMENT '标题',
  `url` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '地址',
  `type` varchar(600) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '未用到',
  `platform` int(11) NULL DEFAULT NULL COMMENT '来源',
  `user_id` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '用户id',
  `user_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `audit_content` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '审核内容',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态',
  `by_user_id` int(11) NULL DEFAULT NULL COMMENT '对方id',
  `platform_id` int(11) NULL DEFAULT NULL COMMENT '来源id',
  `phone` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13334 CHARACTER SET = big5 COLLATE = big5_chinese_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of message_info
-- ----------------------------

-- ----------------------------
-- Table structure for msg
-- ----------------------------
DROP TABLE IF EXISTS `msg`;
CREATE TABLE `msg`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '短信验证码',
  `phone` varchar(255) CHARACTER SET big5 COLLATE big5_chinese_ci NULL DEFAULT NULL COMMENT '电话',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `index_name`(`code`, `phone`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = big5 COLLATE = big5_chinese_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of msg
-- ----------------------------

-- ----------------------------
-- Table structure for pay_classify
-- ----------------------------
DROP TABLE IF EXISTS `pay_classify`;
CREATE TABLE `pay_classify`  (
  `pay_classify_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '充值分类id',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '售价',
  `give_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '赠送数量',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '水晶数量',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时间',
  `is_recommend` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`pay_classify_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_classify
-- ----------------------------
INSERT INTO `pay_classify` VALUES (1, 0.01, 0.00, 0.01, 1, NULL, 1);
INSERT INTO `pay_classify` VALUES (2, 0.02, 0.01, 0.03, 2, NULL, 0);
INSERT INTO `pay_classify` VALUES (5, 100.00, 10.00, 110.00, 3, NULL, 0);
INSERT INTO `pay_classify` VALUES (7, 200.00, 50.00, 250.00, 4, '2023-08-04 11:32:32', 0);

-- ----------------------------
-- Table structure for pay_details
-- ----------------------------
DROP TABLE IF EXISTS `pay_details`;
CREATE TABLE `pay_details`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '充值id',
  `classify` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分类（ 1app微信 2微信公众号 3微信小程序 4支付宝）',
  `order_id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单编号',
  `trade_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付宝支付单号',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '充值金额',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `state` int(4) NULL DEFAULT NULL COMMENT '0待支付 1支付成功 2失败',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `pay_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付时间',
  `type` int(4) NULL DEFAULT NULL COMMENT '支付类型 1 用户  2会员',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 993 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_details
-- ----------------------------

-- ----------------------------
-- Table structure for risk
-- ----------------------------
DROP TABLE IF EXISTS `risk`;
CREATE TABLE `risk`  (
  `risk_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '风险记录',
  `risk_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '风险类型（1ip属地风险 2动态评价风险 3聊天风险）',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '触犯原因',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时间',
  PRIMARY KEY (`risk_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 142 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of risk
-- ----------------------------

-- ----------------------------
-- Table structure for self_coupon
-- ----------------------------
DROP TABLE IF EXISTS `self_coupon`;
CREATE TABLE `self_coupon`  (
  `coupon_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '优惠券id',
  `coupon_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '优惠券名称',
  `create_time` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `goods_ids` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品ids(多个)',
  `goods_images` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品图片(多个)',
  `less_money` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '优惠券面值',
  `min_money` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '优惠券最低消费',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态（1开启 2关闭）',
  `type` int(11) NULL DEFAULT NULL COMMENT '充值金额',
  `valid_day` int(11) NULL DEFAULT NULL COMMENT '优惠券有效期限(天)',
  `hour` int(11) NULL DEFAULT NULL COMMENT '时长',
  `tearoom_id` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '棋牌室id',
  `integral` int(11) NULL DEFAULT NULL COMMENT '积分',
  `old_price` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '原价',
  `coupon_type` int(11) NULL DEFAULT NULL COMMENT '1优惠券 2实物',
  `min_hour` int(11) NULL DEFAULT NULL COMMENT '最低使用时长',
  PRIMARY KEY (`coupon_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 97 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '优惠券规则' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of self_coupon
-- ----------------------------
INSERT INTO `self_coupon` VALUES (46, '添加老板微信全场1小时', '2025-02-21 15:42:33', NULL, '', '30', '0', 0, 1, 1, 1, 1, NULL, 0, NULL, 1, NULL);

-- ----------------------------
-- Table structure for self_coupon_issue
-- ----------------------------
DROP TABLE IF EXISTS `self_coupon_issue`;
CREATE TABLE `self_coupon_issue`  (
  `coupon_issue_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '优惠券发布id',
  `coupon_id` bigint(20) NULL DEFAULT NULL COMMENT '优惠券id',
  `coupon_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '优惠券名称',
  `create_time` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `goods_ids` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品ids(多个)',
  `is_limit` int(11) NULL DEFAULT NULL COMMENT '是否限量（1限量 2不限量）',
  `issue_number` int(11) NULL DEFAULT NULL COMMENT '发布数量',
  `remain_number` int(11) NULL DEFAULT NULL COMMENT '剩余数量',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态（1开启 2关闭）',
  `type` int(11) NULL DEFAULT NULL COMMENT '优惠券类型（1团购 2积分兑换 3新人优惠券）',
  `hour` int(11) NULL DEFAULT NULL COMMENT '时长',
  `tearoom_id` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '茶室id',
  `team_rule` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '使用规则',
  `buy_rule` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '购买须知',
  `integral` int(11) NULL DEFAULT NULL COMMENT '兑换积分',
  `valid_day` int(11) NULL DEFAULT NULL COMMENT '有限天数',
  `coupon_type` int(11) NULL DEFAULT NULL COMMENT '1优惠券 2实物',
  `min_hour` int(11) NULL DEFAULT NULL COMMENT '最低使用时长',
  `is_limit_time` int(11) NULL DEFAULT NULL,
  `weeks` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `times` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`coupon_issue_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 192 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '优惠券发布' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of self_coupon_issue
-- ----------------------------
INSERT INTO `self_coupon_issue` VALUES (95, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for self_coupon_user
-- ----------------------------
DROP TABLE IF EXISTS `self_coupon_user`;
CREATE TABLE `self_coupon_user`  (
  `coupon_user_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '优惠券用户id',
  `coupon_id` bigint(20) NULL DEFAULT NULL COMMENT '优惠券id',
  `coupon_issue_id` bigint(20) NULL DEFAULT NULL COMMENT '优惠券发布id',
  `coupon_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '优惠券名称',
  `create_time` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '领取时间',
  `failure_time` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '失效时间',
  `goods_ids` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品id',
  `less_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '优惠券面值',
  `min_money` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '优惠券最低消费',
  `nick_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户昵称',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态（1未使用 2已使用 3已过期）',
  `type` int(11) NULL DEFAULT NULL COMMENT '优惠券类型（1通用券 2商品券）',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `hour` int(11) NULL DEFAULT NULL COMMENT '时长',
  `tearoom_id` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '茶室id',
  `team_rule` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '使用规则',
  `buy_rule` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '购买须知',
  `pay_way` int(11) NULL DEFAULT NULL COMMENT '1app微信 2微信公众号 3微信小程序 4支付宝app 5支付宝h5 6零钱',
  `orders_id` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单编号',
  `pay_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '支付金额',
  `platform` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '来源1新用户领取 2邀请新用户 3邀请用户下单 4购买 5兑换 6商家赠送',
  `platform_id` int(11) NULL DEFAULT NULL COMMENT '来源id',
  `cdk_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '兑换码',
  `shop_user_id` int(11) NULL DEFAULT NULL COMMENT '核销用户id',
  `shop_tearoom_id` int(11) NULL DEFAULT NULL COMMENT '商家id',
  `phone` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `complete_time` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `new_user_id` int(11) NULL DEFAULT NULL,
  `min_hour` int(11) NULL DEFAULT NULL COMMENT '最低使用时长',
  `platform_type` int(11) NULL DEFAULT NULL COMMENT '订单优惠券平台 1美团2抖音',
  `is_limit_time` int(11) NULL DEFAULT NULL,
  `weeks` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `times` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `error_msg` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`coupon_user_id`) USING BTREE,
  INDEX `tearoom_id`(`tearoom_id`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15657 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '优惠券领取记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of self_coupon_user
-- ----------------------------
INSERT INTO `self_coupon_user` VALUES (10188, 72, NULL, '开业大酬宾', '2025-04-09 00:00:16', '2025-04-10 00:00:16', '42,43,44,52,53,54', 16.00, '16', '微信用户', 3, 2, 1046, 1, '21', '开业大酬宾,每天赠送一小时台球劵,当天有效,月底活动截止', '开业大酬宾,每天赠送一小时台球劵,当天有效,月底活动截止', NULL, NULL, NULL, '1', NULL, '202504090000165223', NULL, NULL, '18352286804', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for sys_captcha
-- ----------------------------
DROP TABLE IF EXISTS `sys_captcha`;
CREATE TABLE `sys_captcha`  (
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'uuid',
  `code` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '验证码',
  `expire_time` datetime NULL DEFAULT NULL COMMENT '过期时间',
  PRIMARY KEY (`uuid`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统验证码' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_captcha
-- ----------------------------
INSERT INTO `sys_captcha` VALUES ('000b38c4-3c07-42d1-87d5-5709ce1b22e9', 'cxb4d', '2022-04-06 22:15:31');

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `param_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'key',
  `param_value` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'value',
  `status` tinyint(4) NULL DEFAULT 1 COMMENT '状态   0：隐藏   1：显示',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `param_key`(`param_key`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统配置信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, 'CLOUD_STORAGE_CONFIG_KEY', '{\"aliyunAccessKeyId\":\"\",\"aliyunAccessKeySecret\":\"\",\"aliyunBucketName\":\"\",\"aliyunDomain\":\"\",\"aliyunEndPoint\":\"\",\"aliyunPrefix\":\"\",\"qcloudBucketName\":\"\",\"qcloudDomain\":\"\",\"qcloudPrefix\":\"\",\"qcloudSecretId\":\"\",\"qcloudSecretKey\":\"\",\"qiniuAccessKey\":\"NrgMfABZxWLo5B-YYSjoE8-AZ1EISdi1Z3ubLOeZ\",\"qiniuBucketName\":\"ios-app\",\"qiniuDomain\":\"http://7xqbwh.dl1.z0.glb.clouddn.com\",\"qiniuPrefix\":\"upload\",\"qiniuSecretKey\":\"uIwJHevMRWU0VLxFvgy0tAcOdGqasdtVlJkdy6vV\",\"type\":1}', 0, '云存储配置信息');

-- ----------------------------
-- Table structure for sys_dict
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict`;
CREATE TABLE `sys_dict`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '字典名称',
  `type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '字典类型',
  `code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '字典码',
  `value` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '字典值',
  `order_num` int(11) NULL DEFAULT 0 COMMENT '排序',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `del_flag` tinyint(4) NULL DEFAULT 0 COMMENT '删除标记  -1：已删除  0：正常',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `type`(`type`, `code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '数据字典表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict
-- ----------------------------

-- ----------------------------
-- Table structure for sys_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_log`;
CREATE TABLE `sys_log`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `operation` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户操作',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '请求方法',
  `params` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '请求参数',
  `time` bigint(20) NOT NULL COMMENT '执行时长(毫秒)',
  `ip` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'IP地址',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 706 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统日志' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_log
-- ----------------------------
INSERT INTO `sys_log` VALUES (1, 'admin', '保存菜单', 'com.sqx.modules.sys.controller.SysMenuController.save()', '[{\"menuId\":32,\"parentId\":0,\"name\":\"用户中心\",\"url\":\"userList\",\"perms\":\"\",\"type\":1,\"icon\":\"geren\",\"orderNum\":0}]', 67, '192.168.1.105', '2020-09-27 14:33:26');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(20) NULL DEFAULT NULL COMMENT '父菜单ID，一级菜单为0',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单名称',
  `url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单URL',
  `perms` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '授权(多个用逗号分隔，如：user:list,user:create)',
  `type` int(11) NULL DEFAULT NULL COMMENT '类型   0：目录   1：菜单   2：按钮',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单图标',
  `order_num` int(11) NULL DEFAULT NULL COMMENT '排序',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 287 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '菜单管理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (2, 0, '管理员列表', 'sys/user', NULL, 1, 'admin', 21);
INSERT INTO `sys_menu` VALUES (3, 0, '角色管理', 'sys/role', NULL, 1, 'role', 22);
INSERT INTO `sys_menu` VALUES (4, 0, '菜单管理', 'sys/menu', NULL, 1, 'menu', 23);
INSERT INTO `sys_menu` VALUES (15, 2, '查看', NULL, 'sys:user:list,sys:user:info', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (16, 2, '新增', NULL, 'sys:user:save,sys:role:select', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (17, 2, '修改', NULL, 'sys:user:update,sys:role:select', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (18, 2, '删除', NULL, 'sys:user:delete', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (19, 3, '查看', NULL, 'sys:role:list,sys:role:info', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (20, 3, '新增', NULL, 'sys:role:save,sys:menu:list', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (21, 3, '修改', NULL, 'sys:role:update,sys:menu:list', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (22, 3, '删除', NULL, 'sys:role:delete', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (23, 4, '查看', NULL, 'sys:menu:list,sys:menu:info', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (24, 4, '新增', NULL, 'sys:menu:save,sys:menu:select', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (25, 4, '修改', NULL, 'sys:menu:update,sys:menu:select', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (26, 4, '删除', NULL, 'sys:menu:delete', 2, NULL, 0);
INSERT INTO `sys_menu` VALUES (32, 0, '用户中心', 'userList', '', 1, 'yonghul', 1);
INSERT INTO `sys_menu` VALUES (33, 0, '数据中心', 'home', '', 1, 'shuju', 0);
INSERT INTO `sys_menu` VALUES (41, 0, '消息中心', 'message', '', 1, 'xiaoxi', 4);
INSERT INTO `sys_menu` VALUES (42, 41, '查看', '', 'message:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (43, 41, '消息推送', '', 'message:push', 2, '', 0);
INSERT INTO `sys_menu` VALUES (50, 0, '首页装修', 'bannerList', '', 1, 'shangpin', 15);
INSERT INTO `sys_menu` VALUES (51, 50, '查看', '', 'bannerList:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (52, 50, '添加', '', 'bannerList:add', 2, '', 0);
INSERT INTO `sys_menu` VALUES (53, 50, '修改', '', 'bannerList:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (54, 50, '删除', '', 'bannerList:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (57, 0, '系统配置', 'allocationList', '', 1, 'menu', 19);
INSERT INTO `sys_menu` VALUES (58, 57, '查看', '', 'allocationList:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (59, 57, '修改', '', 'allocationList:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (60, 32, '查看', '', 'userList:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (61, 32, '删除', '', 'userList:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (62, 0, '维修订单', 'orderCenter', '', 1, 'log', 3);
INSERT INTO `sys_menu` VALUES (63, 62, '查看', '', '', 2, '', 0);
INSERT INTO `sys_menu` VALUES (64, 62, '删除', '', 'orderCenter:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (69, 41, '添加', '', 'message:add', 2, '', 0);
INSERT INTO `sys_menu` VALUES (70, 41, '修改', '', 'message:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (71, 41, '删除', '', 'message:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (90, 32, '修改积分', '', 'userList:updatejf', 2, '', 0);
INSERT INTO `sys_menu` VALUES (91, 32, '修改用户状态', '', 'userList:updateStatus', 2, '', 0);
INSERT INTO `sys_menu` VALUES (105, 32, '修改积分', '', 'userList:updatebl', 2, '', 0);
INSERT INTO `sys_menu` VALUES (124, 62, '续单', '', 'orderCenter:accomplish', 2, '', 0);
INSERT INTO `sys_menu` VALUES (171, 32, '修改信息', '', 'userList:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (209, 62, '退款', '', 'orderAdmin:refund', 2, '', 0);
INSERT INTO `sys_menu` VALUES (241, 32, '结算', '', 'userList:updatejs', 2, '', 0);
INSERT INTO `sys_menu` VALUES (247, 0, '客户列表', 'customer', '', 1, 'order', 6);
INSERT INTO `sys_menu` VALUES (248, 247, '查看', '', 'customer:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (249, 247, '添加', '', 'customer:add', 2, '', 0);
INSERT INTO `sys_menu` VALUES (250, 247, '修改', '', 'customer:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (251, 247, '删除', '', 'customer:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (262, 62, '添加', '', 'orderCenter:add', 2, '', 0);
INSERT INTO `sys_menu` VALUES (263, 62, '修改', '', 'orderCenter:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (264, 0, '注销管理', 'messageZx', '', 1, 'renwu', 7);
INSERT INTO `sys_menu` VALUES (265, 264, '查看', '', 'messageZx:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (266, 264, '注销', '', 'messageZx:shenhe', 2, '', 0);
INSERT INTO `sys_menu` VALUES (267, 0, '积分商品', 'coupon', '', 1, 'peizhilb', 8);
INSERT INTO `sys_menu` VALUES (268, 267, '查看', '', 'coupon:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (269, 267, '添加', '', 'coupon:add', 2, '', 0);
INSERT INTO `sys_menu` VALUES (270, 267, '修改', '', 'coupon:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (271, 267, '删除', '', 'coupon:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (272, 0, '已发布商品', 'couponissue', '', 1, 'renwu', 9);
INSERT INTO `sys_menu` VALUES (273, 272, '查看', '', 'couponuser:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (274, 272, '赠送', '', 'couponissue:add', 2, '', 0);
INSERT INTO `sys_menu` VALUES (275, 272, '修改', '', 'couponissue:update', 2, '', 0);
INSERT INTO `sys_menu` VALUES (276, 272, '删除', '', 'couponissue:delete', 2, '', 0);
INSERT INTO `sys_menu` VALUES (277, 0, '商品领取记录', 'couponuser', '', 1, 'peizhi', 10);
INSERT INTO `sys_menu` VALUES (278, 277, '查看', '', 'couponuser:list', 2, '', 0);
INSERT INTO `sys_menu` VALUES (279, 277, '作废', '', 'couponuser:zuofei', 2, '', 0);
INSERT INTO `sys_menu` VALUES (281, 277, '核销', '', 'couponuser:hexiao', 2, '', 0);
INSERT INTO `sys_menu` VALUES (286, 267, '发布', '', 'coupon:issue', 2, '', 0);

-- ----------------------------
-- Table structure for sys_oss
-- ----------------------------
DROP TABLE IF EXISTS `sys_oss`;
CREATE TABLE `sys_oss`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'URL地址',
  `create_date` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '文件上传' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_oss
-- ----------------------------

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `role_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '角色名称',
  `remark` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_user_id` bigint(20) NULL DEFAULT NULL COMMENT '创建者ID',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'super', 2, '2021-06-04 17:38:28');
INSERT INTO `sys_role` VALUES (4, '普通用户', '普通用户', 14, '2021-09-10 15:33:47');

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `role_id` bigint(20) NULL DEFAULT NULL COMMENT '角色ID',
  `menu_id` bigint(20) NULL DEFAULT NULL COMMENT '菜单ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8113 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色与菜单对应关系' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (6436, 4, 33);
INSERT INTO `sys_role_menu` VALUES (6437, 4, 32);
INSERT INTO `sys_role_menu` VALUES (6438, 4, 60);
INSERT INTO `sys_role_menu` VALUES (6439, 4, 61);
INSERT INTO `sys_role_menu` VALUES (6440, 4, 90);
INSERT INTO `sys_role_menu` VALUES (6441, 4, 91);
INSERT INTO `sys_role_menu` VALUES (6442, 4, 105);
INSERT INTO `sys_role_menu` VALUES (6443, 4, 171);
INSERT INTO `sys_role_menu` VALUES (6448, 4, 63);
INSERT INTO `sys_role_menu` VALUES (6449, 4, 124);
INSERT INTO `sys_role_menu` VALUES (6450, 4, 42);
INSERT INTO `sys_role_menu` VALUES (6451, 4, 51);
INSERT INTO `sys_role_menu` VALUES (6452, 4, 165);
INSERT INTO `sys_role_menu` VALUES (6453, 4, 166);
INSERT INTO `sys_role_menu` VALUES (6454, 4, 167);
INSERT INTO `sys_role_menu` VALUES (6455, 4, 179);
INSERT INTO `sys_role_menu` VALUES (6456, 4, 185);
INSERT INTO `sys_role_menu` VALUES (6457, 4, 186);
INSERT INTO `sys_role_menu` VALUES (6461, 4, 214);
INSERT INTO `sys_role_menu` VALUES (6462, 4, 215);
INSERT INTO `sys_role_menu` VALUES (6463, 4, 58);
INSERT INTO `sys_role_menu` VALUES (6464, 4, 95);
INSERT INTO `sys_role_menu` VALUES (6465, 4, 15);
INSERT INTO `sys_role_menu` VALUES (6466, 4, 19);
INSERT INTO `sys_role_menu` VALUES (6467, 4, 23);
INSERT INTO `sys_role_menu` VALUES (6468, 4, -666666);
INSERT INTO `sys_role_menu` VALUES (6470, 4, 62);
INSERT INTO `sys_role_menu` VALUES (6471, 4, 41);
INSERT INTO `sys_role_menu` VALUES (6472, 4, 50);
INSERT INTO `sys_role_menu` VALUES (6473, 4, 177);
INSERT INTO `sys_role_menu` VALUES (6474, 4, 178);
INSERT INTO `sys_role_menu` VALUES (6475, 4, 184);
INSERT INTO `sys_role_menu` VALUES (6477, 4, 213);
INSERT INTO `sys_role_menu` VALUES (6478, 4, 57);
INSERT INTO `sys_role_menu` VALUES (6479, 4, 126);
INSERT INTO `sys_role_menu` VALUES (6480, 4, 94);
INSERT INTO `sys_role_menu` VALUES (6481, 4, 2);
INSERT INTO `sys_role_menu` VALUES (6482, 4, 3);
INSERT INTO `sys_role_menu` VALUES (6483, 4, 4);
INSERT INTO `sys_role_menu` VALUES (8044, 1, 33);
INSERT INTO `sys_role_menu` VALUES (8045, 1, 32);
INSERT INTO `sys_role_menu` VALUES (8046, 1, 60);
INSERT INTO `sys_role_menu` VALUES (8047, 1, 61);
INSERT INTO `sys_role_menu` VALUES (8048, 1, 90);
INSERT INTO `sys_role_menu` VALUES (8049, 1, 91);
INSERT INTO `sys_role_menu` VALUES (8050, 1, 105);
INSERT INTO `sys_role_menu` VALUES (8051, 1, 171);
INSERT INTO `sys_role_menu` VALUES (8052, 1, 241);
INSERT INTO `sys_role_menu` VALUES (8053, 1, 62);
INSERT INTO `sys_role_menu` VALUES (8054, 1, 262);
INSERT INTO `sys_role_menu` VALUES (8055, 1, 263);
INSERT INTO `sys_role_menu` VALUES (8056, 1, 63);
INSERT INTO `sys_role_menu` VALUES (8057, 1, 64);
INSERT INTO `sys_role_menu` VALUES (8058, 1, 124);
INSERT INTO `sys_role_menu` VALUES (8059, 1, 209);
INSERT INTO `sys_role_menu` VALUES (8060, 1, 41);
INSERT INTO `sys_role_menu` VALUES (8061, 1, 42);
INSERT INTO `sys_role_menu` VALUES (8062, 1, 43);
INSERT INTO `sys_role_menu` VALUES (8063, 1, 69);
INSERT INTO `sys_role_menu` VALUES (8064, 1, 70);
INSERT INTO `sys_role_menu` VALUES (8065, 1, 71);
INSERT INTO `sys_role_menu` VALUES (8066, 1, 247);
INSERT INTO `sys_role_menu` VALUES (8067, 1, 248);
INSERT INTO `sys_role_menu` VALUES (8068, 1, 249);
INSERT INTO `sys_role_menu` VALUES (8069, 1, 250);
INSERT INTO `sys_role_menu` VALUES (8070, 1, 251);
INSERT INTO `sys_role_menu` VALUES (8071, 1, 264);
INSERT INTO `sys_role_menu` VALUES (8072, 1, 265);
INSERT INTO `sys_role_menu` VALUES (8073, 1, 266);
INSERT INTO `sys_role_menu` VALUES (8074, 1, 267);
INSERT INTO `sys_role_menu` VALUES (8075, 1, 268);
INSERT INTO `sys_role_menu` VALUES (8076, 1, 269);
INSERT INTO `sys_role_menu` VALUES (8077, 1, 270);
INSERT INTO `sys_role_menu` VALUES (8078, 1, 271);
INSERT INTO `sys_role_menu` VALUES (8079, 1, 286);
INSERT INTO `sys_role_menu` VALUES (8080, 1, 272);
INSERT INTO `sys_role_menu` VALUES (8081, 1, 273);
INSERT INTO `sys_role_menu` VALUES (8082, 1, 274);
INSERT INTO `sys_role_menu` VALUES (8083, 1, 275);
INSERT INTO `sys_role_menu` VALUES (8084, 1, 276);
INSERT INTO `sys_role_menu` VALUES (8085, 1, 277);
INSERT INTO `sys_role_menu` VALUES (8086, 1, 278);
INSERT INTO `sys_role_menu` VALUES (8087, 1, 279);
INSERT INTO `sys_role_menu` VALUES (8088, 1, 281);
INSERT INTO `sys_role_menu` VALUES (8089, 1, 50);
INSERT INTO `sys_role_menu` VALUES (8090, 1, 51);
INSERT INTO `sys_role_menu` VALUES (8091, 1, 52);
INSERT INTO `sys_role_menu` VALUES (8092, 1, 53);
INSERT INTO `sys_role_menu` VALUES (8093, 1, 54);
INSERT INTO `sys_role_menu` VALUES (8094, 1, 57);
INSERT INTO `sys_role_menu` VALUES (8095, 1, 58);
INSERT INTO `sys_role_menu` VALUES (8096, 1, 59);
INSERT INTO `sys_role_menu` VALUES (8097, 1, 2);
INSERT INTO `sys_role_menu` VALUES (8098, 1, 15);
INSERT INTO `sys_role_menu` VALUES (8099, 1, 16);
INSERT INTO `sys_role_menu` VALUES (8100, 1, 17);
INSERT INTO `sys_role_menu` VALUES (8101, 1, 18);
INSERT INTO `sys_role_menu` VALUES (8102, 1, 3);
INSERT INTO `sys_role_menu` VALUES (8103, 1, 19);
INSERT INTO `sys_role_menu` VALUES (8104, 1, 20);
INSERT INTO `sys_role_menu` VALUES (8105, 1, 21);
INSERT INTO `sys_role_menu` VALUES (8106, 1, 22);
INSERT INTO `sys_role_menu` VALUES (8107, 1, 4);
INSERT INTO `sys_role_menu` VALUES (8108, 1, 23);
INSERT INTO `sys_role_menu` VALUES (8109, 1, 24);
INSERT INTO `sys_role_menu` VALUES (8110, 1, 25);
INSERT INTO `sys_role_menu` VALUES (8111, 1, 26);
INSERT INTO `sys_role_menu` VALUES (8112, 1, -666666);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '密码',
  `salt` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '盐',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `mobile` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '手机号',
  `status` tinyint(4) NULL DEFAULT NULL COMMENT '状态  0：禁用   1：正常',
  `create_user_id` bigint(20) NULL DEFAULT NULL COMMENT '创建者ID',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `inviter_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`) USING BTREE,
  UNIQUE INDEX `username`(`username`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', '484613ca721ca5e1945ae50fb75e400ec09d85f5cbd1c56505ebd2771f74aa8d', 'YKJpTRPDurwTYVsIhd0P', 'root@163.com', '13612345678', 1, 2, '2016-11-11 11:11:11', NULL);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户ID',
  `role_id` bigint(20) NULL DEFAULT NULL COMMENT '角色ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 57 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户与角色对应关系' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (2, 4, 1);
INSERT INTO `sys_user_role` VALUES (3, 5, 1);
INSERT INTO `sys_user_role` VALUES (5, 7, 1);
INSERT INTO `sys_user_role` VALUES (7, 9, 1);
INSERT INTO `sys_user_role` VALUES (8, 8, 1);
INSERT INTO `sys_user_role` VALUES (10, 11, 1);
INSERT INTO `sys_user_role` VALUES (20, 10, 1);
INSERT INTO `sys_user_role` VALUES (22, 2, 1);
INSERT INTO `sys_user_role` VALUES (33, 15, 1);
INSERT INTO `sys_user_role` VALUES (40, 1, 1);
INSERT INTO `sys_user_role` VALUES (45, 14, 1);
INSERT INTO `sys_user_role` VALUES (47, 15, 1);
INSERT INTO `sys_user_role` VALUES (48, 16, 1);
INSERT INTO `sys_user_role` VALUES (52, 17, 1);
INSERT INTO `sys_user_role` VALUES (53, 18, 1);
INSERT INTO `sys_user_role` VALUES (54, 13, 1);
INSERT INTO `sys_user_role` VALUES (55, 12, 1);
INSERT INTO `sys_user_role` VALUES (56, 6, 1);

-- ----------------------------
-- Table structure for sys_user_token
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_token`;
CREATE TABLE `sys_user_token`  (
  `user_id` bigint(20) NOT NULL,
  `token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'token',
  `expire_time` datetime NULL DEFAULT NULL COMMENT '过期时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`user_id`) USING BTREE,
  UNIQUE INDEX `token`(`token`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统用户Token' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_token
-- ----------------------------
INSERT INTO `sys_user_token` VALUES (1, '81b9ffddcb36c0c521e86147be757bd1', '2022-06-25 04:23:38', '2022-06-24 16:23:38');

-- ----------------------------
-- Table structure for tb_user
-- ----------------------------
DROP TABLE IF EXISTS `tb_user`;
CREATE TABLE `tb_user`  (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户id',
  `user_name` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '手机号',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '头像',
  `sex` int(11) NULL DEFAULT NULL COMMENT '性别 1男 2女',
  `age` int(4) NULL DEFAULT NULL COMMENT '年龄',
  `open_id` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信小程序openId',
  `wx_open_id` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信App  openId',
  `password` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '密码',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '更新时间',
  `apple_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '苹果id',
  `sys_phone` int(11) NULL DEFAULT NULL COMMENT '手机类型 1安卓 2ios',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态 1正常 2禁用',
  `platform` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '来源 APP 小程序  公众号',
  `jifen` int(11) NULL DEFAULT NULL COMMENT '积分',
  `invitation_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邀请码',
  `inviter_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邀请人邀请码',
  `clientid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'app推送id',
  `zhi_fu_bao_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付宝名称',
  `zhi_fu_bao` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付宝账号',
  `is_authentication` int(11) NULL DEFAULT NULL COMMENT '是否认证',
  `is_send_msg` int(11) NULL DEFAULT NULL COMMENT '是否推送消息',
  `wx_img` varchar(600) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信提现图片',
  `msg` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '最近一条信息内容',
  `rate` decimal(10, 2) NULL DEFAULT NULL COMMENT '佣金比例',
  `channel_rate` decimal(10, 2) NULL DEFAULT NULL COMMENT '渠道佣金',
  `zhi_rate` decimal(10, 2) NULL DEFAULT NULL COMMENT '直属佣金',
  `fei_rate` decimal(10, 2) NULL DEFAULT NULL COMMENT '非直属佣金',
  `user_ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户ip',
  `ip_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ip地址',
  `risk` int(11) NULL DEFAULT NULL COMMENT '是否风险用户',
  `recently_data` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '最近一次登录时间',
  `role_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户角色 1用户 2员工 3股东 4渠道 5师傅',
  `is_update_money` int(11) NULL DEFAULT NULL COMMENT '是否可以修改用户钱包 1是',
  `is_master_orders` int(255) NULL DEFAULT NULL COMMENT '是否可以查看师傅订单 1是',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1175 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of tb_user
-- ----------------------------

-- ----------------------------
-- Table structure for user_browse
-- ----------------------------
DROP TABLE IF EXISTS `user_browse`;
CREATE TABLE `user_browse`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `by_browse_id` bigint(20) NULL DEFAULT NULL COMMENT '浏览用户id',
  `update_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '更新时间',
  `taking_id` bigint(20) NULL DEFAULT NULL COMMENT '接单id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2569 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_browse
-- ----------------------------
INSERT INTO `user_browse` VALUES (1084, 401, 109, '2022-07-08 10:18:52', 125);

-- ----------------------------
-- Table structure for user_certification
-- ----------------------------
DROP TABLE IF EXISTS `user_certification`;
CREATE TABLE `user_certification`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户实名认证id',
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `id_number` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '身份证号码',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `create_time` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `front` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '正面照',
  `back` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '反面照',
  `status` int(255) NULL DEFAULT NULL COMMENT '0审核中1审核成功2拒绝',
  `remek` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '说明',
  `update_time` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改时间',
  `details` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '个人介绍',
  `video_url` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '视频',
  `skill_img` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '技能图片',
  `service_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '服务类型',
  `life_photo` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生活照',
  `birdth` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '出生日期',
  `sex` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '性别',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '电话',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 146 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_certification
-- ----------------------------

-- ----------------------------
-- Table structure for user_follow
-- ----------------------------
DROP TABLE IF EXISTS `user_follow`;
CREATE TABLE `user_follow`  (
  `follow_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `follow_user_id` bigint(20) NULL DEFAULT NULL COMMENT '关注用户id',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`follow_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 317 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_follow
-- ----------------------------

-- ----------------------------
-- Table structure for user_integral
-- ----------------------------
DROP TABLE IF EXISTS `user_integral`;
CREATE TABLE `user_integral`  (
  `user_id` int(11) NOT NULL COMMENT '用户id',
  `integral_num` int(11) NULL DEFAULT NULL COMMENT '积分数量',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_integral
-- ----------------------------

-- ----------------------------
-- Table structure for user_integral_details
-- ----------------------------
DROP TABLE IF EXISTS `user_integral_details`;
CREATE TABLE `user_integral_details`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '积分详情id',
  `content` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '内容',
  `classify` int(255) NULL DEFAULT NULL COMMENT '获取类型 1签到2报名',
  `type` int(255) NULL DEFAULT NULL COMMENT '分类 1增加 2减少',
  `num` int(11) NULL DEFAULT NULL COMMENT '数量',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `create_time` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建时间',
  `day` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1056 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_integral_details
-- ----------------------------
INSERT INTO `user_integral_details` VALUES (1001, '签到获得:100积分', 1, 1, 100, 317, '2023-10-24 10:14:46', 1);

-- ----------------------------
-- Table structure for user_money
-- ----------------------------
DROP TABLE IF EXISTS `user_money`;
CREATE TABLE `user_money`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '钱包id',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '待结算金额',
  `user_id` bigint(11) NULL DEFAULT NULL COMMENT '用户id',
  `sum_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '总收益',
  `cash_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '已结算金额',
  `user_moneys` decimal(10, 2) NULL DEFAULT NULL COMMENT '用户钱包',
  `channel_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '待结算金额',
  `channel_sum_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '总收益',
  `channel_cash_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '已结算金额',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1114 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_money
-- ----------------------------
INSERT INTO `user_money` VALUES (1001, 0.00, 1063, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00);

-- ----------------------------
-- Table structure for user_money_details
-- ----------------------------
DROP TABLE IF EXISTS `user_money_details`;
CREATE TABLE `user_money_details`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '钱包详情id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `by_user_id` int(11) NULL DEFAULT NULL COMMENT '邀请用户id',
  `shop_user_id` int(11) NULL DEFAULT NULL COMMENT '商家用户id',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标题',
  `classify` int(11) NULL DEFAULT NULL COMMENT '1注册   2购买 3提现',
  `type` int(11) NULL DEFAULT NULL COMMENT '类型（1充值 2.提现）',
  `state` int(11) NULL DEFAULT 1 COMMENT '状态 1待支付 2已到账 3取消',
  `money` decimal(10, 2) NULL DEFAULT NULL COMMENT '金额',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '内容',
  `create_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4561 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_money_details
-- ----------------------------

-- ----------------------------
-- Table structure for user_vip
-- ----------------------------
DROP TABLE IF EXISTS `user_vip`;
CREATE TABLE `user_vip`  (
  `vip_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '会员id',
  `vip_name_type` int(2) NULL DEFAULT NULL COMMENT '会员类型0月1季2年',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户id',
  `create_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '购买时间',
  `end_time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '到期时间',
  `is_vip` int(255) NULL DEFAULT NULL COMMENT '1是会员2不是',
  PRIMARY KEY (`vip_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 65 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_vip
-- ----------------------------

-- ----------------------------
-- Table structure for user_visitor
-- ----------------------------
DROP TABLE IF EXISTS `user_visitor`;
CREATE TABLE `user_visitor`  (
  `id` bigint(32) NOT NULL AUTO_INCREMENT COMMENT '访客id',
  `user_id` bigint(32) NULL DEFAULT NULL COMMENT '用户id',
  `by_user_id` bigint(32) NULL DEFAULT NULL COMMENT '访问用户id',
  `update_time` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1983 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_visitor
-- ----------------------------
INSERT INTO `user_visitor` VALUES (1013, 528, 364, '2022-08-27 21:03:51');

-- ----------------------------
-- Table structure for vip_details
-- ----------------------------
DROP TABLE IF EXISTS `vip_details`;
CREATE TABLE `vip_details`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `vip_name_type` int(2) NULL DEFAULT NULL COMMENT '会员类型0月1季2年',
  `money` decimal(10, 0) NULL DEFAULT NULL COMMENT '会员价格',
  `vip_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '会员名称',
  `rate` decimal(10, 2) NULL DEFAULT NULL,
  `award` decimal(10, 2) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of vip_details
-- ----------------------------
INSERT INTO `vip_details` VALUES (2, 2, 38, '包月会员', NULL, 20.00);
INSERT INTO `vip_details` VALUES (3, 1, 4, '包季会员', NULL, 2.00);
INSERT INTO `vip_details` VALUES (8, 2, 380, '包年会员', NULL, 30.00);

-- ----------------------------
-- Table structure for vip_discount
-- ----------------------------
DROP TABLE IF EXISTS `vip_discount`;
CREATE TABLE `vip_discount`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `discount` decimal(10, 0) NULL DEFAULT NULL COMMENT '优惠金币',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of vip_discount
-- ----------------------------
INSERT INTO `vip_discount` VALUES (1, 3);

SET FOREIGN_KEY_CHECKS = 1;
