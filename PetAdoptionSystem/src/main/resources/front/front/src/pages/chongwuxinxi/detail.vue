<template>
	<div class="pet-detail-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" :to="'/index/chongwuxinxi?centerType=' + (centerType?'1':'0')" v-for="(item, index) in breadcrumbItem" :key="index"><a>{{item.name}}</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item3"><a href="javascript:void(0);">详情</a></el-breadcrumb-item>
			</el-breadcrumb>
		</div>

		<!-- 返回按钮 -->
		<div class="back-section">
			<el-button class="back-btn" @click="backClick">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M19 12H5"></path>
					<path d="M12 19l-7-7 7-7"></path>
				</svg>
				返回列表
			</el-button>
		</div>

		<!-- 主要内容区 -->
		<div class="main-content">
			<!-- 宠物信息卡片 -->
			<div class="pet-info-card">
				<div class="pet-gallery">
					<!-- 主图展示 -->
					<div class="main-image" v-if="detailBanner.length">
						<img id="big" :src="swiperBigUrl" class="image" alt="宠物图片" />
					</div>
					<div class="main-image placeholder" v-else>
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
						</svg>
						<p>暂无图片</p>
					</div>

					<!-- 缩略图列表 -->
					<div class="thumbnail-list" v-if="detailBanner.length > 1">
						<div class="thumbnail-item"
							 v-for="(item, index) in detailBanner"
							 :key="index"
							 :class="{ active: swiperBigUrl === (item.substr(0,4)=='http' ? item : baseUrl + item) }"
							 @click="swiperClick3(item)">
							<img v-if="item.substr(0,4)=='http'" :src="item" class="thumbnail" alt="宠物缩略图" />
							<img v-else :src="baseUrl + item" class="thumbnail" alt="宠物缩略图" />
						</div>
					</div>
				</div>

				<!-- 宠物基本信息 -->
				<div class="pet-details">
					<div class="pet-header">
						<h1 class="pet-name">{{detail.chongwumingcheng}}</h1>
						<div class="pet-actions">
							<el-button class="favorite-btn"
									  @click="storeup(1)"
									  v-if="!isStoreup"
									  type="primary"
									  plain>
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
								</svg>
								收藏({{detail.storeupnum}})
							</el-button>
							<el-button class="favorite-btn active"
									  @click="storeup(-1)"
									  v-if="isStoreup"
									  type="primary">
								<svg viewBox="0 0 24 24" fill="currentColor" stroke="currentColor" stroke-width="2">
									<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
								</svg>
								已收藏({{detail.storeupnum}})
							</el-button>
						</div>
					</div>

					<!-- 宠物属性网格 -->
					<div class="pet-attributes">
						<div class="attribute-group">
							<h3 class="group-title">基本信息</h3>
							<div class="attribute-grid">
								<div class="attribute-item">
									<div class="attribute-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
										</svg>
										宠物类型
									</div>
									<div class="attribute-value">{{detail.chongwuleixing || '未填写'}}</div>
								</div>
								<div class="attribute-item">
									<div class="attribute-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<circle cx="12" cy="12" r="10"></circle>
											<line x1="12" y1="8" x2="12" y2="12"></line>
											<line x1="12" y1="16" x2="12.01" y2="16"></line>
										</svg>
										性别
									</div>
									<div class="attribute-value">{{detail.xingbie || '未填写'}}</div>
								</div>
								<div class="attribute-item">
									<div class="attribute-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<rect x="3" y="11" width="18" height="10" rx="2" ry="2"></rect>
											<path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
										</svg>
										年龄
									</div>
									<div class="attribute-value">{{detail.nianling || '未填写'}}</div>
								</div>
								<div class="attribute-item">
									<div class="attribute-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<path d="M22 12h-4l-3 9L9 3l-3 9H2"></path>
										</svg>
										健康状况
									</div>
									<div class="attribute-value">{{detail.jiankangzhuangkuang || '未填写'}}</div>
								</div>
							</div>
						</div>

						<div class="attribute-group">
							<h3 class="group-title">详细特征</h3>
							<div class="attribute-grid">
								<div class="attribute-item">
									<div class="attribute-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<circle cx="12" cy="12" r="3"></circle>
											<path d="M12 1v6m0 6v6m4.22-13.22l4.24 4.24M1.54 9.96l4.24 4.24m12.44 0l4.24 4.24M1.54 14.04l4.24-4.24"></path>
										</svg>
										体型
									</div>
									<div class="attribute-value">{{detail.tixing || '未填写'}}</div>
								</div>
								<div class="attribute-item">
									<div class="attribute-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path>
										</svg>
										毛发
									</div>
									<div class="attribute-value">{{detail.maofa || '未填写'}}</div>
								</div>
								<div class="attribute-item">
									<div class="attribute-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<polyline points="22 12 16 12 14 15 10 15 8 12 2 12"></polyline>
										</svg>
										疫苗
									</div>
									<div class="attribute-value">{{detail.yimiao || '未填写'}}</div>
								</div>
								<div class="attribute-item">
									<div class="attribute-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<path d="M9 11l3 3L22 4"></path>
											<path d="M21 12v7a2 2 0 01-2 2H5a2 2 0 01-2-2V5a2 2 0 012-2h11"></path>
										</svg>
										绝育
									</div>
									<div class="attribute-value">{{detail.jueyu || '未填写'}}</div>
								</div>
							</div>
						</div>

						<div class="attribute-group">
							<h3 class="group-title">其他信息</h3>
							<div class="attribute-grid">
								<div class="attribute-item">
									<div class="attribute-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<circle cx="12" cy="12" r="3"></circle>
											<path d="M12 1v6m0 6v6m4.22-13.22l4.24 4.24M1.54 9.96l4.24 4.24m12.44 0l4.24 4.24M1.54 14.04l4.24-4.24"></path>
										</svg>
										驱虫
									</div>
									<div class="attribute-value">{{detail.quchong || '未填写'}}</div>
								</div>
								<div class="attribute-item">
									<div class="attribute-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
											<polyline points="14,2 14,8 20,8"></polyline>
										</svg>
										宠物习性
									</div>
									<div class="attribute-value">{{detail.chongwuxixing || '未填写'}}</div>
								</div>
								<div class="attribute-item">
									<div class="attribute-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
											<polyline points="22,4 12,14.01 9,11.01"></polyline>
										</svg>
										状态
									</div>
									<div class="attribute-value">
										<span class="status-tag" :class="detail.zhuangtai">{{detail.zhuangtai || '未填写'}}</span>
									</div>
								</div>
								<div class="attribute-item" v-if="detail.lingyangyaoqiu">
									<div class="attribute-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
											<line x1="16" y1="13" x2="8" y2="13"></line>
											<line x1="16" y1="17" x2="8" y2="17"></line>
										</svg>
										领养要求
									</div>
									<div class="attribute-value full-width">{{detail.lingyangyaoqiu}}</div>
								</div>
							</div>
						</div>
					</div>

					<!-- 联系信息 -->
					<div class="contact-info">
						<h3 class="group-title">发布者信息</h3>
						<div class="contact-grid">
							<div class="contact-item">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
									<circle cx="12" cy="7" r="4"></circle>
								</svg>
								<span>{{detail.xingming || '未填写'}}</span>
								<span class="label">（{{detail.zhanghao}}）</span>
							</div>
						</div>
					</div>

					<!-- 审核信息（仅管理员可见） -->
					<div class="audit-info" v-if="centerType">
						<h3 class="group-title">审核信息</h3>
						<div class="audit-grid">
							<div class="audit-item">
								<div class="audit-label">审核状态</div>
								<div class="audit-value">
									<span class="audit-tag" :class="detail.sfsh">
										{{detail.sfsh=='是'?'通过':(detail.sfsh=='否'?'不通过':'待审核')}}
									</span>
								</div>
							</div>
							<div class="audit-item" v-if="detail.shhf">
								<div class="audit-label">审核回复</div>
								<div class="audit-value">{{detail.shhf}}</div>
							</div>
						</div>
					</div>

					<!-- 操作按钮 -->
					<div class="action-buttons">
						<el-button class="action-btn edit"
								  v-if="btnAuth('chongwuxinxi','修改')&&detail.sfsh!='是'&&detail.sfsh!='否'"
								  @click="editClick">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
								<path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
							</svg>
							修改信息
						</el-button>
						<el-button class="action-btn delete"
								  v-if="btnAuth('chongwuxinxi','删除')"
								  @click="delClick">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polyline points="3,6 5,6 21,6"></polyline>
								<path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
							</svg>
							删除信息
						</el-button>
						<el-button class="action-btn adopt"
								  v-if="btnAuth('chongwuxinxi','宠物领养')"
								  @click="onAcross('chongwulingyang','是','','zhuangtai','已经领养了','已领养,待领养'.split(',')[0])"
								  type="primary">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
							</svg>
							申请领养
						</el-button>
						<el-button class="action-btn audit"
								  v-if="btnAuth('chongwuxinxi','审核') && (detail.sfsh=='待审核'||!detail.sfsh)"
								  @click="onSH"
								  type="warning">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
								<polyline points="14,2 14,8 20,8"></polyline>
								<line x1="16" y1="13" x2="8" y2="13"></line>
								<line x1="16" y1="17" x2="8" y2="17"></line>
							</svg>
							审核信息
						</el-button>
					</div>
				</div>
			</div>

			<!-- 评论区 -->
			<div class="comments-section" v-if="tabsNum > 0">
				<el-tabs v-model="activeName" class="comment-tabs">
					<el-tab-pane label="评论" name="second">
						<!-- 评论表单 -->
						<el-form class="comment-form" :model="form" :rules="rules" ref="form">
							<el-form-item label="发表评论" prop="content">
								<editor
									myQuillEditor="content"
									v-model="form.content"
									class="comment-editor"
									action="file/upload">
								</editor>
							</el-form-item>
							<el-form-item class="comment-actions">
								<el-button type="primary" @click="submitForm('form')" class="submit-btn">发表评论</el-button>
								<el-button @click="resetForm('form')" class="reset-btn">重置内容</el-button>
							</el-form-item>
						</el-form>

						<!-- 评论列表 -->
						<div class="comment-list" v-if="infoList.length">
							<div class="comment-item"
								 v-for="item in infoList"
								 :key="item.id"
								 @mouseenter="discussEnter(item.id)"
								 @mouseleave="discussLeave">
								<div class="comment-header">
									<div class="istop" v-if="item.istop">
										<span class="icon">置顶</span>
									</div>
									<div class="user-info">
										<el-image
											:src="item.avatarurl ? baseUrl + item.avatarurl : require('@/assets/touxiang.png')"
											class="user-avatar"
											alt="用户头像">
										</el-image>
										<span class="user-name">{{item.nickname}}</span>
									</div>
								</div>
								<div class="comment-content">
									<div class="ql-snow ql-editor" v-html="item.content"></div>
								</div>
								<div class="comment-footer">
									<span class="comment-time">{{item.addtime}}</span>
									<div class="comment-actions">
										<div v-if="!comcaiChange(item)"
											 class="action-btn zan"
											 :class="comzanChange(item)?'active':''"
											 @click="comzanClick(item)">
											<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
												<path d="M14 9V5a3 3 0 0 0-3-3l-4 9v11h11.28a2 2 0 0 0 2-1.7l1.38-9a2 2 0 0 0-2-2.3zM7 22H4a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2h3"></path>
											</svg>
											<span>{{comzanChange(item)?'已赞':'赞'}} ({{item.thumbsupnum}})</span>
										</div>
										<div v-if="!comzanChange(item)"
											 class="action-btn cai"
											 :class="comcaiChange(item)?'active':''"
											 @click="comcaiClick(item)">
											<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
												<path d="M10 15v4a3 3 0 0 0 3 3l4-9V2H5.72a2 2 0 0 0-2 1.7l-1.38 9a2 2 0 0 0 2 2.3zm7-13h3a2 2 0 0 1 2 2v7a2 2 0 0 1-2 2h-3"></path>
											</svg>
											<span>{{comcaiChange(item)?'已踩':'踩'}} ({{item.crazilynum}})</span>
										</div>
										<el-button class="delete-btn"
												   v-if="showIndex==item.id && userid==item.userid"
												   @click="discussDel(item.id)"
												   type="text"
												   size="small">
											删除
										</el-button>
									</div>
								</div>
								<div class="comment-reply" v-if="item.reply">
									<span class="reply-label">回复：</span>
									<span class="ql-snow ql-editor" v-html="item.reply"></span>
								</div>
							</div>
						</div>

						<!-- 分页 -->
						<el-pagination
							background
							class="comment-pagination"
							:page-size="pageSize"
							prev-text="上一页"
							next-text="下一页"
							:hide-on-single-page="false"
							:layout='["total","prev","pager","next","sizes","jumper"].join()'
							:total="total"
							@current-change="curChange"
							@prev-click="prevClick"
							@next-click="nextClick"
							@size-change="sizeChange">
						</el-pagination>
					</el-tab-pane>
				</el-tabs>
			</div>
		</div>

		<!-- 审核对话框 -->
		<el-dialog title="审核" :visible.sync="sfshVisiable" width="50%" class="audit-dialog">
			<el-form ref="shForm" :model="shForm" label-width="100px">
				<el-form-item label="审核状态">
					<el-select v-model="shForm.sfsh" placeholder="请选择审核状态">
						<el-option label="通过" value="是"></el-option>
						<el-option label="不通过" value="否"></el-option>
						<el-option label="待审核" value="待审核"></el-option>
					</el-select>
				</el-form-item>
				<el-form-item label="审核意见">
					<el-input type="textarea" :rows="4" v-model="shForm.shhf" placeholder="请输入审核意见"></el-input>
				</el-form-item>
			</el-form>
			<div slot="footer" class="dialog-footer">
				<el-button @click="sfshVisiable = false">取消</el-button>
				<el-button type="primary" @click="shHandler">确定</el-button>
			</div>
		</el-dialog>
	</div>
</template>

<script>
	import axios from 'axios'
	export default {
		//数据集合
		data() {
			return {
				tablename: 'chongwuxinxi',
				baseUrl: '',
				breadcrumbItem: [
					{
						name: '宠物信息'
					}
				],
				title: '',
				detailBanner: [],
				userid: Number(localStorage.getItem('frontUserid')),
				id: 0,
				detail: {},
				tabsNum: 1,
				activeName: 'second',
				form: {
					content: '',
					userid: Number(localStorage.getItem('frontUserid')),
					nickname: localStorage.getItem('username'),
					avatarurl: '',
				},
				showIndex: -1,
				infoList: [],
				rules: {
					content: [
						{ required: true, message: '请输入内容', trigger: 'blur' }
					],
				},
				total: 1,
				pageSize: 10,
				totalPage: 1,
				storeupParams: {
					name: '',
					picture: '',
					refid: 0,
					tablename: 'chongwuxinxi',
					userid: Number(localStorage.getItem('frontUserid'))
				},
				isStoreup: false,
				storeupInfo: {},
				buynumber: 1,
				sfshVisiable: false,
				shForm: {
					sfsh: '是',
					shhf: ''
				},
				centerType: false,
				storeupType: false,
				shareUrl: location.href,
				swiperBigUrl: null,
			}
		},
		created() {
			if(this.$route.query.centerType&&this.$route.query.centerType!=0) {
				this.centerType = true
			}
			if(this.$route.query.storeupType&&this.$route.query.storeupType!=0) {
				this.storeupType = true
			}

			this.init();
		},
		mounted() {
		},
		//方法集合
		methods: {
			swiperClick3(src) {
				this.swiperBigUrl = src.substr(0,4)=='http' ? src : this.baseUrl + src
			},
			init() {
				this.id = this.$route.query.id
				this.baseUrl = this.$config.baseUrl;
				this.$http.get(this.tablename + '/detail/'  + this.id, {}).then(res => {
					if (res.data.code == 0) {
						this.detail = res.data.data;
						this.title = this.detail.chongwumingcheng;
						if(this.detail.chongwutupian) {
							this.detailBanner = this.detail.chongwutupian.split(",w").length>1?[this.detail.chongwutupian]:this.detail.chongwutupian.split(',');
						}
						this.$forceUpdate();
						this.getDiscussList(1);
						if(localStorage.getItem('frontToken')){
							this.getStoreupStatus();
						}

					}
					if (this.detailBanner.length) {
						if (this.detailBanner[0].substr(0,4)=='http') {
							this.swiperBigUrl = this.detailBanner[0]
						} else {
							this.swiperBigUrl = this.baseUrl + this.detailBanner[0]
						}
					}
				});
			},
			async onAcross(acrossTable,crossOptAudit,crossOptPay,statusColumnName,tips,statusColumnValue,type=1){
				if(crossOptAudit=='是'&&this.detail.sfsh!='是') {
					this.$message({
						message: "请审核通过后再操作",
						type: "error",
						duration: 1500,
						onClose: () => {
						}
					});
					return
				}
				localStorage.setItem('crossTable',`chongwuxinxi`);
				localStorage.setItem('crossObj', JSON.stringify(this.detail));
				localStorage.setItem('statusColumnName',statusColumnName);
				localStorage.setItem('statusColumnValue',statusColumnValue);
				localStorage.setItem('tips',tips);
				if(statusColumnName!=''&&!statusColumnName.startsWith("[")) {
					var obj = JSON.parse(localStorage.getItem('crossObj'));
					for (var o in obj){
						if(o==statusColumnName && obj[o]==statusColumnValue){
							this.$message({
								type: 'error',
								message: tips,
								duration: 1500
							});
							return
						}
					}
				}
				this.$router.push({path: '/index/' + acrossTable + 'Add', query: {type: 'cross'}});
			},
			onSH() {
				this.sfshVisiable = true;
			},
			shHandler(){
				this.$confirm(`确定操作?`, "提示", {
					confirmButtonText: "确定",
					cancelButtonText: "取消",
					type: "warning"
				}).then(() => {
					this.detail.sfsh = this.shForm.sfsh;
					this.detail.shhf = this.shForm.shhf;
					this.$http.post(`${this.tablename}/update`, this.detail).then(res => {
						if (res.data.code == 0) {
							this.sfshVisiable = false;
							this.$message({
								message: "操作成功",
								type: "success",
								duration: 1500,
							});
						}
					});
				});
			},
			storeup(type) {
				if (type == 1 && !this.isStoreup) {
					this.storeupParams.name = this.title;
					this.storeupParams.picture = this.detailBanner[0];
					this.storeupParams.refid = this.detail.id;
					this.storeupParams.type = String(type);
					this.$http.post('storeup/add', this.storeupParams).then(res => {
						if (res.data.code == 0) {
							this.isStoreup = true;
							this.detail.storeupnum++
							this.$http.post('chongwuxinxi/update', this.detail).then(res => {});
							this.$message({
								type: 'success',
								message: '收藏成功!',
								duration: 1500,
							});
						}
					});
				}
				if (type == -1 && this.isStoreup) {
					this.$http.get('storeup/list', {params: {page: 1, limit: 1, type: '1', refid: this.detail.id, tablename: 'chongwuxinxi', userid: Number(localStorage.getItem('frontUserid'))}}).then(res => {
						if (res.data.code == 0 && res.data.data.list.length > 0) {
							this.isStoreup = true;
							this.$http.post('storeup/delete', [res.data.data.list[0].id]).then(res => {
								if (res.data.code == 0) {
									this.isStoreup = false;
									this.detail.storeupnum--
									this.$http.post('chongwuxinxi/update', this.detail).then(res2 => {});
									this.$message({
										type: 'success',
										message: '取消成功!',
										duration: 1500,
									});
								}
							});
						}
					});
				}
			},
			getStoreupStatus(){
				this.$http.get('storeup/list', {params: {page: 1, limit: 1, type: '1', refid: this.detail.id, tablename: 'chongwuxinxi', userid: Number(localStorage.getItem('frontUserid'))}}).then(res => {
					if (res.data.code == 0 && res.data.data.list.length > 0) {
						this.isStoreup = true;
						this.storeupInfo = res.data.data.list[0];
					}
				});
			},
			addDiscussNum(type){
				this.$http.post(`${this.tablename}/update`, {id: this.detail.id, discussnum: (this.detail.discussnum||0) + type}).then(res => {
					if(res.data.code==0){
						this.detail.discussnum = (this.detail.discussnum||0) + type;
					}
				})
			},
			backClick() {
				let params = {}
				if(this.centerType){
					params.centerType = 1
				}
				this.$router.push({path: '/index/chongwuxinxi', query: params});
			},
			// 下载
			download(file ){
				if(!file) {
					this.$message({
						type: 'error',
						message: '文件不存在',
						duration: 1500,
					});
					return;
				}
				let arr = file.replace(new RegExp('upload/', "g"), "")
				axios.get(this.baseUrl + '/file/download?fileName=' + arr, {
					headers: {
						token: localStorage.getItem("frontToken")
					},
					responseType: "blob"
				}).then(({
					data
				}) => {
					const binaryData = [];
					binaryData.push(data);
					const objectUrl = window.URL.createObjectURL(new Blob(binaryData, {
						type: 'application/pdf;chartset=UTF-8'
					}))
					const a = document.createElement('a')
					a.href = objectUrl
					a.download = arr
					// a.click()
					// 下面这个写法兼容火狐
					a.dispatchEvent(new MouseEvent('click', {
						bubbles: true,
						cancelable: true,
						view: window
					}))
					window.URL.revokeObjectURL(data)
				},err=>{
					axios.get((location.href.split(this.$config.name).length>1 ? location.href.split(this.$config.name)[0] :'') + this.$config.name + '/file/download?fileName=' + arr, {
						headers: {
							token: localStorage.getItem("frontToken")
						},
						responseType: "blob"
					}).then(({
						data
					}) => {
						const binaryData = [];
						binaryData.push(data);
						const objectUrl = window.URL.createObjectURL(new Blob(binaryData, {
							type: 'application/pdf;chartset=UTF-8'
						}))
						const a = document.createElement('a')
						a.href = objectUrl
						a.download = arr
						// a.click()
						// 下面这个写法兼容火狐
						a.dispatchEvent(new MouseEvent('click', {
							bubbles: true,
							cancelable: true,
							view: window
						}))
						window.URL.revokeObjectURL(data)
					})
				})
			},
			getDiscussList(page) {
				this.$http.get('discusschongwuxinxi/list', {params: {page, limit: this.pageSize, refid: this.detail.id,sort: 'istop',order: 'desc'}}).then(res => {
					if (res.data.code == 0) {
						this.infoList = res.data.data.list;
						this.total = res.data.data.total;
						this.pageSize = Number(res.data.data.pageSize);
						this.totalPage = res.data.data.totalPage;
					}
				});
			},
			comzanChange(row){
				if(row.tuserids){
					let arr = row.tuserids.split(',')
					for(let x in arr){
						if(arr[x] == this.userid){
							return true
						}
					}
				}
				return false
			},
			comzanClick(row){
				if(!this.userid){
					return false
				}
				if(!this.comzanChange(row)){
					row.thumbsupnum++
					if(row.tuserids){
						row.tuserids = row.tuserids + ',' + this.userid
					}else {
						row.tuserids = String(this.userid)
					}
					this.$http.post('discusschongwuxinxi/update',row).then(rs=>{
						this.$message.success('点赞成功')
					})
				}else {
					row.thumbsupnum--
					let arr = row.tuserids.split(',')
					for(let x in arr){
						if(arr[x] == this.userid){
							arr.splice(x,1)
						}
					}
					row.tuserids = arr.join(',')
					this.$http.post('discusschongwuxinxi/update',row).then(rs=>{
						this.$message.success('取消成功')
					})
				}
			},
			comcaiChange(row){
				if(row.cuserids){
					let arr = row.cuserids.split(',')
					for(let x in arr){
						if(arr[x] == this.userid){
							return true
						}
					}
				}
				return false
			},
			comcaiClick(row){
				if(!this.userid){
					return false
				}
				if(!this.comcaiChange(row)){
					row.crazilynum++
					if(row.cuserids){
						row.cuserids = row.cuserids + ',' + this.userid
					}else {
						row.cuserids = String(this.userid)
					}
					this.$http.post('discusschongwuxinxi/update',row).then(rs=>{
						this.$message.success('点踩成功')
					})
				}else {
					row.crazilynum--
					let arr = row.cuserids.split(',')
					for(let x in arr){
						if(arr[x] == this.userid){
							arr.splice(x,1)
						}
					}
					row.cuserids = arr.join(',')
					this.$http.post('discusschongwuxinxi/update',row).then(rs=>{
						this.$message.success('取消成功')
					})
				}
			},
			discussEnter(index){
				this.showIndex = index
			},
			discussLeave(){
				this.showIndex = -1
			},
			discussDel(id){
				this.$confirm('是否删除此评论？').then(_ => {
					this.$http.post('discusschongwuxinxi/delete',[id]).then(res=>{
						if(res.data&&res.data.code==0){
							this.addDiscussNum(1)
							this.$message({
								type: 'success',
								message: '删除成功!',
								duration: 1500,
								onClose: () => {
									this.getDiscussList(1);
								}
							});
						}
					})
				}).catch(_ => {});
			},
			submitForm(formName) {
				this.$refs[formName].validate((valid) => {
					if (valid) {
						this.form.refid = this.detail.id;
						this.form.avatarurl = localStorage.getItem('frontHeadportrait')?localStorage.getItem('frontHeadportrait'):'';
						this.$http.post('discusschongwuxinxi/add', this.form).then(rs2 => {
							if (rs2.data.code == 0) {
								this.form.content = '';
								this.addDiscussNum(2)
								this.getDiscussList(1);
								this.$message({
									type: 'success',
									message: '评论成功!',
									duration: 1500,
								});
							}
						});
					} else {
						return false;
					}
				});
			},
			resetForm(formName) {
				this.$refs[formName].resetFields();
			},
			curChange(page) {
				this.getDiscussList(page);
			},
			prevClick(page) {
				this.getDiscussList(page);
			},
			sizeChange(size){
				this.pageSize = size;
				this.getDiscussList(1);
			},
			nextClick(page) {
				this.getDiscussList(page);
			},
			btnAuth(tableName,key){
				if(this.centerType){
					return this.isBackAuth(tableName,key)
				}else{
					return this.isAuth(tableName,key)
				}
			},
			// 修改
			editClick(){
				this.$router.push(`/index/chongwuxinxiAdd?type=edit&&id=${this.detail.id}`);
			},
			// 删除
			async delClick(){
				await this.$confirm('是否删除此宠物信息？') .then(_ => {
					this.$http.post('chongwuxinxi/delete', [this.detail.id]).then(async res => {
						if (res.data.code == 0) {
							this.$http.get('storeup/list',{params:{
								page: 1,
								limit: 100,
								refid: this.detail.id,
								tablename: 'chongwuxinxi',
							}}).then(async obj=>{
								if(obj.data&&obj.data.code==0){
									let arr = []
									for(let x in obj.data.data.list){
										arr.push(obj.data.data.list[x].id)
									}
									if(arr.length){
										await this.$http.post('storeup/delete',arr).then(()=>{})
									}
									this.$message({
										type: 'success',
										message: '删除成功!',
										duration: 1500,
										onClose: () => {
											history.back()
										}
									});
								}
							})
						}
					});
				}).catch(_ => {});
			},
		},
		components: {
		}
	}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	// 全局变量
	$primary-color: #FF8C42;
	$primary-light: #FFB366;
	$primary-dark: #E67E22;
	$white: #FFFFFF;
	$gray-light: #F5F5F5;
	$gray-bg: #FAFAFA;
	$gray-text: #666666;
	$gray-border: #E0E0E0;
	$shadow: 0 2px 12px rgba(0,0,0,0.08);
	$shadow-hover: 0 8px 24px rgba(255, 140, 66, 0.15);
	$border-radius: 12px;
	$success-color: #67C23A;
	$danger-color: #F56C6C;
	$warning-color: #E6A23C;

	// Element UI 按钮样式覆盖
	:deep(.el-button--primary) {
		background-color: $primary-color !important;
		border-color: $primary-color !important;

		&:hover,
		&:focus,
		&:active {
			background-color: $primary-dark !important;
			border-color: $primary-dark !important;
		}

		&.is-active,
		&:active:focus {
			background-color: $primary-dark !important;
			border-color: $primary-dark !important;
		}
	}

	.pet-detail-container {
		max-width: 1400px;
		margin: 0 auto;
		padding: 20px;
		background: $gray-bg;
		min-height: 100vh;

		// 面包屑导航
		.breadcrumb-section {
			margin-bottom: 20px;

			.custom-breadcrumb {
				.item1, .item2, .item3 {
					a {
						color: $gray-text;
						text-decoration: none;
						transition: color 0.3s;

						&:hover {
							color: $primary-color;
						}
					}
				}
			}
		}

		// 返回按钮
		.back-section {
			margin-bottom: 20px;

			.back-btn {
				display: inline-flex;
				align-items: center;
				gap: 6px;
				background: $white;
				color: $gray-text;
				border: 1px solid $gray-border;
				padding: 8px 16px;
				border-radius: 6px;
				font-size: 14px;
				transition: all 0.3s;

				svg {
					width: 16px;
					height: 16px;
				}

				&:hover {
					color: $primary-color;
					border-color: $primary-color;
				}
			}
		}

		// 主要内容区
		.main-content {
			// 宠物信息卡片
			.pet-info-card {
				background: $white;
				border-radius: $border-radius;
				padding: 30px;
				margin-bottom: 30px;
				box-shadow: $shadow;
				display: grid;
				grid-template-columns: 500px 1fr;
				gap: 40px;

				// 图片展示区
				.pet-gallery {
					.main-image {
						height: 400px;
						border-radius: $border-radius;
						overflow: hidden;
						background: $gray-light;
						margin-bottom: 16px;

						img {
							width: 100%;
							height: 100%;
							object-fit: cover;
						}

						&.placeholder {
							display: flex;
							flex-direction: column;
							align-items: center;
							justify-content: center;
							color: $gray-text;

							svg {
								width: 64px;
								height: 64px;
								margin-bottom: 16px;
								opacity: 0.5;
							}

							p {
								margin: 0;
								font-size: 16px;
							}
						}
					}

					.thumbnail-list {
						display: flex;
						gap: 12px;
						overflow-x: auto;
						padding-bottom: 8px;

						.thumbnail-item {
							flex-shrink: 0;
							width: 80px;
							height: 80px;
							border-radius: 8px;
							overflow: hidden;
							cursor: pointer;
							opacity: 0.6;
							transition: all 0.3s;
							border: 2px solid transparent;

							&.active {
								opacity: 1;
								border-color: $primary-color;
							}

							&:hover {
								opacity: 1;
							}

							img {
								width: 100%;
								height: 100%;
								object-fit: cover;
							}
						}
					}
				}

				// 宠物详情区
				.pet-details {
					.pet-header {
						display: flex;
						justify-content: space-between;
						align-items: flex-start;
						margin-bottom: 30px;

						.pet-name {
							font-size: 32px;
							font-weight: 700;
							color: #333;
							margin: 0;
							line-height: 1.2;
						}

						.favorite-btn {
							display: inline-flex;
							align-items: center;
							gap: 6px;
							border-radius: 8px;
							font-size: 14px;
							padding: 10px 20px;

							svg {
								width: 18px;
								height: 18px;
							}

							&.active {
								background-color: $primary-color;
								border-color: $primary-color;
								color: $white;
							}
						}
					}

					// 属性组
					.pet-attributes {
						margin-bottom: 30px;

						.attribute-group {
							margin-bottom: 24px;

							.group-title {
								font-size: 18px;
								font-weight: 600;
								color: #333;
								margin: 0 0 16px 0;
								padding-bottom: 8px;
								border-bottom: 2px solid $primary-light;
								display: inline-block;
							}

							.attribute-grid {
								display: grid;
								grid-template-columns: repeat(2, 1fr);
								gap: 16px;

								.attribute-item {
									display: flex;
									align-items: flex-start;
									gap: 12px;
									padding: 12px;
									background: $gray-light;
									border-radius: 8px;

									&.full-width {
										grid-column: 1 / -1;
									}

									.attribute-label {
										display: flex;
										align-items: center;
										gap: 6px;
										font-size: 14px;
										font-weight: 500;
										color: $gray-text;
										white-space: nowrap;
										flex-shrink: 0;

										svg {
											width: 16px;
											height: 16px;
										}
									}

									.attribute-value {
										font-size: 14px;
										color: #333;
										line-height: 1.5;
										flex: 1;

										.status-tag {
											display: inline-block;
											padding: 4px 12px;
											border-radius: 20px;
											font-size: 12px;
											font-weight: 600;

											&.待领养 {
												background: rgba(255, 140, 66, 0.1);
												color: $primary-color;
											}

											&.已领养 {
												background: rgba(103, 194, 58, 0.1);
												color: $success-color;
											}
										}
									}
								}
							}
						}
					}

					// 联系信息
					.contact-info {
						margin-bottom: 30px;

						.contact-grid {
							display: flex;
							gap: 16px;

							.contact-item {
								display: flex;
								align-items: center;
								gap: 8px;
								padding: 12px 16px;
								background: $gray-light;
								border-radius: 8px;

								svg {
									width: 20px;
									height: 20px;
									color: $primary-color;
								}

								span {
									font-size: 14px;
									color: #333;
								}

								.label {
									color: $gray-text;
								}
							}
						}
					}

					// 审核信息
					.audit-info {
						margin-bottom: 30px;

						.audit-grid {
							display: flex;
							flex-direction: column;
							gap: 16px;

							.audit-item {
								display: flex;
								align-items: center;
								gap: 16px;

								.audit-label {
									font-size: 14px;
									font-weight: 500;
									color: $gray-text;
									white-space: nowrap;
								}

								.audit-value {
									.audit-tag {
										display: inline-block;
										padding: 4px 12px;
										border-radius: 20px;
										font-size: 12px;
										font-weight: 600;

										&.是 {
											background: rgba(103, 194, 58, 0.1);
											color: $success-color;
										}

										&.否 {
											background: rgba(245, 108, 108, 0.1);
											color: $danger-color;
										}

										&.待审核 {
											background: rgba(230, 162, 60, 0.1);
											color: $warning-color;
										}
									}
								}
							}
						}
					}

					// 操作按钮
					.action-buttons {
						display: flex;
						gap: 16px;
						flex-wrap: wrap;

						.action-btn {
							display: inline-flex;
							align-items: center;
							gap: 6px;
							padding: 10px 24px;
							border-radius: 8px;
							font-size: 14px;
							font-weight: 500;
							transition: all 0.3s;

							svg {
								width: 16px;
								height: 16px;
							}

							&.edit {
								background: $white;
								color: $gray-text;
								border: 1px solid $gray-border;

								&:hover {
									color: $primary-color;
									border-color: $primary-color;
								}
							}

							&.delete {
								background: $white;
								color: $danger-color;
								border: 1px solid $danger-color;

								&:hover {
									background: $danger-color;
									color: $white;
								}
							}

							&.adopt {
								background: $primary-color;
								border-color: $primary-color;
								color: $white;

								&:hover {
									background: $primary-dark;
									border-color: $primary-dark;
								}
							}

							&.audit {
								background: $warning-color;
								border-color: $warning-color;
								color: $white;

								&:hover {
									background: #CF9236;
									border-color: #CF9236;
								}
							}
						}
					}
				}
			}

			// 评论区
			.comments-section {
				background: $white;
				border-radius: $border-radius;
				padding: 30px;
				box-shadow: $shadow;

				.comment-tabs {
					:deep(.el-tabs__header) {
						margin-bottom: 20px;
					}

					// 评论表单
					.comment-form {
						margin-bottom: 30px;
						padding-bottom: 30px;
						border-bottom: 1px solid $gray-light;

						:deep(.comment-editor) {
							min-height: 120px;
						}

						.comment-actions {
							margin-top: 16px;
							text-align: right;

							.submit-btn {
								background: $primary-color;
								border-color: $primary-color;

								&:hover {
									background: $primary-dark;
									border-color: $primary-dark;
								}
							}

							.reset-btn {
								margin-left: 12px;
							}
						}
					}

					// 评论列表
					.comment-list {
						.comment-item {
							padding: 20px 0;
							border-bottom: 1px solid $gray-light;

							&:last-child {
								border-bottom: none;
							}

							.comment-header {
								display: flex;
								justify-content: space-between;
								align-items: center;
								margin-bottom: 12px;

								.istop {
									.icon {
										display: inline-block;
										padding: 2px 8px;
										background: $warning-color;
										color: $white;
										font-size: 12px;
										border-radius: 4px;
									}
								}

								.user-info {
									display: flex;
									align-items: center;
									gap: 12px;

									.user-avatar {
										width: 40px;
										height: 40px;
										border-radius: 50%;
									}

									.user-name {
										font-size: 14px;
										font-weight: 500;
										color: #333;
									}
								}
							}

							.comment-content {
								margin-bottom: 12px;

								:deep(.ql-editor) {
									padding: 12px;
									background: $gray-light;
									border-radius: 8px;
									font-size: 14px;
									line-height: 1.6;
								}
							}

							.comment-footer {
								display: flex;
								justify-content: space-between;
								align-items: center;

								.comment-time {
									font-size: 12px;
									color: $gray-text;
								}

								.comment-actions {
									display: flex;
									gap: 16px;

									.action-btn {
										display: flex;
										align-items: center;
										gap: 4px;
										cursor: pointer;
										font-size: 12px;
										color: $gray-text;
										transition: color 0.3s;

										svg {
											width: 14px;
											height: 14px;
										}

										&:hover {
											color: $primary-color;
										}

										&.active {
											color: $primary-color;
										}

										&.zan.active {
											color: $success-color;
										}

										&.cai.active {
											color: $danger-color;
										}
									}

									.delete-btn {
										font-size: 12px;
									}
								}
							}

							.comment-reply {
								margin-top: 12px;
								padding: 12px;
								background: $gray-light;
								border-radius: 8px;

								.reply-label {
									font-weight: 500;
									color: $gray-text;
								}

								:deep(.ql-editor) {
									padding: 0;
									background: transparent;
								}
							}
						}
					}

					// 分页
					:deep(.comment-pagination) {
						text-align: center;
						margin-top: 30px;

						.el-pager li {
							&.active {
								background-color: $primary-color;
								color: $white;
							}

							&:hover {
								color: $primary-color;
							}
						}

						.btn-prev,
						.btn-next {
							&:hover {
								color: $primary-color;
							}
						}
					}
				}
			}
		}
	}

	// 审核对话框
	:deep(.audit-dialog) {
		.el-dialog__header {
			background: $primary-color;
			color: $white;
			padding: 20px 24px;

			.el-dialog__title {
				color: $white;
			}

			.el-dialog__headerbtn {
				.el-dialog__close {
					color: $white;
				}
			}
		}
	}

	// 响应式设计
	@media (max-width: 1200px) {
		.pet-detail-container .main-content .pet-info-card {
			grid-template-columns: 400px 1fr;
			gap: 30px;
		}
	}

	@media (max-width: 992px) {
		.pet-detail-container .main-content .pet-info-card {
			grid-template-columns: 1fr;
			gap: 30px;

			.pet-gallery {
				.main-image {
					height: 300px;
				}
			}
		}
	}

	@media (max-width: 768px) {
		.pet-detail-container {
			padding: 10px;

			.main-content {
				.pet-info-card {
					padding: 20px;

					.pet-details {
						.pet-header {
							flex-direction: column;
							gap: 16px;

							.pet-name {
								font-size: 24px;
							}
						}

						.pet-attributes .attribute-group .attribute-grid {
							grid-template-columns: 1fr;
						}

						.action-buttons {
							.action-btn {
								width: 100%;
								justify-content: center;
							}
						}
					}
				}

				.comments-section {
					padding: 20px;
				}
			}
		}
	}
</style>