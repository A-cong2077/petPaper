<template>
	<div class="forumreport-form-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" to="/index/forumreport"><a>领养交流区举报</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item3"><a href="javascript:void(0);">发布举报</a></el-breadcrumb-item>
			</el-breadcrumb>
		</div>

		<!-- 返回按钮 -->
		<div class="back-section">
			<el-button class="back-btn" @click="back">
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
							<path d="M12 2L2 7v10c0 5.55 3.84 10.74 9 12 5.16-1.26 9-6.45 9-12V7l-10-5z"></path>
						</svg>
						发布举报
					</h2>
				</div>

				<el-form
					ref="ruleForm"
					:model="ruleForm"
					:rules="rules"
					label-width="140px"
					class="report-form">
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
						<el-row :gutter="20">
							<el-col :span="12">
								<el-form-item label="论坛ID" prop="forumid">
									<el-input v-model="ruleForm.forumid"
										placeholder="请输入论坛ID"
										clearable
										:disabled="ro.forumid">
									</el-input>
								</el-form-item>
							</el-col>
							<el-col :span="12">
								<el-form-item label="帖子标题" prop="title">
									<el-input v-model="ruleForm.title"
										placeholder="请输入帖子标题"
										clearable
										:disabled="ro.title">
									</el-input>
								</el-form-item>
							</el-col>
						</el-row>
						<el-row :gutter="20">
							<el-col :span="12">
								<el-form-item label="举报用户名" prop="username">
									<el-input v-model="ruleForm.username"
										placeholder="请输入举报用户名"
										clearable
										:disabled="ro.username">
									</el-input>
								</el-form-item>
							</el-col>
							<el-col :span="12">
								<el-form-item label="被举报用户ID" prop="reporteduserid">
									<el-input v-model="ruleForm.reporteduserid"
										placeholder="请输入被举报用户ID"
										clearable
										:disabled="ro.reporteduserid">
									</el-input>
								</el-form-item>
							</el-col>
						</el-row>
						<el-row :gutter="20">
							<el-col :span="12">
								<el-form-item label="被举报用户名" prop="reportedusername">
									<el-input v-model="ruleForm.reportedusername"
										placeholder="请输入被举报用户名"
										clearable
										:disabled="ro.reportedusername">
									</el-input>
								</el-form-item>
							</el-col>
							<el-col :span="12">
								<el-form-item label="举报类型" prop="reporttype">
									<el-select v-model="ruleForm.reporttype"
										placeholder="请选择举报类型"
										style="width: 100%"
										:disabled="ro.reporttype">
										<el-option
											v-for="(item,index) in reporttypeOptions"
											:key="index"
											:label="item"
											:value="item">
										</el-option>
									</el-select>
								</el-form-item>
							</el-col>
						</el-row>
					</div>

					<!-- 证据材料 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
								<circle cx="8.5" cy="8.5" r="1.5"></circle>
								<polyline points="21 15 16 10 5 21"></polyline>
							</svg>
							证据材料
						</h3>
						<el-form-item label="图片补充" v-if="type!='cross' || (type=='cross' && !ro.picture)" prop="picture">
							<file-upload
								tip="点击上传举报相关图片，支持jpg、png格式"
								action="file/upload"
								:limit="3"
								:multiple="true"
								:fileUrls="ruleForm.picture?ruleForm.picture:''"
								@change="pictureUploadChange"
								class="upload-component">
							</file-upload>
							<div class="image-preview" v-if="ruleForm.picture">
								<div v-for="(item, index) in ruleForm.picture.split(',')" :key="index" class="preview-item">
									<img :src="item.substr(0,4)=='http' ? item : baseUrl + item" :alt="`证据图${index+1}`" />
								</div>
							</div>
						</el-form-item>
						<el-form-item v-else label="图片补充" prop="picture">
							<div class="image-preview">
								<div v-if="ruleForm.picture.substring(0,4)=='http'" class="preview-item">
									<img :src="ruleForm.picture" alt="证据图片" />
								</div>
								<div v-else v-for="(item,index) in ruleForm.picture.split(',')" :key="index" class="preview-item">
									<img :src="baseUrl + item" :alt="`证据图${index+1}`" />
								</div>
							</div>
						</el-form-item>
					</div>

					<!-- 举报详情 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path>
							</svg>
							举报详情
						</h3>
						<el-form-item label="举报原因" prop="reason">
							<el-input
								type="textarea"
								:rows="6"
								placeholder="请详细描述举报原因..."
								v-model="ruleForm.reason">
							</el-input>
						</el-form-item>
						<el-form-item label="处理建议" prop="handleadvise">
							<el-input
								type="textarea"
								:rows="4"
								placeholder="请输入您的处理建议（选填）"
								v-model="ruleForm.handleadvise">
							</el-input>
						</el-form-item>
					</div>

					<!-- 处理状态 -->
					<div class="form-section" v-if="!ro.status">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<circle cx="12" cy="12" r="3"></circle>
								<path d="M12 1v6m0 6v6m4.22-13.22l4.24 4.24M1.54 9.96l4.24 4.24M1 12h6m6 0h6"></path>
							</svg>
							处理状态
						</h3>
						<el-form-item label="当前状态" prop="status">
							<el-radio-group v-model="ruleForm.status" class="status-radio-group">
								<el-radio label="处理中" class="status-radio">
									<span class="radio-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<circle cx="12" cy="12" r="10"></circle>
											<polyline points="12 6 12 12 16 14"></polyline>
										</svg>
										处理中
									</span>
								</el-radio>
								<el-radio label="已处理" class="status-radio">
									<span class="radio-label">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
											<polyline points="22 4 12 14.01 9 11.01"></polyline>
										</svg>
										已处理
									</span>
								</el-radio>
							</el-radio-group>
						</el-form-item>
					</div>

					<!-- 操作按钮 -->
					<div class="form-actions">
						<el-button type="primary" class="submit-btn" @click="onSubmit" :loading="submitting">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polyline points="20 6 9 17 4 12"></polyline>
							</svg>
							提交举报
						</el-button>
						<el-button class="cancel-btn" @click="back">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polyline points="1 4 1 10 7 10"></polyline>
								<path d="M3.51 15a9 9 0 1 0 2.13-9.36L1 10"></path>
								<line x1="1" y1="10" x2="7" y2="10"></line>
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
					forumid : false,
					title : false,
					userid : false,
					username : false,
					reporteduserid : false,
					reportedusername : false,
					reason : false,
					picture : false,
					handleadvise : false,
					status : false,
					reporttype : false,
				},
				type: '',
				userTableName: localStorage.getItem('UserTableName'),
				ruleForm: {
					forumid: '',
					title: '',
					userid: '',
					username: '',
					reporteduserid: '',
					reportedusername: '',
					reason: '',
					picture: '',
					handleadvise: '',
					status: '',
					reporttype: '',
				},
				statusOptions: [],
				reporttypeOptions: [],
				submitting: false,

				rules: {
					forumid: [
					],
					title: [
					],
					userid: [
						{ required: true, message: '举报用户id不能为空', trigger: 'blur' },
					],
					username: [
					],
					reporteduserid: [
						{ required: true, message: '被举报用户id不能为空', trigger: 'blur' },
					],
					reportedusername: [
					],
					reason: [
						{ required: true, message: '举报原因不能为空', trigger: 'blur' },
					],
					picture: [
					],
					handleadvise: [
					],
					status: [
					],
					reporttype: [
					],
				},
				centerType: false,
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
			//this.bg();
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
						if(o=='forumid'){
							this.ruleForm.forumid = obj[o];
							this.ro.forumid = true;
							continue;
						}
						if(o=='title'){
							this.ruleForm.title = obj[o];
							this.ro.title = true;
							continue;
						}
						if(o=='userid'){
							this.ruleForm.userid = obj[o];
							this.ro.userid = true;
							continue;
						}
						if(o=='username'){
							this.ruleForm.username = obj[o];
							this.ro.username = true;
							continue;
						}
						if(o=='reporteduserid'){
							this.ruleForm.reporteduserid = obj[o];
							this.ro.reporteduserid = true;
							continue;
						}
						if(o=='reportedusername'){
							this.ruleForm.reportedusername = obj[o];
							this.ro.reportedusername = true;
							continue;
						}
						if(o=='reason'){
							this.ruleForm.reason = obj[o];
							this.ro.reason = true;
							continue;
						}
						if(o=='picture'){
							this.ruleForm.picture = obj[o]?obj[o].split(",")[0]:'';
							this.ro.picture = true;
							continue;
						}
						if(o=='handleadvise'){
							this.ruleForm.handleadvise = obj[o];
							this.ro.handleadvise = true;
							continue;
						}
						if(o=='status'){
							this.ruleForm.status = obj[o];
							this.ro.status = true;
							continue;
						}
						if(o=='reporttype'){
							this.ruleForm.reporttype = obj[o];
							this.ro.reporttype = true;
							continue;
						}
					}
				}else if(type=='edit'){
					this.info()
				}
				this.statusOptions = "处理中,已处理".split(',')
				this.reporttypeOptions = "主题帖举报".split(',')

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
				this.$http.get(`forumreport/detail/${this.$route.query.id}`, {emulateJSON: true}).then(res => {
					if (res.data.code == 0) {
						this.ruleForm = res.data.data;
					}
				});
			},
			// 提交
			async onSubmit() {
				if(!this.ruleForm.id) {
					delete this.ruleForm.userid
				}
				this.submitting = true;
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


						await this.$http.post(`forumreport/${this.ruleForm.id?'update':this.centerType?'save':'add'}`, this.ruleForm).then(async res => {
							if (res.data.code == 0) {
								this.$message({
									message: '举报提交成功',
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
							this.submitting = false;
						}).catch(err => {
							this.submitting = false;
						});
					} else {
						this.submitting = false;
					}
				});
			},
			// 获取uuid
			getUUID () {
				return new Date().getTime();
			},
			// 返回
			back() {
				this.$router.go(-1);
			},
			pictureUploadChange(fileUrls) {
				this.ruleForm.picture = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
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

	.forumreport-form-container {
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

				.report-form {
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

						// 单选框样式
						.status-radio-group {
							.status-radio {
								margin-right: 30px;
								margin-bottom: 10px;

								.radio-label {
									display: inline-flex;
									align-items: center;
									gap: 6px;
									font-size: 14px;

									svg {
										width: 16px;
										height: 16px;
									}
								}

								&.is-checked {
									.radio-label {
										color: $primary-color;
									}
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
						gap: 10px;
						margin-top: 10px;
						flex-wrap: wrap;

						.preview-item {
							img {
								width: 100px;
								height: 100px;
								object-fit: cover;
								border-radius: $border-radius;
								border: 1px solid $gray-border;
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
		.forumreport-form-container {
			padding: 10px;

			.form-content {
				.form-card {
					:deep(.el-card__body) {
						padding: 20px;
					}

					.report-form {
						.form-section {
							margin-bottom: 30px;

							.image-preview {
								.preview-item img {
									width: 80px;
									height: 80px;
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
