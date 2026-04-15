<template>
	<div class="forum-detail-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" to="/index/forum"><a>领养交流区</a></el-breadcrumb-item>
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
				返回
			</el-button>
		</div>

		<!-- 主要内容区 -->
		<div class="main-content">
			<!-- 轮播图 -->
			<div class="carousel-section" v-if="detailBanner.length">
				<el-carousel
					class="forum-carousel"
					trigger="click"
					indicator-position="inside"
					arrow="always"
					type="default"
					direction="horizontal"
					height="400px"
					:autoplay="false"
					:interval="3000"
					:loop="true">
					<el-carousel-item v-for="(item, index) in detailBanner" :key="index">
						<img :preview-src-list="[item.substr(0,4)=='http' ? item : baseUrl + item]"
							 :src="item.substr(0,4)=='http' ? item : baseUrl + item"
							 class="carousel-image"
							 :alt="`图片${index + 1}`" />
					</el-carousel-item>
				</el-carousel>
			</div>

			<!-- 帖子详情 -->
			<div class="detail-section">
				<div class="post-card">
					<!-- 标题区域 -->
					<div class="post-header">
						<h1 class="post-title">{{detail.title}}</h1>
						<div class="post-meta">
							<div class="meta-item time">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<circle cx="12" cy="12" r="10"></circle>
									<polyline points="12 6 12 12 16 14"></polyline>
								</svg>
								<span>{{detail.addtime ? detail.addtime.split(' ')[0] : ''}}</span>
							</div>
							<div class="meta-item author">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
									<circle cx="12" cy="7" r="4"></circle>
								</svg>
								<span>{{detail.isanon==1&&detail.userid!=userid?'匿名':detail.username}}</span>
							</div>
						</div>
					</div>

					<!-- 操作按钮 -->
					<div class="post-actions">
						<div class="action-btn like-btn" @click="zanClick" :class="{ active: zanType }">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M14 9V5a3 3 0 0 0-3-3l-4 9v11h11.28a2 2 0 0 0 2-1.7l1.38-9a2 2 0 0 0-2-2.3zM7 22H4a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2h3"></path>
							</svg>
							<span>{{zanType?'取消点赞':'点赞'}}({{allZan}})</span>
						</div>
						<div class="action-btn collect-btn" @click="collectClick" :class="{ active: collectType }">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
							</svg>
							<span>{{collectType?'取消收藏':'收藏'}}({{allCollect}})</span>
						</div>
					</div>

					<!-- 内容 -->
					<div class="post-content ql-snow ql-editor" v-html="detail.content"></div>

					<!-- 举报按钮 -->
					<div class="report-btn" title="举报" @click="reportClick">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path>
							<line x1="12" y1="8" x2="12" y2="12"></line>
							<line x1="12" y1="16" x2="12.01" y2="16"></line>
						</svg>
					</div>
				</div>

				<!-- 评论区 -->
				<div class="comment-section">
					<div class="comment-header">
						<h3 class="comment-title">评论列表</h3>
						<el-button class="add-comment-btn" type="primary" @click="addComment">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
							</svg>
							发表评论
						</el-button>
					</div>

					<div class="comment-list">
						<template v-if="commentList && commentList.length">
							<div class="comment-item" v-for="item in commentList" :key="item.id" @mouseenter="commentEnter(item.id)" @mouseleave="commentLeave">
								<!-- 一级评论 -->
								<div class="comment-wrapper">
									<div class="comment-avatar">
										<img v-if="item.avatarurl" :src="baseUrl + item.avatarurl" :alt="item.username">
										<img v-else :src="require('@/assets/touxiang.png')" alt="默认头像">
									</div>
									<div class="comment-body">
										<div class="comment-user">{{item.username}}</div>
										<div class="comment-content ql-snow ql-editor" v-html="item.content"></div>
										<div class="comment-actions" v-if="showIndex==item.id">
											<el-button class="reply-btn" size="mini" @click.stop="replyClick(item.id)">回复</el-button>
											<el-button class="delete-btn" size="mini" type="danger" v-if="userid==item.userid" @click.stop="commentDel(item.id)">删除</el-button>
										</div>
									</div>
								</div>

								<!-- 二级评论 -->
								<div v-if="item.childs && item.childs.length" class="replies">
									<div class="reply-item" v-for="reply in item.childs" :key="reply.id" @mouseenter="commentEnter1(reply.id)" @mouseleave="commentLeave1">
										<div class="comment-wrapper">
											<div class="comment-avatar">
												<img v-if="reply.avatarurl" :src="baseUrl + reply.avatarurl" :alt="reply.username">
												<img v-else :src="require('@/assets/touxiang.png')" alt="默认头像">
											</div>
											<div class="comment-body">
												<div class="comment-user">{{reply.username}}</div>
												<div class="comment-content ql-snow ql-editor" v-html="reply.content"></div>
												<div class="comment-actions" v-if="showIndex==item.id && showIndex1 == reply.id">
													<el-button class="delete-btn" size="mini" type="danger" v-if="userid==reply.userid" @click.stop="commentDel(reply.id)">删除</el-button>
												</div>
											</div>
										</div>
									</div>
								</div>
							</div>
						</template>
						<div v-else class="no-comments">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
							</svg>
							<p>暂无评论，快来抢沙发吧！</p>
						</div>
					</div>
				</div>
			</div>
		</div>

		<!-- 添加评论对话框 -->
		<el-dialog title="发表评论" :visible.sync="dialogFormVisible" width="600px" class="comment-dialog">
			<el-form :model="form" :rules="rules" ref="form" label-width="60px">
				<el-form-item label="评论" prop="content">
					<editor
						myQuillEditor="content"
						style="width: 100%"
						v-model="form.content"
						class="editor"
						action="file/upload">
					</editor>
				</el-form-item>
			</el-form>
			<div slot="footer" class="dialog-footer">
				<el-button @click="dialogFormVisible = false">取 消</el-button>
				<el-button type="primary" @click="addForum('form')">确 定</el-button>
			</div>
		</el-dialog>

		<!-- 举报对话框 -->
		<el-dialog title="领养交流区举报" :visible.sync="reportVisible" width="500px">
			<el-form :model="reportForm" :rules="reportRules" ref="reportForm">
				<el-form-item label="举报原因" label-width="100px" prop="reason">
					<el-input type="textarea" v-model="reportForm.reason" :rows="4" placeholder="请输入举报原因"></el-input>
				</el-form-item>
				<el-form-item label="图片补充" label-width="100px">
					<file-upload
						tip="点击上传图片补充"
						action="file/upload"
						:limit="3"
						:multiple="true"
						:fileUrls="reportForm.picture?reportForm.picture:''"
						@change="pictureUploadChange">
					</file-upload>
				</el-form-item>
			</el-form>
			<div slot="footer" class="dialog-footer">
				<el-button @click="reportVisible = false">取 消</el-button>
				<el-button type="primary" @click="reportSave('reportForm')">确 定</el-button>
			</div>
		</el-dialog>
	</div>
</template>

<script>
	import Swiper from "swiper";
	export default {
		//数据集合
		data() {
			return {
				baseUrl: '',
				id: '',
				detail: {},
				commentList: [],
				dialogFormVisible: false,
				detailBanner: [],
				form: {
					content: '',
					parentid: '',
					userid: Number(localStorage.getItem('frontUserid')),
					username: localStorage.getItem('username'),
					avatarurl: '',
				},
				userid: Number(localStorage.getItem('frontUserid')),
				editorOption: {
					modules: {
						toolbar: [
							["bold", "italic", "underline", "strike"],
							["blockquote", "code-block"],
							[{ header: 1 }, { header: 2 }],
							[{ list: "ordered" }, { list: "bullet" }],
							[{ script: "sub" }, { script: "super" }],
							[{ indent: "-1" }, { indent: "+1" }],
							[{ direction: "rtl" }],
							[{ size: ["small", false, "large", "huge"] }],
							[{ header: [1, 2, 3, 4, 5, 6, false] }],
							[{ color: [] }, { background: [] }],
							[{ font: [] }],
							[{ align: [] }],
							["clean"],
							["image", "video"]
						]
					}
				},
				rules: {
					content: [
						{ required: true, message: '请输入评论', trigger: 'blur' }
					]
				},
				zanType:false,
				zanForm:{},
				collectType: false,
				collectForm:{},
				allCollect: 0,
				showIndex: -1,
				showIndex1: -1,
				allZan: 0,
				reportVisible: false,
				reportForm: {
					forumid: '',
					title: '',
					userid: Number(localStorage.getItem('frontUserid')),
					username: localStorage.getItem('username'),
					reporteduserid: '',
					reportedusername: '',
					reason: '',
					picture: '',
					handleadvise: '',
					status: '处理中',
					reporttype: '主题帖举报'
				},
				reportRules: {
					reason: [
						{ required: true, message: '请输入举报理由', trigger: 'blur' }
					]
				}
			}
		},
		created() {
			this.baseUrl = this.$config.baseUrl;
			this.id = this.$route.query.id
			this.getDetail()
		},
		mounted() {
		},
		//方法集合
		methods: {
			reportClick(){
				this.reportForm.forumid = this.detail.id
				this.reportForm.title = this.detail.title
				this.reportForm.reporteduserid = this.detail.userid
				this.reportForm.reportedusername = this.detail.username
				this.reportForm.reason = ''
				this.reportForm.picture = ''
				this.reportVisible = true
			},
			pictureUploadChange(fileUrls) {
				this.reportForm.picture = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
			},
			reportSave(formName){
				this.$refs[formName].validate((valid) => {
					if (valid) {
						this.$http.post('forumreport/add', this.reportForm).then(res => {
							if (res.data.code == 0) {
								this.$message({
									type: 'success',
									message: '提交成功!',
									duration: 1500,
									onClose: () => {
										this.reportVisible = false;
									}
								});
							}
						});
					} else {
						return false;
					}
				});
			},
			// 返回按钮
			backClick(){
				history.back()
			},
			onEditorReady(editor) {
				editor.root.setAttribute('data-placeholder', "请输入内容...");
			},
			getDetail() {
				this.$http.get(`forum/list/${this.id}`).then(res => {
					if (res.data.code == 0) {
						this.detailBanner = res.data.data.cover ? res.data.data.cover.split(",") : [];
						res.data.data.content = res.data.data.content.replace(/img src/gi,"img style=\"width:100%;\" src");
						this.detail = res.data.data
						this.commentList = res.data.data.childs;
						this.getZan()
						this.getAllZan()
						this.getCollect()
						this.getAllCollect()
					}
				});
			},
			getZan() {
				this.$http.get('storeup/list', {
					params: {
						page: 1,
						limit: 1,
						type: '21',
						userid: Number(localStorage.getItem('frontUserid')),
						tablename: 'forum',
						refid: this.id
					}
				}).then(res=>{
					if(res.data&&res.data.code==0){
						if(res.data.data.list.length){
							this.zanType = true
							this.zanForm = res.data.data.list[0]
						}else{
							this.zanType = false
						}
					}
				})
			},
			getCollect() {
				this.$http.get('storeup/list', {
					params: {
						page: 1,
						limit: 1,
						type: '1',
						userid: Number(localStorage.getItem('frontUserid')),
						tablename: 'forum',
						refid: this.id
					}
				}).then(res=>{
					if(res.data&&res.data.code==0){
						if(res.data.data.list.length){
							this.collectType = true
							this.collectForm = res.data.data.list[0]
						}else{
							this.collectType = false
						}
					}
				})
			},
			getAllZan() {
				this.$http.get('storeup/list', {
					params: {
						page: 1,
						type: '21',
						tablename: 'forum',
						refid: this.id
					}
				}).then(res => {
					if (res.data && res.data.code == 0) {
						this.allZan = Number(res.data.data.total)
					}
				})
			},
			getAllCollect() {
				this.$http.get('storeup/list', {
					params: {
						page: 1,
						type: '1',
						tablename: 'forum',
						refid: this.id
					}
				}).then(res => {
					if (res.data && res.data.code == 0) {
						this.allCollect = Number(res.data.data.total)
					}
				})
			},
			zanClick() {
				if(this.zanType){
					this.$http.post('storeup/delete', [this.zanForm.id]).then(res => {
						if (res.data && res.data.code == 0) {
							this.$message.success('取消成功')
							this.getZan()
							this.getAllZan()
						}
					})
				}else{
					let data = {
						name: this.detail.title,
						picture: this.detailBanner[0],
						refid: this.detail.id,
						type: '21',
						tablename: 'forum',
						userid: Number(localStorage.getItem('frontUserid'))
					}
					this.$http.post('storeup/add', data).then(res => {
						if (res.data && res.data.code == 0) {
							this.$message.success('点赞成功')
							this.getZan()
							this.getAllZan()
						}
					})
				}
			},
			collectClick() {
				if(this.collectType){
					this.$http.post('storeup/delete', [this.collectForm.id]).then(res => {
						if (res.data && res.data.code == 0) {
							this.$message.success('取消成功')
							this.getCollect()
							this.getAllCollect()
						}
					})
				}else{
					let data = {
						name: this.detail.title,
						picture: this.detailBanner[0],
						refid: this.detail.id,
						type: '1',
						tablename: 'forum',
						userid: Number(localStorage.getItem('frontUserid'))
					}
					this.$http.post('storeup/add', data).then(res => {
						if (res.data && res.data.code == 0) {
							this.$message.success('收藏成功')
							this.getCollect()
							this.getAllCollect()
						}
					})
				}
			},
			// 新增评论
			addComment(){
				this.form.parentid = this.detail.id
				this.dialogFormVisible = true
			},
			// 鼠标移入
			commentEnter(index){
				this.showIndex = index
			},
			// 鼠标移出
			commentLeave(){
				this.showIndex = -1
			},
			// 二级评论鼠标移入
			commentEnter1(index){
				this.showIndex1 = index
			},
			// 二级评论鼠标移出
			commentLeave1(){
				this.showIndex1 = -1
			},
			// 删除评论
			commentDel(id){
				this.$confirm('是否删除此评论？')
				  .then(_ => {
					this.$http.post('forum/delete',[id]).then(res=>{
					  if(res.data&&res.data.code==0){
						  this.$message({
							type: 'success',
							message: '删除成功!',
							duration: 1500,
							onClose: () => {
								this.getDetail();
							}
						  });
					  }
				  })
			  }).catch(_ => {});
			},
			// 回复评论
			replyClick(id){
				this.form.parentid = id
				this.dialogFormVisible = true
			},
			addForum(formName) {
				this.$refs[formName].validate((valid) => {
					if (valid) {
						this.form.avatarurl = localStorage.getItem('frontHeadportrait')?localStorage.getItem('frontHeadportrait'):'';
						this.$http.post('forum/add', this.form).then(res => {
							if (res.data.code == 0) {
								this.$message({
									type: 'success',
									message: '评论成功!',
									duration: 1500,
									onClose: () => {
										this.form.content = '';
										this.getDetail();
										this.dialogFormVisible = false;
									}
								});
							}
						});
					} else {
						return false;
					}
				});
			}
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
	$warning-color: #E6A23C;
	$danger-color: #F56C6C;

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

	.forum-detail-container {
		max-width: 1200px;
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

				.item3 a {
					color: $primary-color;
					font-weight: 500;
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
			// 轮播图
			.carousel-section {
				background: $white;
				border-radius: $border-radius;
				padding: 20px;
				margin-bottom: 30px;
				box-shadow: $shadow;

				.forum-carousel {
					border-radius: 8px;
					overflow: hidden;

					:deep(.el-carousel__container) {
						.el-carousel__arrow {
							background: rgba(0, 0, 0, 0.5);
							border: none;

							&:hover {
								background: $primary-color;
							}
						}

						.carousel-image {
							width: 100%;
							height: 100%;
							object-fit: cover;
						}
					}

					:deep(.el-carousel__indicators) {
						.el-carousel__indicator {
							background: rgba(255, 255, 255, 0.5);

							&.is-active {
								background: $primary-color;
							}
						}
					}
				}
			}

			// 详情区域
			.detail-section {
				display: flex;
				flex-direction: column;
				gap: 30px;

				.post-card {
					background: $white;
					border-radius: $border-radius;
					padding: 30px;
					box-shadow: $shadow;
					position: relative;

					// 标题区域
					.post-header {
						margin-bottom: 30px;

						.post-title {
							font-size: 28px;
							font-weight: 600;
							color: #333;
							margin: 0 0 20px;
							line-height: 1.4;
						}

						.post-meta {
							display: flex;
							gap: 24px;

							.meta-item {
								display: flex;
								align-items: center;
								gap: 6px;
								font-size: 14px;
								color: $gray-text;

								svg {
									width: 16px;
									height: 16px;
								}
							}
						}
					}

					// 操作按钮
					.post-actions {
						display: flex;
						gap: 20px;
						margin-bottom: 30px;

						.action-btn {
							display: inline-flex;
							align-items: center;
							gap: 8px;
							padding: 10px 20px;
							background: $gray-light;
							border: 1px solid $gray-border;
							border-radius: 20px;
							font-size: 14px;
							color: $gray-text;
							cursor: pointer;
							transition: all 0.3s;

							svg {
								width: 18px;
								height: 18px;
							}

							&:hover {
								background: $primary-light;
								border-color: $primary-color;
								color: $white;
							}

							&.active {
								background: $primary-color;
								border-color: $primary-color;
								color: $white;
							}
						}
					}

					// 内容
					.post-content {
						font-size: 16px;
						line-height: 1.8;
						color: #333;
						margin-bottom: 20px;

						:deep(img) {
							max-width: 100%;
							height: auto;
						}
					}

					// 举报按钮
					.report-btn {
						position: absolute;
						top: 20px;
						right: 20px;
						width: 40px;
						height: 40px;
						background: $gray-light;
						border-radius: 50%;
						display: flex;
						align-items: center;
						justify-content: center;
						cursor: pointer;
						transition: all 0.3s;

						svg {
							width: 20px;
							height: 20px;
							color: $gray-text;
						}

						&:hover {
							background: $danger-color;

							svg {
								color: $white;
							}
						}
					}
				}

				// 评论区
				.comment-section {
					background: $white;
					border-radius: $border-radius;
					padding: 30px;
					box-shadow: $shadow;

					.comment-header {
						display: flex;
						justify-content: space-between;
						align-items: center;
						margin-bottom: 30px;
						padding-bottom: 20px;
						border-bottom: 1px solid $gray-border;

						.comment-title {
							font-size: 20px;
							font-weight: 600;
							color: #333;
							margin: 0;
						}

						.add-comment-btn {
							display: inline-flex;
							align-items: center;
							gap: 6px;

							svg {
								width: 16px;
								height: 16px;
							}
						}
					}

					.comment-list {
						.comment-item {
							margin-bottom: 30px;

							&:last-child {
								margin-bottom: 0;
							}

							.comment-wrapper {
								display: flex;
								gap: 12px;

								.comment-avatar {
									flex-shrink: 0;

									img {
										width: 40px;
										height: 40px;
										border-radius: 50%;
										object-fit: cover;
									}
								}

								.comment-body {
									flex: 1;

									.comment-user {
										font-size: 14px;
										font-weight: 500;
										color: #333;
										margin-bottom: 8px;
									}

									.comment-content {
										background: $gray-light;
										padding: 12px;
										border-radius: 8px;
										margin-bottom: 12px;
										font-size: 14px;
										line-height: 1.6;
									}

									.comment-actions {
										opacity: 0;
										transition: opacity 0.3s;

										.reply-btn {
											padding: 4px 12px;
											font-size: 12px;
										}

										.delete-btn {
											padding: 4px 12px;
											font-size: 12px;
										}
									}
								}
							}

							&:hover .comment-wrapper .comment-body .comment-actions {
								opacity: 1;
							}

							// 二级评论
							.replies {
								margin-left: 52px;
								margin-top: 20px;

								.reply-item {
									padding: 16px;
									background: $gray-bg;
									border-radius: 8px;
									margin-bottom: 12px;

									&:last-child {
										margin-bottom: 0;
									}

									.comment-wrapper {
										.comment-body {
											.comment-content {
												background: $white;
											}
										}
									}
								}
							}
						}

						.no-comments {
							text-align: center;
							padding: 60px 20px;
							color: $gray-text;

							svg {
								width: 64px;
								height: 64px;
								margin-bottom: 16px;
								opacity: 0.5;
							}

							p {
								font-size: 16px;
								margin: 0;
							}
						}
					}
				}
			}
		}
	}

	// 编辑器样式
	.editor {
		border: 1px solid $gray-border;
		border-radius: 8px;
		overflow: hidden;

		:deep(.ql-container) {
			font-size: 14px;
		}

		:deep(.ql-toolbar) {
			border-bottom: 1px solid $gray-border;
		}
	}

	// 响应式设计
	@media (max-width: 768px) {
		.forum-detail-container {
			padding: 10px;

			.main-content {
				gap: 20px;

				.carousel-section {
					padding: 16px;

					.forum-carousel {
						height: 250px !important;
					}
				}

				.detail-section {
					.post-card {
						padding: 20px;

						.post-header {
							.post-title {
								font-size: 24px;
							}

							.post-meta {
								flex-direction: column;
								gap: 10px;
							}
						}

						.post-actions {
							flex-direction: column;
							gap: 12px;

							.action-btn {
								justify-content: center;
							}
						}
					}

					.comment-section {
						padding: 20px;

						.comment-header {
							flex-direction: column;
							gap: 16px;
							align-items: stretch;

							.add-comment-btn {
								justify-content: center;
							}
						}

						.comment-list .replies {
							margin-left: 0;
							margin-top: 16px;
						}
					}
				}
			}
		}
	}
</style>