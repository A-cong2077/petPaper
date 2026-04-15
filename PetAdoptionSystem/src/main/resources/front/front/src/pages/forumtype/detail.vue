<template>
	<div class="forumtype-detail-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" :to="'/index/forumtype?centerType=' + (centerType?'1':'0')"><a>领养交流区分类</a></el-breadcrumb-item>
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

		<!-- 详情内容 -->
		<div class="detail-content">
			<div class="detail-grid">
				<!-- 分类信息卡片 -->
				<el-card class="info-card" shadow="hover">
					<div slot="header" class="card-header">
						<h3 class="card-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M3 3h18v18H3V3zm16 16H5V5h14v14z"></path>
								<path d="M8 12h8"></path>
								<path d="M12 8v8"></path>
								<circle cx="12" cy="12" r="2"></circle>
							</svg>
							分类详情
						</h3>
					</div>

					<div class="info-grid">
						<div class="info-item full-width">
							<span class="label">分类名称</span>
							<div class="value typename-value">{{detail.typename}}</div>
						</div>
					</div>
				</el-card>

				<!-- 统计信息卡片 -->
				<el-card class="stats-card" shadow="hover">
					<div slot="header" class="card-header">
						<h3 class="card-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
							</svg>
							分类统计
						</h3>
					</div>

					<div class="stats-grid">
						<div class="stat-item">
							<div class="stat-icon">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
									<circle cx="9" cy="7" r="4"></circle>
									<path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
									<path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
								</svg>
							</div>
							<div class="stat-content">
								<div class="stat-value">活跃用户</div>
								<div class="stat-desc">查看该分类的用户数量</div>
							</div>
						</div>
						<div class="stat-item">
							<div class="stat-icon">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
									<polyline points="14 2 14 8 20 8"></polyline>
									<line x1="16" y1="13" x2="8" y2="13"></line>
									<line x1="16" y1="17" x2="8" y2="17"></line>
								</svg>
							</div>
							<div class="stat-content">
								<div class="stat-value">帖子数量</div>
								<div class="stat-desc">该分类下的帖子总数</div>
							</div>
						</div>
					</div>
				</el-card>
			</div>

			<!-- 操作按钮 -->
			<div class="action-buttons">
				<el-button v-if="btnAuth('forumtype','修改')" class="edit-btn" @click="editClick">
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
						<path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
					</svg>
					修改
				</el-button>
				<el-button v-if="btnAuth('forumtype','删除')" class="delete-btn" type="danger" @click="delClick">
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<polyline points="3 6 5 6 21 6"></polyline>
						<path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
					</svg>
					删除
				</el-button>
			</div>
		</div>

		<!-- 图片预览对话框 -->
		<el-dialog title="预览图" :visible.sync="previewVisible" width="50%" class="preview-dialog" v-if="detailBanner.length">
			<img :src="previewImg" alt="" style="width: 100%;">
		</el-dialog>
	</div>
</template>

<script>
	import axios from 'axios'
	import Swiper from "swiper";
	export default {
		//数据集合
		data() {
			return {
				tablename: 'forumtype',
				baseUrl: '',
				breadcrumbItem: [
					{
						name: '领养交流区类型'
					}
				],
				title: '',
				detailBanner: [],
				userid: Number(localStorage.getItem('frontUserid')),
				id: 0,
				detail: {},
				tabsNum: 0,
				activeName: 'first',
				total: 1,
				pageSize: 10,
				totalPage: 1,
				buynumber: 1,
				centerType: false,
				storeupType: false,
				swiperBigUrl: null,
				previewImg: '',
				previewVisible: false,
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
				this.swiperBigUrl = src
			},
			imgPreView(url) {
				this.previewImg = url
				this.previewVisible = true
			},
			init() {
				this.id = this.$route.query.id
				this.baseUrl = this.$config.baseUrl;
				this.$http.get(this.tablename + '/detail/'  + this.id, {}).then(res => {
					if (res.data.code == 0) {
						this.detail = res.data.data;
						this.$forceUpdate();
						if(localStorage.getItem('frontToken')){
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
			curChange(page) {
				this.getDiscussList(page);
			},
			prevClick(page) {
				this.getDiscussList(page);
			},
			nextClick(page) {
				this.getDiscussList(page);
			},
			sizeChange(size){
				this.pageSize = size
				this.getDiscussList(1);
			},
			// 返回按钮
			backClick(){
				if(this.storeupType){
					history.back()
				}else{
					let params = {}
					if(this.centerType){
						params.centerType = 1
					}
					this.$router.push({path: '/index/forumtype', query: params});
				}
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

			// 权限判断
			btnAuth(tableName,key){
				if(this.centerType){
					return this.isBackAuth(tableName,key)
				}else{
					return this.isAuth(tableName,key)
				}
			},
			// 修改
			editClick(){
				this.$router.push(`/index/forumtypeAdd?type=edit&&id=${this.detail.id}`);
			},
			// 删除
			async delClick(){
				await this.$confirm('是否删除此领养交流区类型？') .then(_ => {
					this.$http.post('forumtype/delete', [this.detail.id]).then(async res => {
						if (res.data.code == 0) {
							this.$message({
								type: 'success',
								message: '删除成功!',
								duration: 1500,
								onClose: () => {
									history.back()
								}
							});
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

	.forumtype-detail-container {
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

		// 详情内容
		.detail-content {
			.detail-grid {
				display: grid;
				grid-template-columns: 1fr;
				gap: 24px;
				margin-bottom: 30px;

				.info-card, .stats-card {
					border-radius: $border-radius;
					overflow: hidden;

					.card-header {
						padding: 0;
						border: none;
						background: $white;

						.card-title {
							display: flex;
							align-items: center;
							gap: 10px;
							margin: 0;
							font-size: 18px;
							font-weight: 600;
							color: #333;

							svg {
								width: 20px;
								height: 20px;
								color: $primary-color;
							}
						}
					}

					:deep(.el-card__body) {
						padding: 24px;
					}
				}

				.info-card {
					.info-grid {
						display: grid;
						grid-template-columns: repeat(2, 1fr);
						gap: 20px;

						.info-item {
							display: flex;
							flex-direction: column;
							gap: 8px;

							&.full-width {
								grid-column: span 2;
							}

							.label {
								font-size: 14px;
								color: $gray-text;
								font-weight: 500;
							}

							.value {
								font-size: 24px;
								color: #333;
								font-weight: 600;
								word-break: break-all;

								&.typename-value {
									font-size: 28px;
									color: $primary-color;
								}
							}
						}
					}
				}

				.stats-card {
					.stats-grid {
						display: grid;
						grid-template-columns: repeat(2, 1fr);
						gap: 24px;

						.stat-item {
							display: flex;
							align-items: center;
							gap: 16px;
							padding: 20px;
							background: $gray-light;
							border-radius: $border-radius;
							transition: all 0.3s;

							&:hover {
								transform: translateY(-2px);
								box-shadow: $shadow;
							}

							.stat-icon {
								width: 50px;
								height: 50px;
								background: linear-gradient(135deg, $primary-light, $primary-color);
								border-radius: 50%;
								display: flex;
								align-items: center;
								justify-content: center;

								svg {
									width: 24px;
									height: 24px;
									color: $white;
								}
							}

							.stat-content {
								flex: 1;

								.stat-value {
									font-size: 16px;
									font-weight: 600;
									color: #333;
									margin-bottom: 4px;
								}

								.stat-desc {
									font-size: 13px;
									color: $gray-text;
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
				justify-content: center;

				.el-button {
					display: inline-flex;
					align-items: center;
					gap: 8px;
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

				.edit-btn {
					background: $primary-color;
					border-color: $primary-color;
					color: $white;

					&:hover {
						background: $primary-dark;
						border-color: $primary-dark;
					}
				}

				.delete-btn {
					&:hover {
						opacity: 0.8;
					}
				}
			}
		}
	}

	// 响应式设计
	@media (max-width: 768px) {
		.forumtype-detail-container {
			padding: 10px;

			.detail-content {
				.detail-grid {
					gap: 16px;

					.info-card {
						:deep(.el-card__body) {
							padding: 16px;
						}

						.info-grid {
							grid-template-columns: 1fr;
							gap: 16px;

							.info-item {
								&.full-width {
									grid-column: span 1;
								}

								.value {
									&.typename-value {
										font-size: 24px;
									}
								}
							}
						}
					}

					.stats-card {
						:deep(.el-card__body) {
							padding: 16px;
						}

						.stats-grid {
							grid-template-columns: 1fr;
							gap: 16px;

							.stat-item {
								padding: 16px;

								.stat-icon {
									width: 40px;
									height: 40px;

									svg {
										width: 20px;
										height: 20px;
									}
								}
							}
						}
					}
				}

				.action-buttons {
					.el-button {
						width: 100%;
					}
				}
			}
		}
	}
</style>