<template>
	<div class="config-form-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" :to="'/index/config?centerType=' + (centerType?'1':'0')"><a>轮播图管理</a></el-breadcrumb-item>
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
							<path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
							<path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
						</svg>
						{{type=='edit'?'编辑轮播图':'新增轮播图'}}
					</h2>
				</div>

				<el-form
					ref="ruleForm"
					:model="ruleForm"
					:rules="rules"
					label-width="120px"
					class="config-form"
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
						<el-form-item label="轮播图名称" prop="name">
							<el-input
								v-model="ruleForm.name"
								placeholder="请输入轮播图名称"
								clearable
								prefix-icon="el-icon-star-off">
							</el-input>
						</el-form-item>
					</div>

					<!-- 轮播图图片 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
								<circle cx="8.5" cy="8.5" r="1.5"></circle>
								<polyline points="21 15 16 10 5 21"></polyline>
							</svg>
							轮播图图片
						</h3>
						<el-form-item label="上传图片" prop="value" v-if="type!='cross' || (type=='cross' && !ro.value)">
							<file-upload
								tip="点击上传轮播图，支持jpg、png格式，建议尺寸：1920x600px"
								action="file/upload"
								:limit="3"
								:multiple="true"
								:fileUrls="ruleForm.value?ruleForm.value:''"
								@change="valueUploadChange"
								class="upload-component">
							</file-upload>
						</el-form-item>
						<el-form-item v-else label="图片预览" prop="value">
							<div class="image-preview">
								<img v-if="ruleForm.value && ruleForm.value.substring(0,4)=='http'"
									class="preview-img"
									:src="ruleForm.value.split(',')[0]">
								<img v-else-if="ruleForm.value"
									class="preview-img"
									v-for="(item,index) in ruleForm.value.split(',')"
									:key="index"
									:src="baseUrl+item">
								<div v-else class="no-preview">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
										<circle cx="8.5" cy="8.5" r="1.5"></circle>
										<polyline points="21 15 16 10 5 21"></polyline>
									</svg>
									<span>暂无图片</span>
								</div>
							</div>
						</el-form-item>
					</div>

					<!-- 链接设置 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M10 13a5 5 0 0 0 7.54.54l3-3a5 5 0 0 0-7.07-7.07l-1.72 1.71"></path>
								<path d="M14 11a5 5 0 0 0-7.54-.54l-3 3a5 5 0 0 0 7.07 7.07l1.71-1.71"></path>
							</svg>
							链接设置
						</h3>
						<el-form-item label="跳转链接" prop="url">
							<el-input
								type="textarea"
								:rows="4"
								placeholder="请输入跳转链接（如：https://www.example.com）"
								v-model="ruleForm.url">
							</el-input>
							<div class="form-tip">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<circle cx="12" cy="12" r="10"></circle>
									<line x1="12" y1="16" x2="12" y2="12"></line>
									<line x1="12" y1="8" x2="12.01" y2="8"></line>
								</svg>
								<span>输入完整的URL地址，点击轮播图时会跳转到该地址</span>
							</div>
						</el-form-item>
					</div>

					<!-- 操作按钮 -->
					<div class="form-actions">
						<el-button type="primary" class="submit-btn" @click="onSubmit" :loading="submitting">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polyline points="20 6 9 17 4 12"></polyline>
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
					name : false,
					value : false,
					url : false,
				},
				type: '',
				userTableName: localStorage.getItem('UserTableName'),
				ruleForm: {
					name: '',
					value: '',
					url: '',
				},
				rules: {
					name: [
						{ required: true, message: '请输入轮播图名称', trigger: 'blur' }
					],
					value: [
						{ required: true, message: '请上传轮播图图片', trigger: 'change' }
					],
					url: [
						{ pattern: /^(https?:\/\/)/, message: '请输入有效的URL地址（以http://或https://开头）', trigger: 'blur' }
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
						if(o=='name'){
							this.ruleForm.name = obj[o];
							this.ro.name = true;
							continue;
						}
						if(o=='value'){
							this.ruleForm.value = obj[o]?obj[o].split(",")[0]:'';
							this.ro.value = true;
							continue;
						}
						if(o=='url'){
							this.ruleForm.url = obj[o];
							this.ro.url = true;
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
				this.$http.get(`config/detail/${this.$route.query.id}`, {emulateJSON: true}).then(res => {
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

						await this.$http.post(`config/${this.ruleForm.id?'update':this.centerType?'save':'add'}`, this.ruleForm).then(async res => {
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
			valueUploadChange(fileUrls) {
				this.ruleForm.value = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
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

	.config-form-container {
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

				.config-form {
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
						gap: 10px;
						flex-wrap: wrap;

						.preview-img {
							width: 100px;
							height: 100px;
							object-fit: cover;
							border-radius: $border-radius;
							border: 1px solid $gray-border;
						}

						.no-preview {
							display: flex;
							align-items: center;
							justify-content: center;
							width: 100px;
							height: 100px;
							border: 1px dashed $gray-border;
							border-radius: $border-radius;
							background: $gray-light;
							color: $gray-text;
							flex-direction: column;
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

					// 表单提示
					.form-tip {
						display: flex;
						align-items: flex-start;
						gap: 6px;
						margin-top: 8px;
						font-size: 12px;
						color: $gray-text;

						svg {
							width: 14px;
							height: 14px;
							margin-top: 2px;
							flex-shrink: 0;
							color: $primary-color;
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
		.config-form-container {
			padding: 10px;

			.form-content {
				.form-card {
					:deep(.el-card__body) {
						padding: 20px;
					}

					.config-form {
						.form-section {
							margin-bottom: 30px;

							.image-preview {
								.preview-img,
								.no-preview {
									width: 80px;
									height: 80px;
								}

								.no-preview {
									span {
										font-size: 11px;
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