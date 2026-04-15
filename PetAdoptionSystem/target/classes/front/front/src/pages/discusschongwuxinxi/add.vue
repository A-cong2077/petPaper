<template>
	<div class="discuss-form-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" :to="'/index/discusschongwuxinxi?centerType=' + (centerType?'1':'0')"><a>宠物信息评论表</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item3"><a href="javascript:void(0);">{{type=='edit'?'编辑':'新增'}}</a></el-breadcrumb-item>
			</el-breadcrumb>
		</div>

		<!-- 返回按钮 -->
		<div v-if="centerType" class="back-section">
			<el-button class="back-btn" @click="back()">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M19 12H5"></path>
					<path d="M12 19l-7-7 7-7"></path>
				</svg>
				返回
			</el-button>
		</div>

		<!-- 表单内容 -->
		<div class="form-content">
			<el-card class="form-card" shadow="hover">
				<div slot="header" class="card-header">
					<h2 class="form-title">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path>
						</svg>
						{{type=='edit'?'编辑评论':'发表评论'}}
					</h2>
				</div>

				<el-form
					ref="ruleForm"
					:model="ruleForm"
					:rules="rules"
					label-width="120px"
					class="discuss-form"
				>
					<!-- 基本信息 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<circle cx="12" cy="12" r="10"></circle>
								<line x1="12" y1="16" x2="12" y2="12"></line>
								<line x1="12" y1="8" x2="12.01" y2="8"></line>
							</svg>
							基本信息
						</h3>
						<el-form-item label="头像" prop="avatarurl" v-if="type!='cross' || (type=='cross' && !ro.avatarurl)">
							<file-upload
								tip="点击上传头像"
								action="file/upload"
								:limit="1"
								:multiple="false"
								:fileUrls="ruleForm.avatarurl?ruleForm.avatarurl:''"
								@change="avatarurlUploadChange"
								class="upload-component">
							</file-upload>
						</el-form-item>
						<el-form-item v-else label="头像" prop="avatarurl">
							<div class="image-preview">
								<img v-if="ruleForm.avatarurl && ruleForm.avatarurl.substring(0,4)=='http'"
									class="preview-img"
									:src="ruleForm.avatarurl">
								<img v-else-if="ruleForm.avatarurl"
									class="preview-img"
									:src="baseUrl+ruleForm.avatarurl">
								<div v-else class="no-preview">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
										<circle cx="12" cy="7" r="4"></circle>
									</svg>
									<span>暂无头像</span>
								</div>
							</div>
						</el-form-item>
						<el-form-item label="用户名" prop="nickname">
							<el-input
								v-model="ruleForm.nickname"
								placeholder="请输入用户名"
								clearable
								prefix-icon="el-icon-user"
								:disabled="ro.nickname">
							</el-input>
						</el-form-item>
						<el-form-item label="置顶状态" prop="istop">
							<el-select
								v-model="ruleForm.istop"
								placeholder="请选择置顶状态"
								style="width: 100%">
								<el-option label="否" :value="0"></el-option>
								<el-option label="是" :value="1"></el-option>
							</el-select>
						</el-form-item>
					</div>

					<!-- 评论内容 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
							</svg>
							评论内容
						</h3>
						<el-form-item label="评论内容" prop="content">
							<el-input
								type="textarea"
								:rows="6"
								placeholder="请输入评论内容"
								v-model="ruleForm.content">
							</el-input>
						</el-form-item>
					</div>

					<!-- 回复内容 -->
					<div class="form-section" v-if="type=='edit' || (type=='cross' && !ro.reply)">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path>
							</svg>
							回复内容
						</h3>
						<el-form-item label="回复内容" prop="reply">
							<el-input
								type="textarea"
								:rows="4"
								placeholder="请输入回复内容"
								v-model="ruleForm.reply">
							</el-input>
						</el-form-item>
					</div>

					<!-- 操作按钮 -->
					<div class="form-actions">
						<el-button type="primary" class="submit-btn" @click="onSubmit" :loading="submitting">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<line x1="22" y1="2" x2="11" y2="13"></line>
								<polygon points="22 2 15 22 11 13 2 9 22 2"></polygon>
							</svg>
							提交
						</el-button>
						<el-button class="cancel-btn" @click="back()">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<line x1="18" y1="6" x2="6" y2="18"></line>
								<line x1="6" y1="6" x2="18" y2="18"></line>
							</svg>
							取消
						</el-button>
					</div>
				</el-form>
			</el-card>
		</div>
	</div>
</template>

<script>
	export default {
		data() {
			return {
				id: '',
				baseUrl: '',
				ro:{
					refid : false,
					userid : false,
					avatarurl : false,
					nickname : false,
					content : false,
					reply : false,
					thumbsupnum : false,
					crazilynum : false,
					istop : false,
					tuserids : false,
					cuserids : false,
				},
				type: '',
				userTableName: localStorage.getItem('UserTableName'),
				ruleForm: {
					refid: '',
					userid: '',
					avatarurl: '',
					nickname: '',
					content: '',
					reply: '',
					thumbsupnum: 0,
					crazilynum: 0,
					istop: 0,
					tuserids: '',
					cuserids: '',
				},
				rules: {
					content: [
						{ required: true, message: '请输入评论内容', trigger: 'blur' }
					],
				},
				centerType: false,
				submitting: false,
			};
		},
		computed: {

		},
		components: {
		},
		created() {
			if(this.$route.query.centerType){
				this.centerType = true
			}
			let type = this.$route.query.type ? this.$route.query.type : '';
			this.init(type);
			this.baseUrl = this.$config.baseUrl;
		},
		methods: {
			getMakeZero(s) {
				return s < 10 ? '0' + s : s;
			},
			// 下载
			download(file){
				window.open(`${file}`)
			},
			// 初始化
			init(type) {
				this.type = type;
				if(type=='cross'){
					var obj = JSON.parse(localStorage.getItem('crossObj'));
					for (var o in obj){
						if(o=='refid'){
							this.ruleForm.refid = obj[o];
							this.ro.refid = true;
							continue;
						}
						if(o=='userid'){
							this.ruleForm.userid = obj[o];
							this.ro.userid = true;
							continue;
						}
						if(o=='avatarurl'){
							this.ruleForm.avatarurl = obj[o]?obj[o].split(",")[0]:'';
							this.ro.avatarurl = true;
							continue;
						}
						if(o=='nickname'){
							this.ruleForm.nickname = obj[o];
							this.ro.nickname = true;
							continue;
						}
						if(o=='content'){
							this.ruleForm.content = obj[o];
							this.ro.content = true;
							continue;
						}
						if(o=='reply'){
							this.ruleForm.reply = obj[o];
							this.ro.reply = true;
							continue;
						}
						if(o=='thumbsupnum'){
							this.ruleForm.thumbsupnum = obj[o];
							this.ro.thumbsupnum = true;
							continue;
						}
						if(o=='crazilynum'){
							this.ruleForm.crazilynum = obj[o];
							this.ro.crazilynum = true;
							continue;
						}
						if(o=='istop'){
							this.ruleForm.istop = obj[o];
							this.ro.istop = true;
							continue;
						}
						if(o=='tuserids'){
							this.ruleForm.tuserids = obj[o];
							this.ro.tuserids = true;
							continue;
						}
						if(o=='cuserids'){
							this.ruleForm.cuserids = obj[o];
							this.ro.cuserids = true;
							continue;
						}
					}
				}else if(type=='edit'){
					this.info()
				}

				if (localStorage.getItem('raffleType') && localStorage.getItem('raffleType') != null) {
					localStorage.removeItem('raffleType')
					setTimeout(() => {
						this.onSubmit()
					}, 300)
				}
			},

			// 多级联动参数
			// 多级联动参数
			info() {
				this.$http.get(`discusschongwuxinxi/detail/${this.$route.query.id}`, {emulateJSON: true}).then(res => {
					if (res.data.code == 0) {
						this.ruleForm = res.data.data;
					}
				});
			},
			// 提交
			async onSubmit() {
				this.submitting = true;
				if(!this.ruleForm.id) {
					delete this.ruleForm.userid
				}
				await this.$refs["ruleForm"].validate(async valid => {
					if(valid) {
						if(this.type=='cross'){
							var statusColumnName = localStorage.getItem('statusColumnName');
							var statusColumnValue = localStorage.getItem('statusColumnValue');
							if(statusColumnName && statusColumnName!='') {
								var obj = JSON.parse(localStorage.getItem('crossObj'));
								if(!statusColumnName.startsWith("[")) {
									for (var o in obj){
										if(o==statusColumnName){
											obj[o] = statusColumnValue;
										}
									}
									var table = localStorage.getItem('crossTable');
									await this.$http.post(table+'/update', obj).then(res => {});
								}
							}
						}

						await this.$http.post(`discusschongwuxinxi/${this.ruleForm.id?'update':this.centerType?'save':'add'}`, this.ruleForm).then(async res => {
							if (res.data.code == 0) {
								this.$message({
									message: '操作成功',
									type: 'success',
									duration: 1500,
									onClose: () => {
										this.$router.go(-1);
									}
								});
							} else {
								this.$message({
									message: res.data.msg,
									type: 'error',
									duration: 1500
								});
							}
						});
					}
				});
				this.submitting = false;
			},
			// 获取uuid
			getUUID () {
				return new Date().getTime();
			},
			// 返回
			back() {
				this.$router.go(-1);
			},
			avatarurlUploadChange(fileUrls) {
				this.ruleForm.avatarurl = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
			},
		}
	};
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

	.discuss-form-container {
		max-width: 1000px;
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

		// 表单内容
		.form-content {
			.form-card {
				border-radius: $border-radius;
				overflow: hidden;

				.card-header {
					padding: 0;
					border: none;
					background: $white;

					.form-title {
						display: flex;
						align-items: center;
						gap: 10px;
						margin: 0;
						font-size: 20px;
						font-weight: 600;
						color: #333;

						svg {
							width: 24px;
							height: 24px;
							color: $primary-color;
						}
					}
				}

				:deep(.el-card__body) {
					padding: 30px;
				}

				.discuss-form {
					// 表单分组
					.form-section {
						margin-bottom: 40px;

						.section-title {
							display: flex;
							align-items: center;
							gap: 8px;
							margin: 0 0 20px 0;
							padding-bottom: 10px;
							font-size: 16px;
							font-weight: 600;
							color: #333;
							border-bottom: 2px solid $gray-light;

							svg {
								width: 18px;
								height: 18px;
								color: $primary-color;
							}
						}

						:deep(.el-form-item) {
							margin-bottom: 20px;

							.el-form-item__label {
								font-weight: 500;
								color: #333;
							}
						}

						:deep(.el-input) {
							.el-input__inner {
								&:focus {
									border-color: $primary-color;
								}
							}
						}

						:deep(.el-select) {
							.el-input__inner {
								&:focus {
									border-color: $primary-color;
								}
							}
						}

						:deep(.el-textarea) {
							.el-textarea__inner {
								&:focus {
									border-color: $primary-color;
								}
							}
						}
					}

					// 图片上传组件
					.upload-component {
						:deep(.el-upload--picture-card) {
							background-color: $gray-light;
							border: 2px dashed $gray-border;
							border-radius: $border-radius;
							width: 120px;
							height: 120px;
							line-height: 120px;

							&:hover {
								border-color: $primary-color;
							}
						}

						:deep(.el-upload-list--picture-card) {
							.el-upload-list__item {
								border-radius: $border-radius;
							}
						}
					}

					// 图片预览
					.image-preview {
						display: flex;
						align-items: center;
						gap: 10px;

						.preview-img {
							width: 80px;
							height: 80px;
							object-fit: cover;
							border-radius: $border-radius;
							border: 1px solid $gray-border;
						}

						.no-preview {
							display: flex;
							flex-direction: column;
							align-items: center;
							justify-content: center;
							width: 80px;
							height: 80px;
							border: 1px dashed $gray-border;
							border-radius: $border-radius;
							background: $gray-light;
							color: $gray-text;
							gap: 8px;

							svg {
								width: 32px;
								height: 32px;
								opacity: 0.5;
							}

							span {
								font-size: 12px;
							}
						}
					}

					// 操作按钮
					.form-actions {
						margin-top: 40px;
						padding-top: 20px;
						border-top: 1px solid $gray-light;
						text-align: center;

						.el-button {
							display: inline-flex;
							align-items: center;
							gap: 6px;
							padding: 12px 30px;
							font-size: 15px;
							font-weight: 500;
							border-radius: 6px;
							transition: all 0.3s;

							svg {
								width: 16px;
								height: 16px;
							}
						}

						.submit-btn {
							background: $primary-color;
							border-color: $primary-color;

							&:hover {
								background: $primary-dark;
								border-color: $primary-dark;
							}
						}

						.cancel-btn {
							background: $white;
							color: $gray-text;
							border: 1px solid $gray-border;

							&:hover {
								color: $primary-color;
								border-color: $primary-color;
							}
						}
					}
				}
			}
		}
	}

	// 响应式设计
	@media (max-width: 768px) {
		.discuss-form-container {
			padding: 10px;

			.form-content {
				.form-card {
					:deep(.el-card__body) {
						padding: 20px;
					}

					.discuss-form {
						.form-section {
							margin-bottom: 30px;

							.image-preview {
								flex-direction: column;
								align-items: flex-start;

								.preview-img,
								.no-preview {
									width: 100%;
									height: 120px;
								}

								.no-preview {
									span {
										font-size: 14px;
									}
								}
							}
						}

						.form-actions {
							.el-button {
								width: 100%;
								margin-bottom: 10px;

								&:last-child {
									margin-bottom: 0;
								}
							}
						}
					}
				}
			}
		}
	}
</style>