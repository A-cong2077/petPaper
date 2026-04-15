<template>
	<div class="forum-form-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" to="/index/forum"><a>领养交流区</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item3"><a href="javascript:void(0);">{{isEdit ? '编辑帖子' : '发布帖子'}}</a></el-breadcrumb-item>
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

		<!-- 表单内容 -->
		<div class="form-content">
			<el-card class="form-card" shadow="hover">
				<div slot="header" class="card-header">
					<h2 class="form-title">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path>
						</svg>
						{{isEdit ? '编辑帖子' : '发布新帖子'}}
					</h2>
				</div>

				<el-form
					ref="form"
					:model="form"
					:rules="rules"
					label-width="120px"
					class="forum-form">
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
						<el-form-item label="帖子标题" prop="title">
							<el-input
								v-model="form.title"
								placeholder="请输入帖子标题"
								clearable
								prefix-icon="el-icon-edit">
							</el-input>
						</el-form-item>
						<el-form-item label="帖子分类" prop="typename">
							<el-select
								v-model="form.typename"
								placeholder="请选择分类"
								style="width: 100%">
								<el-option
									v-for="(item,index) in categoryList"
									:key="index"
									:label="item.typename"
									:value="item.typename">
								</el-option>
							</el-select>
						</el-form-item>
					</div>

					<!-- 封面图 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
								<circle cx="8.5" cy="8.5" r="1.5"></circle>
								<polyline points="21 15 16 10 5 21"></polyline>
							</svg>
							封面图片
						</h3>
						<el-form-item label="上传封面" prop="cover">
							<file-upload
								tip="点击上传封面图，支持jpg、png格式，建议尺寸：1200x400px"
								action="file/upload"
								:limit="3"
								:multiple="true"
								:fileUrls="form.cover?form.cover:''"
								@change="coverUploadChange"
								class="upload-component">
							</file-upload>
							<div class="image-preview" v-if="form.cover">
								<div v-for="(item, index) in form.cover.split(',')" :key="index" class="preview-item">
									<img :src="item.substr(0,4)=='http' ? item : baseUrl + item" :alt="`封面图${index+1}`" />
								</div>
							</div>
						</el-form-item>
					</div>

					<!-- 发布设置 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<circle cx="12" cy="12" r="3"></circle>
								<path d="M12 1v6m0 6v6m4.22-13.22l4.24 4.24M1.54 9.96l4.24 4.24M1 12h6m6 0h6"></path>
							</svg>
							发布设置
						</h3>
						<el-form-item label="可见范围" prop="isdone">
							<el-radio-group v-model="form.isdone" class="simple-radio-group">
								<el-radio label="开放">公开（所有人可见）</el-radio>
								<el-radio label="关闭">私人（仅自己可见）</el-radio>
							</el-radio-group>
						</el-form-item>
						<el-form-item label="匿名发布" prop="isanon">
							<el-radio-group v-model="form.isanon" class="simple-radio-group">
								<el-radio :label="1">匿名（不显示发布者）</el-radio>
								<el-radio :label="0">实名（显示发布者）</el-radio>
							</el-radio-group>
						</el-form-item>
					</div>

					<!-- 内容编辑 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
								<polyline points="14 2 14 8 20 8"></polyline>
								<line x1="16" y1="13" x2="8" y2="13"></line>
								<line x1="16" y1="17" x2="8" y2="17"></line>
								<polyline points="10 9 9 9 8 9"></polyline>
							</svg>
							帖子内容
						</h3>
						<el-form-item label="内容详情" prop="content">
							<editor
								myQuillEditor="content"
								v-model="form.content"
								class="editor"
								action="file/upload">
							</editor>
						</el-form-item>
					</div>

					<!-- 操作按钮 -->
					<div class="form-actions">
						<el-button type="primary" class="submit-btn" @click="submitForm('form')" :loading="submitting">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polyline points="20 6 9 17 4 12"></polyline>
							</svg>
							{{isEdit ? '修改帖子' : '发布帖子'}}
						</el-button>
						<el-button class="cancel-btn" @click="resetForm('form')">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polyline points="1 4 1 10 7 10"></polyline>
								<path d="M3.51 15a9 9 0 1 0 2.13-9.36L1 10"></path>
								<line x1="1" y1="10" x2="7" y2="10"></line>
							</svg>
							重置
						</el-button>
					</div>
				</el-form>
			</el-card>
		</div>
	</div>
</template>

<script>
	export default {
		//数据集合
		data() {
			return {
				form: {
					title: '',
					isdone: '开放',
					content: '',
					parentid: 0,
					userid: Number(localStorage.getItem('frontUserid')),
					username: localStorage.getItem('username'),
					toptime: '',
					cover: '',
					isanon: 0,
					typename: ''
				},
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
				isEdit: false,
				rules: {
					title: [
						{ required: true, message: '请输入帖子标题', trigger: 'blur' },
						{ min: 2, max: 50, message: '标题长度在 2 到 50 个字符', trigger: 'blur' }
					],
					typename: [
						{ required: true, message: '请选择分类', trigger: 'change' }
					],
					content: [
						{ required: true, message: '请输入帖子内容', trigger: 'blur' }
					]
				},
				categoryList: [],
				submitting: false,
				baseUrl: ''
			}
		},
		created() {
			this.baseUrl = this.$config.baseUrl;
			this.getCategoryList()
			if (this.$route.query.id != undefined) {
				this.isEdit = true;
				this.$http.get('forum/detail/' + this.$route.query.id,{}).then(res=>{
					if(res.data.code==0){
						this.form = res.data.data
					}
				})
			}
		},
		//方法集合
		methods: {
			getCategoryList(){
				this.$http.get('forumtype/list', {}).then(res => {
					if (res.data.code == 0) {
						this.categoryList = res.data.data.list
					}
				});
			},
			// 返回按钮
			backClick(){
				history.back()
			},
			onEditorReady(editor) {
				editor.root.setAttribute('data-placeholder', "请输入帖子内容...");
			},
			coverUploadChange(fileUrls) {
				this.form.cover = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
			},
			submitForm(formName) {
				this.$refs[formName].validate((valid) => {
					if (valid) {
						this.submitting = true;
						if(!this.isEdit){
							this.form.toptime = this.getCurDateTime()
						}
						if(this.form.cover==''){
							this.$message.error('请上传封面图')
							this.submitting = false;
							return false
						}
						this.$http.post(`forum/${this.isEdit ? 'update' : 'add'}`, this.form).then(res => {
							if (res.data.code === 0) {
								this.$message({
									message: `${this.isEdit ? '修改' : '发布'}成功`,
									type: 'success',
									duration: 1500,
									onClose: () => {
										if (this.isEdit) {
											this.$router.push('/index/myForumList');
										} else {
											this.$router.push('/index/forum');
										}
									}
								});
							} else {
								this.$message.error(res.data.msg);
							}
							this.submitting = false;
						}).catch(err => {
							this.submitting = false;
						});
					} else {
						return false;
					}
				});
			},
			resetForm(formName) {
				this.$refs[formName].resetFields();
				this.form = {
					title: '',
					isdone: '开放',
					content: '',
					parentid: 0,
					userid: Number(localStorage.getItem('frontUserid')),
					username: localStorage.getItem('username'),
					toptime: '',
					cover: '',
					isanon: 0,
					typename: ''
				}
			},
			// 获取当前时间
			getCurDateTime() {
				const now = new Date();
				const year = now.getFullYear();
				const month = String(now.getMonth() + 1).padStart(2, '0');
				const day = String(now.getDate()).padStart(2, '0');
				const hours = String(now.getHours()).padStart(2, '0');
				const minutes = String(now.getMinutes()).padStart(2, '0');
				const seconds = String(now.getSeconds()).padStart(2, '0');
				return `${year}-${month}-${day} ${hours}:${minutes}:${seconds}`;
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

	.forum-form-container {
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

				.forum-form {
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

					// 简洁的单选框样式
					.simple-radio-group {
						:deep(.el-radio) {
							margin-right: 30px;
							margin-bottom: 10px;

							.el-radio__input {
								.el-radio__inner {
									width: 16px;
									height: 16px;
									border-color: $gray-border;

									&:hover {
										border-color: $primary-color;
									}
								}

								&.is-checked {
									.el-radio__inner {
										background-color: $primary-color;
										border-color: $primary-color;

										&::after {
											width: 8px;
											height: 8px;
											background-color: $white;
										}
									}
								}
							}

							.el-radio__label {
								padding-left: 8px;
								color: #333;
								font-size: 14px;
								font-weight: 500;
							}

							&.is-checked {
								.el-radio__label {
									color: $primary-color;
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

	// 编辑器样式
	.editor {
		border: 1px solid $gray-border;
		border-radius: 8px;
		overflow: hidden;

		:deep(.ql-container) {
			font-size: 14px;
			min-height: 300px;
		}

		:deep(.ql-toolbar) {
			border-bottom: 1px solid $gray-border;
		}

		:deep(.ql-editor) {
			padding: 12px;

			&.ql-blank::before {
				font-style: normal;
				color: #999;
			}
		}
	}

	// 响应式设计
	@media (max-width: 768px) {
		.forum-form-container {
			padding: 10px;

			.form-content {
				.form-card {
					:deep(.el-card__body) {
						padding: 20px;
					}

					.forum-form {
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