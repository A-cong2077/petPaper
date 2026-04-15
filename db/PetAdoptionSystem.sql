/*
Navicat MySQL Data Transfer

Source Server         : localhost_3306
Source Server Version : 50736
Source Host           : localhost:3306
Source Database       : petadoptionsystem

Target Server Type    : MYSQL
Target Server Version : 50736
File Encoding         : 65001

Date: 2025-12-08 20:22:12
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for chongwuleixing
-- ----------------------------
DROP TABLE IF EXISTS `chongwuleixing`;
CREATE TABLE `chongwuleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chongwuleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宠物类型';

-- ----------------------------
-- Records of chongwuleixing
-- ----------------------------
INSERT INTO `chongwuleixing` VALUES ('1', '2026-06-01 10:00:00', '狗狗');
INSERT INTO `chongwuleixing` VALUES ('2', '2026-06-01 10:00:00', '猫咪');
INSERT INTO `chongwuleixing` VALUES ('3', '2026-06-01 10:00:00', '兔子');
INSERT INTO `chongwuleixing` VALUES ('4', '2026-06-01 10:00:00', '仓鼠');
INSERT INTO `chongwuleixing` VALUES ('5', '2026-06-01 10:00:00', '鸟类');
INSERT INTO `chongwuleixing` VALUES ('6', '2026-06-01 10:00:00', '鱼类');
INSERT INTO `chongwuleixing` VALUES ('7', '2026-06-01 10:00:00', '爬宠');

-- ----------------------------
-- Table structure for chongwulingyang
-- ----------------------------
DROP TABLE IF EXISTS `chongwulingyang`;
CREATE TABLE `chongwulingyang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `lingyangbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '领养编号',
  `chongwumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物名称',
  `chongwupinzhong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物品种',
  `chongwutupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '宠物图片',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `nianling` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '年龄',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发布人账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发布人姓名',
  `shenqingshijian` datetime DEFAULT NULL COMMENT '申请时间',
  `lingyangrenzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '领养人账号',
  `lingyangrenxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '领养人姓名',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  PRIMARY KEY (`id`),
  UNIQUE KEY `lingyangbianhao` (`lingyangbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宠物领养';

-- ----------------------------
-- Records of chongwulingyang
-- ----------------------------
INSERT INTO `chongwulingyang` VALUES ('1', '2026-06-01 10:00:00', 'LY20260601001', '小黄', '金毛', 'upload/chongwulingyang_chongwutupian1.jpg,upload/chongwulingyang_chongwutupian2.jpg', '公', '2岁', 'zhangsan001', '张小明', '2026-06-01 10:30:00', 'wangwu003', '王大力', '是', '领养申请已通过，请尽快联系');
INSERT INTO `chongwulingyang` VALUES ('2', '2026-06-01 10:00:00', 'LY20260601002', '咪咪', '英短蓝猫', 'upload/chongwulingyang_chongwutupian2.jpg,upload/chongwulingyang_chongwutupian3.jpg', '母', '1岁', 'lisi002', '李小红', '2026-06-02 09:15:00', 'zhaoliu004', '赵美丽', '是', '领养成功，猫咪适应良好');
INSERT INTO `chongwulingyang` VALUES ('3', '2026-06-01 10:00:00', 'LY20260601003', '皮皮', '布偶猫', 'upload/chongwulingyang_chongwutupian3.jpg,upload/chongwulingyang_chongwutupian4.jpg', '公', '8个月', 'chenqi005', '陈小刚', '2026-06-03 14:20:00', 'liuba006', '刘芳芳', '是', '领养成功，猫咪很健康');
INSERT INTO `chongwulingyang` VALUES ('4', '2026-06-01 10:00:00', 'LY20260601004', '花花', '橘猫', 'upload/chongwulingyang_chongwutupian4.jpg,upload/chongwulingyang_chongwutupian5.jpg', '母', '10个月', 'sunqi007', '孙晓东', '2026-06-04 16:45:00', 'zhouba008', '周文静', '是', '领养成功，猫咪已适应新家');
INSERT INTO `chongwulingyang` VALUES ('5', '2026-06-01 10:00:00', 'LY20260601005', '豆豆', '拉布拉多', 'upload/chongwulingyang_chongwutupian5.jpg,upload/chongwulingyang_chongwutupian6.jpg', '公', '3岁', 'zhangsan001', '张小明', '2026-06-05 10:10:00', 'chenqi005', '陈小刚', '是', '领养成功，狗狗很听话');
INSERT INTO `chongwulingyang` VALUES ('6', '2026-06-01 10:00:00', 'LY20260601006', '贝贝', '泰迪', 'upload/chongwulingyang_chongwutupian6.jpg,upload/chongwulingyang_chongwutupian7.jpg', '母', '2岁', 'lisi002', '李小红', '2026-06-06 15:30:00', 'sunqi007', '孙晓东', '是', '领养成功，泰迪很可爱');
INSERT INTO `chongwulingyang` VALUES ('7', '2026-06-01 10:00:00', 'LY20260601007', '球球', '萨摩耶', 'upload/chongwulingyang_chongwutupian7.jpg,upload/chongwulingyang_chongwutupian8.jpg', '公', '1岁', 'wangwu003', '王大力', '2026-06-07 09:00:00', 'zhaoliu004', '赵美丽', '是', '领养申请审核中');
INSERT INTO `chongwulingyang` VALUES ('8', '2026-06-01 10:00:00', 'LY20260601008', '毛毛', '柯基', 'upload/chongwulingyang_chongwutupian8.jpg,upload/chongwulingyang_chongwutupian1.jpg', '公', '1岁半', 'chenqi005', '陈小刚', '2026-06-08 11:20:00', 'liuba006', '刘芳芳', '是', '领养申请审核中');

-- ----------------------------
-- Table structure for chongwuxinxi
-- ----------------------------
DROP TABLE IF EXISTS `chongwuxinxi`;
CREATE TABLE `chongwuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chongwumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物名称',
  `chongwuleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物类型',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `nianling` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '年龄',
  `tixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '体型',
  `maofa` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '毛发',
  `yimiao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '疫苗',
  `jueyu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '绝育',
  `quchong` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '驱虫',
  `chongwuxixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物习性',
  `zhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '状态',
  `jiankangzhuangkuang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '健康状况',
  `chongwutupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '宠物图片',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `lingyangyaoqiu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '领养要求',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宠物信息';

-- ----------------------------
-- Records of chongwuxinxi
-- ----------------------------
INSERT INTO `chongwuxinxi` VALUES ('1', '2026-06-01 10:00:00', '小黄', '狗狗', '公', '2岁', '中型', '短毛', '已接种', '已绝育', '已驱虫', '活泼好动，喜欢和人玩耍', '待领养', '健康良好', 'upload/chongwuxinxi_chongwutupian1.jpg,upload/chongwuxinxi_chongwutupian2.jpg', 'zhangsan001', '张小明', '需要有爱心的家庭，能够每天遛狗', '是', '审核通过', '2026-06-15 10:00:00', '5', '12');
INSERT INTO `chongwuxinxi` VALUES ('2', '2026-06-01 10:00:00', '咪咪', '猫咪', '母', '1岁', '小型', '长毛', '已接种', '已绝育', '已驱虫', '温顺亲人，喜欢撒娇', '待领养', '健康良好', 'upload/chongwuxinxi_chongwutupian3.jpg,upload/chongwuxinxi_chongwutupian4.jpg', 'lisi002', '李小红', '希望主人有养猫经验，室内喂养', '是', '审核通过', '2026-06-14 15:00:00', '8', '20');
INSERT INTO `chongwuxinxi` VALUES ('3', '2026-06-01 10:00:00', '兔兔', '兔子', '公', '6个月', '小型', '短毛', '已接种', '未绝育', '已驱虫', '胆小温顺，需要安静的环境', '待领养', '健康良好', 'upload/chongwuxinxi_chongwutupian5.jpg,upload/chongwuxinxi_chongwutupian6.jpg', 'wangwu003', '王大力', '适合有孩子的家庭，需要耐心陪伴', '是', '审核通过', '2026-06-13 20:00:00', '3', '15');
INSERT INTO `chongwuxinxi` VALUES ('4', '2026-06-01 10:00:00', '皮皮', '仓鼠', '公', '3个月', '微型', '短毛', '未接种', '未绝育', '已驱虫', '夜间活跃，喜欢在跑轮上运动', '待领养', '健康良好', 'upload/chongwuxinxi_chongwutupian7.jpg,upload/chongwuxinxi_chongwutupian8.jpg', 'zhaoliu004', '赵美丽', '需要提供专用笼子和跑轮', '是', '审核通过', '2026-06-12 18:00:00', '2', '8');
INSERT INTO `chongwuxinxi` VALUES ('5', '2026-06-01 10:00:00', '彩虹', '鸟类', '母', '1岁', '小型', '彩色羽毛', '未接种', '未绝育', '已驱虫', '聪明伶俐，会说简单词语', '待领养', '健康良好', 'upload/chongwuxinxi_chongwutupian1.jpg', 'chenqi005', '陈小刚', '需要 spacious的笼子，喜欢听音乐', '是', '审核通过', '2026-06-11 12:00:00', '6', '25');
INSERT INTO `chongwuxinxi` VALUES ('6', '2026-06-01 10:00:00', '泡泡', '鱼类', '公', '1岁', '小型', '彩色鳞片', '未接种', '未绝育', '未驱虫', '安静优雅，观赏性强', '待领养', '健康良好', 'upload/chongwuxinxi_chongwutupian2.jpg', 'liuba006', '刘芳芳', '需要定期换水，保持水质清洁', '是', '审核通过', '2026-06-10 09:00:00', '4', '18');
INSERT INTO `chongwuxinxi` VALUES ('7', '2026-06-01 10:00:00', '慢慢', '爬宠', '公', '2岁', '中型', '绿色皮肤', '未接种', '未绝育', '已驱虫', '行动缓慢，适合新手饲养', '待领养', '健康良好', 'upload/chongwuxinxi_chongwutupian3.jpg', 'sunqi007', '孙晓东', '需要保温设备，控制环境温度', '是', '审核通过', '2026-06-09 16:00:00', '7', '22');
INSERT INTO `chongwuxinxi` VALUES ('8', '2026-06-01 10:00:00', '花花', '猫咪', '母', '8个月', '中型', '三花猫', '已接种', '已绝育', '已驱虫', '性格温和，喜欢晒太阳', '待领养', '健康良好', 'upload/chongwuxinxi_chongwutupian4.jpg,upload/chongwuxinxi_chongwutupian5.jpg', 'zhouba008', '周文静', '希望有充足的活动空间，能晒太阳', '是', '审核通过', '2026-06-08 10:00:00', '10', '30');
INSERT INTO `chongwuxinxi` VALUES ('9', '2026-06-01 10:00:00', '豆豆', '狗狗', '公', '3岁', '大型', '棕色长毛', '已接种', '已绝育', '已驱虫', '忠诚护主，训练有素', '待领养', '健康良好', 'upload/chongwuxinxi_chongwutupian6.jpg,upload/chongwuxinxi_chongwutupian7.jpg', 'zhangsan001', '张小明', '需要较大的活动空间，定期运动', '是', '审核通过', '2026-06-07 14:00:00', '12', '28');
INSERT INTO `chongwuxinxi` VALUES ('10', '2026-06-01 10:00:00', '小白', '兔子', '母', '1岁', '小型', '白色短毛', '已接种', '已绝育', '已驱虫', '可爱温顺，喜欢吃胡萝卜', '待领养', '健康良好', 'upload/chongwuxinxi_chongwutupian8.jpg,upload/chongwuxinxi_chongwutupian1.jpg', 'lisi002', '李小红', '需要新鲜蔬菜和干草作为主食', '是', '审核通过', '2026-06-06 11:00:00', '9', '26');

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES ('1', 'picture1', 'upload/picture1.jpg', null);
INSERT INTO `config` VALUES ('2', 'picture2', 'upload/picture2.jpg', null);
INSERT INTO `config` VALUES ('3', 'picture3', 'upload/picture3.jpg', null);

-- ----------------------------
-- Table structure for discusschongwuxinxi
-- ----------------------------
DROP TABLE IF EXISTS `discusschongwuxinxi`;
CREATE TABLE `discusschongwuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶(1:置顶,0:非置顶)',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='宠物信息评论表';

-- ----------------------------
-- Records of discusschongwuxinxi
-- ----------------------------

-- ----------------------------
-- Table structure for forum
-- ----------------------------
DROP TABLE IF EXISTS `forum`;
CREATE TABLE `forum` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '帖子标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '帖子内容',
  `parentid` bigint(20) DEFAULT NULL COMMENT '父节点id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `isdone` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '状态',
  `istop` int(11) DEFAULT '0' COMMENT '是否置顶',
  `toptime` datetime DEFAULT NULL COMMENT '置顶时间',
  `typename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  `cover` longtext COLLATE utf8mb4_unicode_ci COMMENT '封面',
  `isanon` int(11) DEFAULT '0' COMMENT '是否匿名(1:是,0:否)',
  `delflag` int(11) DEFAULT '0' COMMENT '是否删除(1:是,0:否)',
  PRIMARY KEY (`id`),
  KEY `typename` (`typename`),
  CONSTRAINT `forum_ibfk_1` FOREIGN KEY (`typename`) REFERENCES `forumtype` (`typename`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='领养交流区';

-- ----------------------------
-- Records of forum
-- ----------------------------
INSERT INTO `forum` VALUES ('1', '2026-06-01 10:00:00', '第一次领养猫咪的经历分享', '今天成功领养了第一只猫咪，分享一下心得体会。领养前需要做好充分准备：\n1. 购买必需用品：猫砂盆、猫粮、猫抓板等\n2. 了解猫咪的习性：猫咪是夜行动物，晚上会比较活跃\n3. 保持耐心：猫咪适应新环境需要时间\n\n希望大家都能给毛孩子一个温暖的家！', '0', '1', '张小明', 'upload/forum_avatarurl1.jpg', '开放', '0', '2026-06-01 10:00:00', '领养经验', 'upload/forum_cover1.jpg', '0', '0');
INSERT INTO `forum` VALUES ('2', '2026-06-01 10:00:00', '狗狗疫苗接种注意事项', '疫苗接种对狗狗的健康非常重要，分享一下注意事项：\n1. 按时接种：不要错过接种时间\n2. 观察反应：接种后注意观察狗狗的反应\n3. 合理安排：接种前后避免剧烈运动\n\n希望每个狗狗都能健康成长！', '0', '2', '李小红', 'upload/forum_avatarurl2.jpg', '开放', '0', '2026-06-01 10:00:00', '宠物养护', 'upload/forum_cover2.jpg', '0', '0');
INSERT INTO `forum` VALUES ('3', '2026-06-01 10:00:00', '求助：宠物不吃东西怎么办？', '我家狗狗最近几天食欲不振，精神也不好，请问有经验的家长能帮忙解答一下吗？\n已检查：\n- 体温正常\n- 没有呕吐腹泻\n- 饮水正常\n\n真的很担心，希望能尽快恢复！', '0', '3', '王大力', 'upload/forum_avatarurl3.jpg', '开放', '0', '2026-06-01 10:00:00', '求助问答', 'upload/forum_cover3.jpg', '0', '0');
INSERT INTO `forum` VALUES ('4', '2026-06-01 10:00:00', '寻猫启事：走失的橘猫', '家里的橘猫今天早上走失了，特征：\n- 橘色毛发，白色胸前\n- 2岁左右，已绝育\n- 性格温顺，害怕陌生人\n- 戴有蓝色项圈\n走失地点：XX小区附近\n\n如果有人看到请联系我，万分感谢！', '0', '4', '赵美丽', 'upload/forum_avatarurl4.jpg', '开放', '0', '2026-06-01 10:00:00', '寻宠启事', 'upload/forum_cover4.jpg', '0', '0');
INSERT INTO `forum` VALUES ('5', '2026-06-01 10:00:00', '收养流浪猫的感动故事', '一个月前在楼下发现了这只流浪猫，当时又瘦又怕，看着让人心疼。经过一个月的精心照顾，现在已经变得又胖又可爱了！\n\n流浪动物真的很可怜，希望有条件的朋友能给它们一个家。', '0', '5', '陈小刚', 'upload/forum_avatarurl5.jpg', '开放', '0', '2026-06-01 10:00:00', '宠物故事', 'upload/forum_cover5.jpg', '0', '0');
INSERT INTO `forum` VALUES ('6', '2026-06-01 10:00:00', '领养后的心得体会', '领养宠物已经半年了，想分享一下心得：\n1. 责任感：宠物是家庭成员，需要负责到底\n2. 耐心耐心：需要付出时间和精力\n3. 经济考虑：养宠物确实需要一定的经济投入\n\n但看到它们健康成长，一切辛苦都值得！', '0', '6', '刘芳芳', 'upload/forum_avatarurl6.jpg', '开放', '0', '2026-06-01 10:00:00', '领养感悟', 'upload/forum_cover6.jpg', '0', '0');
INSERT INTO `forum` VALUES ('7', '2026-06-01 10:00:00', '夏季宠物防暑小贴士', '夏天来了，宠物也需要防暑：\n1. 保证充足饮水\n2. 避免在高温时段外出\n3. 保持室内通风\n4. 可以准备一些降温用品\n\n希望所有宠物都能平安度过夏天！', '0', '7', '孙晓东', 'upload/forum_avatarurl7.jpg', '开放', '0', '2026-06-01 10:00:00', '其他', 'upload/forum_cover7.jpg', '0', '0');
INSERT INTO `forum` VALUES ('8', '2026-06-01 10:00:00', '宠物洗澡的正确方法', '很多新手不知道怎么给宠物洗澡，分享一下经验：\n1. 选择合适的水温\n2. 使用专门的宠物洗护用品\n3. 洗澡后要及时吹干\n4. 注意避免水进入耳朵\n\n正确的洗护能让宠物更加健康漂亮！', '0', '8', '周文静', 'upload/forum_avatarurl8.jpg', '开放', '0', '2026-06-01 10:00:00', '其他', 'upload/forum_cover8.jpg', '0', '0');

-- ----------------------------
-- Table structure for forumreport
-- ----------------------------
DROP TABLE IF EXISTS `forumreport`;
CREATE TABLE `forumreport` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `forumid` bigint(20) DEFAULT NULL COMMENT '论坛id',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '帖子标题',
  `userid` bigint(20) NOT NULL COMMENT '举报用户id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '举报用户名',
  `reporteduserid` bigint(20) NOT NULL COMMENT '被举报用户id',
  `reportedusername` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '被举报用户名',
  `reason` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '举报原因',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片补充',
  `handleadvise` longtext COLLATE utf8mb4_unicode_ci COMMENT '处理建议',
  `status` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '处理中' COMMENT '状态',
  `reporttype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '主题帖举报' COMMENT '举报类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='领养交流区举报';

-- ----------------------------
-- Records of forumreport
-- ----------------------------

-- ----------------------------
-- Table structure for forumtype
-- ----------------------------
DROP TABLE IF EXISTS `forumtype`;
CREATE TABLE `forumtype` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `typename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`),
  KEY `forumtype_9jy3` (`typename`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='领养交流区类型';

-- ----------------------------
-- Records of forumtype
-- ----------------------------
INSERT INTO `forumtype` VALUES ('1', '2026-06-01 10:00:00', '领养经验');
INSERT INTO `forumtype` VALUES ('2', '2026-06-01 10:00:00', '宠物养护');
INSERT INTO `forumtype` VALUES ('3', '2026-06-01 10:00:00', '求助问答');
INSERT INTO `forumtype` VALUES ('4', '2026-06-01 10:00:00', '寻宠启事');
INSERT INTO `forumtype` VALUES ('5', '2026-06-01 10:00:00', '宠物故事');
INSERT INTO `forumtype` VALUES ('6', '2026-06-01 10:00:00', '领养感悟');
INSERT INTO `forumtype` VALUES ('7', '2026-06-01 01:00:00', '其他');

-- ----------------------------
-- Table structure for news
-- ----------------------------
DROP TABLE IF EXISTS `news`;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `introduction` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `typename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发布人',
  `headportrait` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  `picture` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公告';

-- ----------------------------
-- Records of news
-- ----------------------------
INSERT INTO `news` VALUES ('1', '2026-06-01 10:00:00', '平台升级通知', '为了提供更好的服务，平台将于本周进行系统升级', '系统公告', '管理员', 'upload/news_headportrait1.jpg', '120', '2026-06-05 10:00:00', '15', '2', '45', 'upload/news_picture1.jpg', '平台将于2026年6月5日凌晨2:00-6:00进行系统升级，期间可能会影响部分功能使用，请提前做好准备。升级后将带来更流畅的使用体验。');
INSERT INTO `news` VALUES ('2', '2026-06-01 10:00:00', '宠物领养活动开始啦！', '本周末将在市中心广场举办大型宠物领养活动', '活动通知', '管理员', 'upload/news_headportrait2.jpg', '86', '2025-12-08 20:05:05', '23', '5', '68', 'upload/news_picture2.jpg', '时间：2026年6月10日-11日\n地点：市中心广场\n活动内容：宠物领养、宠物义诊、宠物用品义卖\n欢迎大家带朋友一起来参加！');
INSERT INTO `news` VALUES ('3', '2026-06-01 10:00:00', '领养前必读：养宠须知', '为了宠物的福利，请仔细阅读领养须知', '领养须知', '管理员', 'upload/news_headportrait3.jpg', '200', '2026-06-02 09:00:00', '56', '8', '120', 'upload/news_picture3.jpg', '1. 经济条件：确保有足够的经济能力照顾宠物\n2. 居住环境：需要有适合养宠物的居住空间\n3. 时间精力：能够每天抽出时间陪伴宠物\n4. 承诺：承诺终身负责，不随意遗弃\n5. 定期体检：每年带宠物进行健康检查');
INSERT INTO `news` VALUES ('4', '2026-06-01 10:00:00', '宠物医院营业时间调整', '为了更好地服务宠物和主人，营业时间有所调整', '系统公告', '管理员', 'upload/news_headportrait4.jpg', '95', '2026-06-01 10:00:00', '12', '1', '35', 'upload/news_picture4.jpg', '新的营业时间：\n周一至周五：9:00-20:00\n周六至周日：8:30-21:00\n节假日：9:00-18:00\n急诊服务：24小时开放');
INSERT INTO `news` VALUES ('5', '2026-06-01 10:00:00', '猫咪绝育的好处', '为什么要给猫咪绝育？了解绝育的好处和注意事项', '养护知识', '管理员', 'upload/news_headportrait5.jpg', '150', '2026-05-28 16:00:00', '78', '3', '95', 'upload/news_picture5.jpg', '猫咪绝育的好处：\n1. 避免意外怀孕\n2. 减少某些疾病风险\n3. 行为更加稳定\n4. 避免发情期的困扰\n注意事项：\n1. 选择正规宠物医院\n2. 术后需要细心护理\n3. 控制饮食避免过胖');
INSERT INTO `news` VALUES ('6', '2026-06-01 10:00:00', '成功案例：找到新家的流浪动物', '本月已有10只流浪动物找到新家', '成功案例', '管理员', 'upload/news_headportrait6.jpg', '180', '2026-05-25 10:00:00', '98', '4', '156', 'upload/news_picture6.jpg', '在这个温暖的五月，我们的平台帮助了10只流浪动物找到了新家。每一只动物都找到了充满爱心的家庭，其中6只狗狗、3只猫咪、1只兔子。感谢所有参与领养的朋友们！');
INSERT INTO `news` VALUES ('7', '2026-06-01 10:00:00', '公益活动：免费流浪动物体检', '本周末将为流浪动物提供免费体检服务', '公益活动', '管理员', 'upload/news_headportrait7.jpg', '110', '2026-05-20 08:00:00', '45', '2', '88', 'upload/news_picture7.jpg', '活动时间：2026年6月15日-16日\n活动地点：市动物保护中心\n服务内容：免费健康检查、基础疫苗接种\n目标对象：流浪动物和有需要帮助的宠物主人\n请大家转发扩散，让更多需要帮助的动物得到救助！');
INSERT INTO `news` VALUES ('8', '2026-06-01 10:00:00', '宠物用品商城新品上架', '夏季新品宠物用品已上架，享受8折优惠', '其他', '管理员', 'upload/news_headportrait8.jpg', '75', '2026-06-01 10:00:00', '32', '1', '65', 'upload/news_picture8.jpg', '夏季新品：\n1. 宠物凉垫、冰垫\n2. 防晒宠物服装\n3. 宠物游泳池\n4. 宠物电风扇\n5. 夏季专用零食\n\n活动期间全场8折，欢迎选购！');

-- ----------------------------
-- Table structure for newstype
-- ----------------------------
DROP TABLE IF EXISTS `newstype`;
CREATE TABLE `newstype` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `typename` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公告分类';

-- ----------------------------
-- Records of newstype
-- ----------------------------
INSERT INTO `newstype` VALUES ('1', '2026-06-01 10:00:00', '系统公告');
INSERT INTO `newstype` VALUES ('2', '2026-06-01 10:00:00', '活动通知');
INSERT INTO `newstype` VALUES ('3', '2026-06-01 10:00:00', '领养须知');
INSERT INTO `newstype` VALUES ('4', '2026-06-01 10:00:00', '养护知识');
INSERT INTO `newstype` VALUES ('5', '2026-06-01 10:00:00', '成功案例');
INSERT INTO `newstype` VALUES ('6', '2026-06-01 10:00:00', '公益活动');
INSERT INTO `newstype` VALUES ('7', '2026-06-01 10:00:00', '其他');

-- ----------------------------
-- Table structure for storeup
-- ----------------------------
DROP TABLE IF EXISTS `storeup`;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';

-- ----------------------------
-- Records of storeup
-- ----------------------------

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='token表';

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES ('1', '1', 'zhangsan001', 'yonghu', '用户', 'xyo1cm370taoy1osfcemxd44r4mtmqxz', '2025-12-08 20:04:48', '2025-12-08 21:04:49');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `image` varchar(200) DEFAULT NULL COMMENT '头像',
  `role` varchar(100) DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员表';

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES ('1', 'admin', 'admin', 'upload/image1.jpg', '管理员', '2026-06-01 10:00:00');

-- ----------------------------
-- Table structure for wodelingyang
-- ----------------------------
DROP TABLE IF EXISTS `wodelingyang`;
CREATE TABLE `wodelingyang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `lingyangbianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '领养编号',
  `chongwumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物名称',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `chongwujinkuang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '宠物近况',
  `chongwushipin` longtext COLLATE utf8mb4_unicode_ci COMMENT '宠物视频',
  `shangchuanshijian` datetime DEFAULT NULL COMMENT '上传时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='我的领养';

-- ----------------------------
-- Records of wodelingyang
-- ----------------------------
INSERT INTO `wodelingyang` VALUES ('1', '2026-06-01 10:00:00', 'LY20260601001', '小黄', 'wangwu003', '王大力', '小黄在新家很乖，已经学会了握手和坐下指令，每天都会在门口等主人回家。', '', '2026-06-15 10:00:00');
INSERT INTO `wodelingyang` VALUES ('2', '2026-06-01 10:00:00', 'LY20260601002', '咪咪', 'zhaoliu004', '赵美丽', '咪咪已经完全适应了新家，最喜欢在阳台上晒太阳，和主人互动玩耍。', '', '2026-06-14 15:00:00');
INSERT INTO `wodelingyang` VALUES ('3', '2026-06-01 10:00:00', 'LY20260601003', '皮皮', 'chenqi005', '陈小刚', '皮皮非常粘人，喜欢跟在主人脚边，晚上会睡在床脚边。', '', '2026-06-13 20:00:00');
INSERT INTO `wodelingyang` VALUES ('4', '2026-06-01 10:00:00', 'LY20260601004', '花花', 'liuba006', '刘芳芳', '花花很喜欢玩逗猫棒，已经完全习惯了室内生活，非常健康活泼。', '', '2026-06-12 18:00:00');
INSERT INTO `wodelingyang` VALUES ('5', '2026-06-01 10:00:00', 'LY20260601005', '豆豆', 'sunqi007', '孙晓东', '豆豆正在学习各种指令，非常聪明，已经学会了基本的坐下、握手。', '', '2026-06-11 12:00:00');
INSERT INTO `wodelingyang` VALUES ('6', '2026-06-01 10:00:00', 'LY20260601006', '贝贝', 'zhouba008', '周文静', '贝贝在新家过得很好，每天都会在门口迎接主人回家。', '', '2026-06-10 09:00:00');
INSERT INTO `wodelingyang` VALUES ('7', '2026-06-01 10:00:00', 'LY20260601007', '球球', 'zhangsan001', '张小明', '球球已经长大了很多，现在是个英俊的大男孩，非常忠诚。', '', '2026-06-09 16:00:00');

-- ----------------------------
-- Table structure for yonghu
-- ----------------------------
DROP TABLE IF EXISTS `yonghu`;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `shouji` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机',
  `youxiang` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `zhuceshijian` datetime DEFAULT NULL COMMENT '注册时间',
  `pquestion` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密保问题',
  `panswer` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密保答案',
  `status` int(11) DEFAULT '0' COMMENT '状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zhanghao` (`zhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户';

-- ----------------------------
-- Records of yonghu
-- ----------------------------
INSERT INTO `yonghu` VALUES ('1', '2026-06-01 10:00:00', 'zhangsan001', '123456', '张小明', '男', '13800138001', 'zhangsan001@163.com', 'upload/yonghu_touxiang1.jpg', '2026-06-01 10:00:00', '您的第一只宠物名字是什么？', '小白', '0');
INSERT INTO `yonghu` VALUES ('2', '2026-06-01 10:00:00', 'lisi002', '123456', '李小红', '女', '13800138002', 'lisi002@qq.com', 'upload/yonghu_touxiang2.jpg', '2026-06-01 10:00:00', '您最喜欢的颜色？', '蓝色', '0');
INSERT INTO `yonghu` VALUES ('3', '2026-06-01 10:00:00', 'wangwu003', '123456', '王大力', '男', '13800138003', 'wangwu003@126.com', 'upload/yonghu_touxiang3.jpg', '2026-06-01 10:00:00', '您的出生城市？', '北京', '0');
INSERT INTO `yonghu` VALUES ('4', '2026-06-01 10:00:00', 'zhaoliu004', '123456', '赵美丽', '女', '13800138004', 'zhaoliu004@gmail.com', 'upload/yonghu_touxiang4.jpg', '2026-06-01 10:00:00', '您的小学名称？', '阳光小学', '0');
INSERT INTO `yonghu` VALUES ('5', '2026-06-01 10:00:00', 'chenqi005', '123456', '陈小刚', '男', '13800138005', 'chenqi005@outlook.com', 'upload/yonghu_touxiang5.jpg', '2026-06-01 10:00:00', '您的爱好？', '运动', '0');
INSERT INTO `yonghu` VALUES ('6', '2026-06-01 10:00:00', 'liuba006', '123456', '刘芳芳', '女', '13800138006', 'liuba006@qq.com', 'upload/yonghu_touxiang6.jpg', '2026-06-01 10:00:00', '您的职业？', '教师', '0');
INSERT INTO `yonghu` VALUES ('7', '2026-06-01 10:00:00', 'sunqi007', '123456', '孙晓东', '男', '13800138007', 'sunqi007@163.com', 'upload/yonghu_touxiang7.jpg', '2026-06-01 10:00:00', '您的梦想？', '环游世界', '0');
INSERT INTO `yonghu` VALUES ('8', '2026-06-01 10:00:00', 'zhouba008', '123456', '周文静', '女', '13800138008', 'zhouba008@126.com', 'upload/yonghu_touxiang8.jpg', '2026-06-01 10:00:00', '您最喜欢的季节？', '春天', '0');
