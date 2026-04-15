<template>
	<div class="adoption-form-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" :to="'/index/chongwulingyang?centerType=' + (centerType?'1':'0')"><a>宠物领养</a></el-breadcrumb-item>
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
						{{type=='edit'?'编辑领养申请':'新增领养申请'}}
					</h2>
				</div>

				<el-form
					ref="ruleForm"
					:model="ruleForm"
					:rules="rules"
					label-width="120px"
					class="adoption-form"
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
						<el-row :gutter="20">
							<el-col :span="12">
								<el-form-item label="领养编号" prop="lingyangbianhao">
									<el-input
										v-model="ruleForm.lingyangbianhao"
										placeholder="系统自动生成"
										disabled
										prefix-icon="el-icon-postcard">
									</el-input>
								</el-form-item>
							</el-col>
							<el-col :span="12">
								<el-form-item label="申请时间" prop="shenqingshijian">
									<el-date-picker
										v-model="ruleForm.shenqingshijian"
										type="datetime"
										placeholder="选择申请时间"
										value-format="yyyy-MM-dd HH:mm:ss"
										style="width: 100%">
									</el-date-picker>
								</el-form-item>
							</el-col>
						</el-row>
					</div>

					<!-- 宠物信息 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M4 9h16v12a1 1 0 0 1-1 1H5a1 1 0 0 1-1-1V9z"></path>
								<path d="M9 9V3h6v6"></path>
								<circle cx="9" cy="13" r="1"></circle>
								<circle cx="15" cy="13" r="1"></circle>
							</svg>
							宠物信息
						</h3>
						<el-row :gutter="20">
							<el-col :span="12">
								<el-form-item label="宠物名称" prop="chongwumingcheng">
									<el-input
										v-model="ruleForm.chongwumingcheng"
										placeholder="请输入宠物名称"
										clearable
										prefix-icon="el-icon-star-off">
									</el-input>
								</el-form-item>
							</el-col>
							<el-col :span="12">
								<el-form-item label="宠物品种" prop="chongwupinzhong">
									<el-input
										v-model="ruleForm.chongwupinzhong"
										placeholder="请输入宠物品种"
										clearable
										prefix-icon="el-icon-bangzhu">
									</el-input>
								</el-form-item>
							</el-col>
						</el-row>
						<el-row :gutter="20">
							<el-col :span="12">
								<el-form-item label="性别" prop="xingbie">
									<el-select
										v-model="ruleForm.xingbie"
										placeholder="请选择性别"
										style="width: 100%">
										<el-option label="公" value="公"></el-option>
										<el-option label="母" value="母"></el-option>
									</el-select>
								</el-form-item>
							</el-col>
							<el-col :span="12">
								<el-form-item label="年龄" prop="nianling">
									<el-input
										v-model="ruleForm.nianling"
										placeholder="请输入年龄"
										clearable
										prefix-icon="el-icon-time">
									</el-input>
								</el-form-item>
							</el-col>
						</el-row>
						<el-form-item label="宠物图片" prop="chongwutupian" v-if="type!='cross' || (type=='cross' && !ro.chongwutupian)">
							<file-upload
								tip="点击上传宠物图片，最多3张"
								action="file/upload"
								:limit="3"
								:multiple="true"
								:fileUrls="ruleForm.chongwutupian?ruleForm.chongwutupian:''"
								@change="chongwutupianUploadChange"
								class="upload-component">
							</file-upload>
						</el-form-item>
						<el-form-item v-else label="宠物图片" prop="chongwutupian">
							<div class="image-preview">
								<img v-if="ruleForm.chongwutupian.substring(0,4)=='http'"
									class="preview-img"
									:src="ruleForm.chongwutupian.split(',')[0]">
								<img v-else
									class="preview-img"
									v-for="(item,index) in ruleForm.chongwutupian.split(',')"
									:key="index"
									:src="baseUrl+item">
							</div>
						</el-form-item>
					</div>

					<!-- 发布人信息 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
								<circle cx="12" cy="7" r="4"></circle>
							</svg>
							发布人信息
						</h3>
						<el-row :gutter="20">
							<el-col :span="12">
								<el-form-item label="发布人账号" prop="zhanghao">
									<el-input
										v-model="ruleForm.zhanghao"
										placeholder="请输入发布人账号"
										clearable
										prefix-icon="el-icon-user">
									</el-input>
								</el-form-item>
							</el-col>
							<el-col :span="12">
								<el-form-item label="发布人姓名" prop="xingming">
									<el-input
										v-model="ruleForm.xingming"
										placeholder="请输入发布人姓名"
										clearable
										prefix-icon="el-icon-user-solid">
									</el-input>
								</el-form-item>
							</el-col>
						</el-row>
					</div>

					<!-- 领养人信息 -->
					<div class="form-section">
						<h3 class="section-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
								<circle cx="8.5" cy="7" r="4"></circle>
								<line x1="20" y1="8" x2="20" y2="14"></line>
								<line x1="23" y1="11" x2="17" y2="11"></line>
							</svg>
							领养人信息
						</h3>
						<el-row :gutter="20">
							<el-col :span="12">
								<el-form-item label="领养人账号" prop="lingyangrenzhanghao">
									<el-input
										v-model="ruleForm.lingyangrenzhanghao"
										placeholder="请输入领养人账号"
										:disabled="ro.lingyangrenzhanghao"
										clearable
										prefix-icon="el-icon-user">
									</el-input>
								</el-form-item>
							</el-col>
							<el-col :span="12">
								<el-form-item label="领养人姓名" prop="lingyangrenxingming">
									<el-input
										v-model="ruleForm.lingyangrenxingming"
										placeholder="请输入领养人姓名"
										:disabled="ro.lingyangrenxingming"
										clearable
										prefix-icon="el-icon-user-solid">
									</el-input>
								</el-form-item>
							</el-col>
						</el-row>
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
					lingyangbianhao : false,
					chongwumingcheng : false,
					chongwupinzhong : false,
					chongwutupian : false,
					xingbie : false,
					nianling : false,
					zhanghao : false,
					xingming : false,
					shenqingshijian : false,
					lingyangrenzhanghao : false,
					lingyangrenxingming : false,
					sfsh : false,
					shhf : false,
				},
				type: '',
				userTableName: localStorage.getItem('UserTableName'),
				ruleForm: {
					lingyangbianhao: this.getUUID(),
					chongwumingcheng: '',
					chongwupinzhong: '',
					chongwutupian: '',
					xingbie: '',
					nianling: '',
					zhanghao: '',
					xingming: '',
					shenqingshijian: '',
					lingyangrenzhanghao: '',
					lingyangrenxingming: '',
				},
				rules: {
					chongwumingcheng: [
						{ required: true, message: '请输入宠物名称', trigger: 'blur' }
					],
					chongwupinzhong: [
						{ required: true, message: '请输入宠物品种', trigger: 'blur' }
					],
					xingbie: [
						{ required: true, message: '请选择性别', trigger: 'change' }
					],
					nianling: [
						{ required: true, message: '请输入年龄', trigger: 'blur' }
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
			this.ruleForm.shenqingshijian = this.getCurDateTime()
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
						if(o=='chongwupinzhong'){
							this.ruleForm.chongwupinzhong = obj[o];
							this.ro.chongwupinzhong = true;
							continue;
						}
						if(o=='chongwutupian'){
							this.ruleForm.chongwutupian = obj[o]?obj[o].split(",")[0]:'';
							this.ro.chongwutupian = true;
							continue;
						}
						if(o=='xingbie'){
							this.ruleForm.xingbie = obj[o];
							this.ro.xingbie = true;
							continue;
						}
						if(o=='nianling'){
							this.ruleForm.nianling = obj[o];
							this.ro.nianling = true;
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
						if(o=='shenqingshijian'){
							this.ruleForm.shenqingshijian = obj[o];
							this.ro.shenqingshijian = true;
							continue;
						}
						if(o=='lingyangrenzhanghao'){
							this.ruleForm.lingyangrenzhanghao = obj[o];
							this.ro.lingyangrenzhanghao = true;
							continue;
						}
						if(o=='lingyangrenxingming'){
							this.ruleForm.lingyangrenxingming = obj[o];
							this.ro.lingyangrenxingming = true;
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
							this.ruleForm.lingyangrenzhanghao = json.zhanghao;
							this.ro.lingyangrenzhanghao = true;
						}
						if((json.xingming!=''&&json.xingming) || json.xingming==0){
							this.ruleForm.lingyangrenxingming = json.xingming;
							this.ro.lingyangrenxingming = true;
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
				this.$http.get(`chongwulingyang/detail/${this.$route.query.id}`, {emulateJSON: true}).then(res => {
					if (res.data.code == 0) {
						this.ruleForm = res.data.data;
					}
				});
			},
			// 提交
			async onSubmit() {
				this.submitting = true;
				if(this.ruleForm.lingyangbianhao){
					this.ruleForm.lingyangbianhao = String(this.ruleForm.lingyangbianhao)
				}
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

						await this.$http.post(`chongwulingyang/${this.ruleForm.id?'update':this.centerType?'save':'add'}`, this.ruleForm).then(async res => {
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
			chongwutupianUploadChange(fileUrls) {
				this.ruleForm.chongwutupian = fileUrls.replace(new RegExp(this.$config.baseUrl,"g"),"");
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

	.adoption-form-container {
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

				.adoption-form {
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

						:deep(.el-date-editor) {
							.el-input__inner {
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
		.adoption-form-container {
			padding: 10px;

			.form-content {
				.form-card {
					:deep(.el-card__body) {
						padding: 20px;
					}

					.adoption-form {
						.form-section {
							margin-bottom: 30px;

							:deep(.el-col) {
								&:not(:last-child) {
									margin-bottom: 15px;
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