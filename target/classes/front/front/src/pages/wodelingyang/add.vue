<template>
	<div class="wodelingyang-form-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" to="/index/wodelingyang"><a>我的领养</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item3"><a href="javascript:void(0);">发布领养</a></el-breadcrumb-item>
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
							<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
						</svg>
						发布领养信息
					</h2>
				</div>

				<el-form
					ref="ruleForm"
					:model="ruleForm"
					:rules="rules"
					label-width="140px"
					class="wodelingyang-form">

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
						<el-form-item label="领养编号" prop="lingyangbianhao">
							<el-input
								v-model="ruleForm.lingyangbianhao"
								placeholder="请输入领养编号"
								clearable
								:disabled="ro.lingyangbianhao"
								prefix-icon="el-icon-key">
							</el-input>
						</el-form-item>
						<el-form-item label="宠物名称" prop="chongwumingcheng">
							<el-input
								v-model="ruleForm.chongwumingcheng"
								placeholder="请输入宠物名称"
								clearable
								:disabled="ro.chongwumingcheng"
								prefix-icon="el-icon-star-off">
							</el-input>
						</el-form-item>
						<el-form-item label="账号" prop="zhanghao">
							<el-input
								v-model="ruleForm.zhanghao"
								placeholder="账号"
								clearable
								:disabled="ro.zhanghao"
								prefix-icon="el-icon-user">
							</el-input>
						</el-form-item>
						<el-form-item label="姓名" prop="xingming">
							<el-input
								v-model="ruleForm.xingming"
								placeholder="请输入姓名"
								clearable
								:disabled="ro.xingming"
								prefix-icon="el-icon-user-solid">
							</el-input>
						</el-form-item>
					</div>

					<!-- 领养详情 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
								<polyline points="14 2 14 8 20 8"></polyline>
								<line x1="16" y1="13" x2="8" y2="13"></line>
								<line x1="16" y1="17" x2="8" y2="17"></line>
								<polyline points="10 9 9 9 8 9"></polyline>
							</svg>
							领养详情
						</h3>
						<el-form-item label="宠物近况" prop="chongwujinkuang">
							<el-input
								type="textarea"
								v-model="ruleForm.chongwujinkuang"
								placeholder="请描述宠物的近况..."
								:rows="4"
								clearable
								:disabled="ro.chongwujinkuang">
							</el-input>
						</el-form-item>
					</div>

					<!-- 媒体文件 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<rect x="2" y="2" width="20" height="20" rx="2.18" ry="2.18"></rect>
								<line x1="7" y1="2" x2="7" y2="22"></line>
								<line x1="17" y1="2" x2="17" y2="22"></line>
								<line x1="2" y1="12" x2="22" y2="12"></line>
								<line x1="2" y1="7" x2="7" y2="7"></line>
								<line x1="2" y1="17" x2="7" y2="17"></line>
								<line x1="17" y1="17" x2="22" y2="17"></line>
								<line x1="17" y1="7" x2="22" y2="7"></line>
							</svg>
							媒体文件
						</h3>
						<el-form-item label="宠物视频" v-if="type!='cross' || (type=='cross' && !ro.chongwushipin)" prop="chongwushipin">
							<file-upload
								tip="点击上传宠物视频"
								action="file/upload"
								:limit="1"
								:type="2"
								:multiple="true"
								:fileUrls="ruleForm.chongwushipin?ruleForm.chongwushipin:''"
								@change="chongwushipinUploadChange">
							</file-upload>
						</el-form-item>
						<el-form-item v-else label="宠物视频" prop="chongwushipin">
							<div class="video-preview" v-if="ruleForm.chongwushipin" @click="download(baseUrl + ruleForm.chongwushipin)">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<polygon points="5 3 19 12 5 21 5 3"></polygon>
								</svg>
								<span>点击预览视频</span>
							</div>
							<div class="no-video" v-else>
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<rect x="2" y="3" width="20" height="14" rx="2" ry="2"></rect>
									<line x1="8" y1="21" x2="16" y2="21"></line>
									<line x1="12" y1="17" x2="12" y2="21"></line>
								</svg>
								<span>暂无视频</span>
							</div>
						</el-form-item>
						<el-form-item label="上传时间" prop="shangchuanshijian">
							<el-date-picker
								:disabled="ro.shangchuanshijian"
								value-format="yyyy-MM-dd HH:mm:ss"
								v-model="ruleForm.shangchuanshijian"
								type="datetime"
								placeholder="选择上传时间">
							</el-date-picker>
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
						<el-button class="cancel-btn" @click="back">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polyline points="1 4 1 10 7 10"></polyline>
								<path d="M3.51 15a9 9 0 1 0 2.13-9.36L1 10"></path>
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
					lingyangbianhao : false,
					chongwumingcheng : false,
					zhanghao : false,
					xingming : false,
					chongwujinkuang : false,
					chongwushipin : false,
					shangchuanshijian : false,
				},
				type: '',
				userTableName: localStorage.getItem('UserTableName'),
				ruleForm: {
					lingyangbianhao: '',
					chongwumingcheng: '',
					zhanghao: '',
					xingming: '',
					chongwujinkuang: '',
					chongwushipin: '',
					shangchuanshijian: '',
				},
				submitting: false,
				rules: {
					lingyangbianhao: [
						{ required: true, message: '领养编号不能为空', trigger: 'blur' },
					],
					chongwumingcheng: [
						{ required: true, message: '宠物名称不能为空', trigger: 'blur' },
					],
					chongwujinkuang: [
						{ required: true, message: '宠物近况不能为空', trigger: 'blur' },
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
			this.ruleForm.shangchuanshijian = this.getCurDateTime()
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
						if(o=='lingyangbianhao'){
							this.ruleForm.lingyangbianhao = obj[o];
							this.ro.lingyangbianhao = true;
							continue;
						}
						if(o=='chongwumingcheng'){
							this.ruleForm.chongwumingcheng = obj[o];
							this.ro.chongwumingcheng = true;
							continue;
						}
						if(o=='zhanghao'){
							this.ruleForm.zhanghao = obj[o];
							this.ro.zhanghao = true;
							continue;
						}
						if(o=='xingming'){
							this.ruleForm.xingming = obj[o];
							this.ro.xingming = true;
							continue;
						}
						if(o=='chongwujinkuang'){
							this.ruleForm.chongwujinkuang = obj[o];
							this.ro.chongwujinkuang = true;
							continue;
						}
						if(o=='chongwushipin'){
							this.ruleForm.chongwushipin = obj[o];
							this.ro.chongwushipin = true;
							continue;
						}
						if(o=='shangchuanshijian'){
							this.ruleForm.shangchuanshijian = obj[o];
							this.ro.shangchuanshijian = true;
							continue;
						}
					}
				}else if(type=='edit'){
					this.info()
				}
				// 获取用户信息
				this.$http.get(this.userTableName + '/session', {emulateJSON: true}).then(res => {
					if (res.data.code == 0) {
						var json = res.data.data;
						if((json.zhanghao!=''&&json.zhanghao) || json.zhanghao==0){
							this.ruleForm.zhanghao = json.zhanghao;
							this.ro.zhanghao = true;
						}
						if((json.xingming!=''&&json.xingming) || json.xingming==0){
							this.ruleForm.xingming = json.xingming;
							this.ro.xingming = true;
						}
					}
				});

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
				this.$http.get(`wodelingyang/detail/${this.$route.query.id}`, {emulateJSON: true}).then(res => {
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


						await this.$http.post(`wodelingyang/${this.ruleForm.id?'update':this.centerType?'save':'add'}`, this.ruleForm).then(async res => {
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
			chongwushipinUploadChange(fileUrls) {
				this.ruleForm.chongwushipin = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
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

	.wodelingyang-form-container {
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

				.wodelingyang-form {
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

						:deep(.el-select) {
							.el-input__inner {
								&:focus {
									border-color: $primary-color;
								}
							}
						}

						:deep(.el-date-editor) {
							.el-input__inner {
								&:focus {
									border-color: $primary-color;
								}
							}
						}

						// 视频预览样式
						.video-preview {
							display: flex;
							align-items: center;
							justify-content: center;
							gap: 8px;
							padding: 20px;
							background: $gray-light;
							border-radius: 8px;
							cursor: pointer;
							transition: all 0.3s;

							svg {
								width: 24px;
								height: 24px;
								color: $primary-color;
							}

							span {
								color: $primary-color;
								font-weight: 500;
							}

							&:hover {
								background: #fff5ed;
							}
						}

						.no-video {
							display: flex;
							align-items: center;
							justify-content: center;
							gap: 8px;
							padding: 20px;
							background: $gray-light;
							border-radius: 8px;

							svg {
								width: 24px;
								height: 24px;
								color: $gray-text;
							}

							span {
								color: $gray-text;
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
		.wodelingyang-form-container {
			padding: 10px;

			.form-content {
				.form-card {
					:deep(.el-card__body) {
						padding: 20px;
					}

					.wodelingyang-form {
						.form-section {
							margin-bottom: 30px;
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