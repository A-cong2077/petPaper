<template>
	<div class="forumreport-detail-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" :to="'/index/forumreport?centerType=' + (centerType?'1':'0')"><a>领养交流区举报</a></el-breadcrumb-item>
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
				<!-- 举报信息卡片 -->
				<el-card class="info-card" shadow="hover">
					<div slot="header" class="card-header">
						<h3 class="card-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
							</svg>
							举报详情
						</h3>
						<span class="report-status" :class="getStatusClass(detail.status)">{{detail.status || '未处理'}}</span>
					</div>

					<div class="info-grid">
						<div class="info-item">
							<span class="label">帖子标题</span>
							<span class="value">{{detail.title || '-'}}</span>
						</div>
						<div class="info-item">
							<span class="label">论坛ID</span>
							<span class="value">{{detail.forumid || '-'}}</span>
						</div>
						<div class="info-item">
							<span class="label">举报类型</span>
							<span class="value">{{detail.reporttype || '主题帖举报'}}</span>
						</div>
						<div class="info-item full-width">
							<span class="label">举报原因</span>
							<div class="value content">{{detail.reason || '-'}}</div>
						</div>
						<div class="info-item full-width" v-if="detail.handleadvise">
							<span class="label">处理建议</span>
							<div class="value content">{{detail.handleadvise}}</div>
						</div>
					</div>
				</el-card>

				<!-- 用户信息卡片 -->
				<el-card class="info-card" shadow="hover">
					<div slot="header" class="card-header">
						<h3 class="card-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
								<circle cx="12" cy="7" r="4"></circle>
							</svg>
							举报用户
						</h3>
					</div>

					<div class="user-info">
						<div class="user-item">
							<div class="user-avatar">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
									<circle cx="12" cy="7" r="4"></circle>
								</svg>
							</div>
							<div class="user-details">
								<span class="user-name">{{detail.username || '-'}}</span>
								<span class="user-role">举报人</span>
							</div>
						</div>

						<div class="vs-icon">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<circle cx="12" cy="12" r="10"></circle>
								<line x1="8" y1="12" x2="16" y2="12"></line>
							</svg>
						</div>

						<div class="user-item" v-if="detail.reportedusername">
							<div class="user-avatar">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
									<circle cx="8.5" cy="7" r="4"></circle>
								</svg>
							</div>
							<div class="user-details">
								<span class="user-name">{{detail.reportedusername}}</span>
								<span class="user-role">被举报人</span>
							</div>
						</div>
					</div>
				</el-card>

				<!-- 证据图片卡片 -->
				<el-card class="info-card" shadow="hover" v-if="detail.picture">
					<div slot="header" class="card-header">
						<h3 class="card-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
								<circle cx="8.5" cy="8.5" r="1.5"></circle>
								<polyline points="21 15 16 10 5 21"></polyline>
							</svg>
							证据图片
						</h3>
					</div>

					<div class="image-gallery">
						<div class="gallery-main" @click="imgPreView(baseUrl + detail.picture.split(',')[0])">
							<img :src="baseUrl + detail.picture.split(',')[0]" :alt="detail.title" />
						</div>
						<div class="gallery-thumbnails" v-if="detail.picture.split(',').length > 1">
							<div v-for="(img, index) in detail.picture.split(',')"
								 :key="index"
								 class="thumbnail"
								 :class="{ active: index === 0 }"
								 @click="imgPreView(baseUrl + img)">
								<img :src="baseUrl + img" :alt="`证据图片${index+1}`" />
							</div>
						</div>
					</div>
				</el-card>
			</div>

			<!-- 操作按钮 -->
			<div class="action-buttons">
				<el-button v-if="btnAuth('forumreport','修改')" class="edit-btn" @click="editClick">
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
						<path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
					</svg>
					修改
				</el-button>
				<el-button v-if="btnAuth('forumreport','删除')" class="delete-btn" type="danger" @click="delClick">
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<polyline points="3 6 5 6 21 6"></polyline>
						<path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
					</svg>
					删除
				</el-button>
			</div>
		</div>

		<!-- 图片预览对话框 -->
		<el-dialog title="预览图" :visible.sync="previewVisible" width="50%" class="preview-dialog">
			<img :src="previewImg" alt="" style="width: 100%;">
		</el-dialog>
	</div>


		

					</div>
	</div>
</template>

<script>
	import axios from 'axios'
	import Swiper from "swiper";
	export default {
		//数据集合
		data() {
			return {
				tablename: 'forumreport',
				baseUrl: '',
				breadcrumbItem: [
					{
						name: '领养交流区举报'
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
					this.$router.push({path: '/index/forumreport', query: params});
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
			// 获取状态样式类
			getStatusClass(status) {
				switch(status) {
					case '处理中':
						return 'status-processing';
					case '已处理':
						return 'status-processed';
					default:
						return 'status-pending';
				}
			},
			// 修改
			editClick(){
				this.$router.push(`/index/forumreportAdd?type=edit&&id=${this.detail.id}`);
			},
			// 删除
			async delClick(){
				await this.$confirm('是否删除此领养交流区举报？') .then(_ => {
					this.$http.post('forumreport/delete', [this.detail.id]).then(async res => {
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

	.forumreport-detail-container {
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

				.info-card {
					border-radius: $border-radius;
					overflow: hidden;

					.card-header {
						display: flex;
						justify-content: space-between;
						align-items: center;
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

						.report-status {
							padding: 6px 12px;
							border-radius: 12px;
							font-size: 13px;
							font-weight: 500;

							&.status-pending {
								background: #f0f0f0;
								color: #666;
							}

							&.status-processing {
								background: #fff7e6;
								color: $warning-color;
							}

							&.status-processed {
								background: #f0f9ff;
								color: $primary-color;
							}
						}
					}

					:deep(.el-card__body) {
						padding: 24px;
					}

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
								font-size: 16px;
								color: #333;
								font-weight: 400;
								word-break: break-all;

								&.content {
									line-height: 1.6;
									white-space: pre-wrap;
									background: $gray-light;
									padding: 12px;
									border-radius: 8px;
								}
							}
						}
					}

					.user-info {
						display: flex;
						align-items: center;
						justify-content: space-between;
						gap: 20px;

						.user-item {
							display: flex;
							align-items: center;
							gap: 12px;
							flex: 1;

							.user-avatar {
								width: 50px;
								height: 50px;
								border-radius: 50%;
								background: $gray-light;
								display: flex;
								align-items: center;
								justify-content: center;

								svg {
									width: 24px;
									height: 24px;
									color: $gray-text;
								}
							}

							.user-details {
								display: flex;
								flex-direction: column;
								gap: 4px;

								.user-name {
									font-size: 16px;
									font-weight: 600;
									color: #333;
								}

								.user-role {
									font-size: 13px;
									color: $gray-text;
								}
							}
						}

						.vs-icon {
							width: 40px;
							height: 40px;
							background: $primary-light;
							border-radius: 50%;
							display: flex;
							align-items: center;
							justify-content: center;
							flex-shrink: 0;

							svg {
								width: 20px;
								height: 20px;
								color: $white;
							}
						}
					}

					.image-gallery {
						.gallery-main {
							margin-bottom: 16px;
							cursor: pointer;
							border-radius: $border-radius;
							overflow: hidden;
							border: 1px solid $gray-border;

							img {
								width: 100%;
								height: 300px;
								object-fit: cover;
								transition: transform 0.3s;

								&:hover {
									transform: scale(1.05);
								}
							}
						}

						.gallery-thumbnails {
							display: flex;
							gap: 10px;
							flex-wrap: wrap;

							.thumbnail {
								width: 80px;
								height: 80px;
								border-radius: 8px;
								overflow: hidden;
								cursor: pointer;
								border: 2px solid transparent;
								transition: all 0.3s;

								&:hover,
								&.active {
									border-color: $primary-color;
								}

								img {
									width: 100%;
									height: 100%;
									object-fit: cover;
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
		.forumreport-detail-container {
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
							}
						}

						.user-info {
							flex-direction: column;
							gap: 16px;

							.vs-icon {
								transform: rotate(90deg);
							}
						}

						.image-gallery {
							.gallery-main img {
								height: 200px;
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
