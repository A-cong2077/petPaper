<template>
	<div class="wodelingyang-detail-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" :to="'/index/wodelingyang?centerType=' + (centerType?'1':'0')"><a>我的领养</a></el-breadcrumb-item>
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
				<!-- 领养信息卡片 -->
				<el-card class="info-card" shadow="hover">
					<div slot="header" class="card-header">
						<h3 class="card-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
							</svg>
							领养信息
						</h3>
					</div>

					<div class="info-grid">
						<div class="info-item full-width">
							<span class="label">领养编号</span>
							<div class="value id-value">{{detail.lingyangbianhao}}</div>
						</div>
						<div class="info-item">
							<span class="label">宠物名称</span>
							<div class="value">{{detail.chongwumingcheng}}</div>
						</div>
						<div class="info-item">
							<span class="label">账号</span>
							<div class="value">{{detail.zhanghao}}</div>
						</div>
						<div class="info-item">
							<span class="label">姓名</span>
							<div class="value">{{detail.xingming}}</div>
						</div>
						<div class="info-item full-width">
							<span class="label">宠物近况</span>
							<div class="value description">{{detail.chongwujinkuang}}</div>
						</div>
						<div class="info-item">
							<span class="label">上传时间</span>
							<div class="value">{{detail.shangchuanshijian}}</div>
						</div>
					</div>
				</el-card>

				<!-- 宠物视频卡片 -->
				<el-card class="video-card" shadow="hover" v-if="detail.chongwushipin">
					<div slot="header" class="card-header">
						<h3 class="card-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<rect x="2" y="3" width="20" height="14" rx="2" ry="2"></rect>
								<line x1="8" y1="21" x2="16" y2="21"></line>
								<line x1="12" y1="17" x2="12" y2="21"></line>
							</svg>
							宠物视频
						</h3>
					</div>
					<div class="video-container">
						<video
							ref="chongwushipin"
							:src="baseUrl + detail.chongwushipin"
							controls="controls"
							preload="metadata"
							class="video-player">
							您的浏览器不支持视频播放
						</video>
					</div>
				</el-card>

				<!-- 图片展示区域 -->
				<div class="swiper-section" v-if="detailBanner.length">
					<div class="image-gallery">
						<div class="main-image">
							<img
								id="mainImage"
								:src="swiperBigUrl"
								class="main-img"
								alt="宠物图片">
						</div>
						<div class="thumbnail-list">
							<div
								v-for="(item, index) in detailBanner"
								:key="index"
								class="thumbnail-item"
								:class="{ active: swiperBigUrl === (item.substr(0,4)=='http' ? item : baseUrl + item) }"
								@click="swiperClick3(item.substr(0,4)=='http' ? item : baseUrl + item)">
								<img
									:src="item.substr(0,4)=='http' ? item : baseUrl + item"
									class="thumbnail-img"
									alt="缩略图">
							</div>
						</div>
					</div>
				</div>
			</div>

			<!-- 操作按钮 -->
			<div class="action-buttons">
				<el-button v-if="btnAuth('wodelingyang','修改')" class="edit-btn" @click="editClick">
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
						<path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
					</svg>
					修改
				</el-button>
				<el-button v-if="btnAuth('wodelingyang','删除')" class="delete-btn" type="danger" @click="delClick">
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<polyline points="3 6 5 6 21 6"></polyline>
						<path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
					</svg>
					删除
				</el-button>
			</div>
		</div>

		<!-- 图片预览对话框 -->
		<el-dialog title="图片预览" :visible.sync="previewVisible" width="50%" class="preview-dialog" v-if="detailBanner.length">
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
				tablename: 'wodelingyang',
				baseUrl: '',
				breadcrumbItem: [
					{
						name: '我的领养'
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
				shareUrl: location.href,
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
						this.title = this.detail.lingyangbianhao;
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
					this.$router.push({path: '/index/wodelingyang', query: params});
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
				this.$router.push(`/index/wodelingyangAdd?type=edit&&id=${this.detail.id}`);
			},
			// 删除
			async delClick(){
				await this.$confirm('是否删除此领养信息？') .then(_ => {
					this.$http.post('wodelingyang/delete', [this.detail.id]).then(async res => {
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

	.wodelingyang-detail-container {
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

				.info-card, .video-card {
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
								font-size: 16px;
								color: #333;
								font-weight: 500;
								word-break: break-all;

								&.id-value {
									font-size: 24px;
									font-weight: 600;
									color: $primary-color;
								}

								&.description {
									line-height: 1.6;
									white-space: pre-wrap;
								}
							}
						}
					}
				}

				.video-card {
					.video-container {
						video {
							width: 100%;
							max-height: 400px;
							border-radius: $border-radius;
							background: #000;
						}
					}
				}

				.swiper-section {
					grid-column: span 2;
					background: $white;
					border-radius: $border-radius;
					padding: 24px;
					box-shadow: $shadow;

					.image-gallery {
						display: grid;
						grid-template-columns: 1fr 200px;
						gap: 20px;

						.main-image {
							.main-img {
								width: 100%;
								height: 400px;
								object-fit: cover;
								border-radius: $border-radius;
								box-shadow: $shadow;
							}
						}

						.thumbnail-list {
							display: flex;
							flex-direction: column;
							gap: 10px;
							max-height: 400px;
							overflow-y: auto;

							.thumbnail-item {
								cursor: pointer;
								border-radius: 8px;
								overflow: hidden;
								transition: all 0.3s;
								border: 2px solid transparent;

								&:hover {
									border-color: $primary-light;
								}

								&.active {
									border-color: $primary-color;
								}

								.thumbnail-img {
									width: 100%;
									height: 80px;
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
	@media (max-width: 1200px) {
		.wodelingyang-detail-container {
			.detail-content {
				.detail-grid {
					.swiper-section {
						.image-gallery {
							grid-template-columns: 1fr;

							.thumbnail-list {
								display: grid;
								grid-template-columns: repeat(auto-fill, minmax(80px, 1fr));
								gap: 10px;
								max-height: none;

								.thumbnail-item {
									.thumbnail-img {
										height: 60px;
									}
								}
							}
						}
					}
				}
			}
		}
	}

	@media (max-width: 768px) {
		.wodelingyang-detail-container {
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
									&.id-value {
										font-size: 20px;
									}
								}
							}
						}
					}

					.video-card {
						:deep(.el-card__body) {
							padding: 16px;
						}

						.video-container {
							video {
								max-height: 250px;
							}
						}
					}

					.swiper-section {
						:deep(.el-card__body) {
							padding: 16px;
						}

						.image-gallery {
							.main-image {
								.main-img {
									height: 250px;
								}
							}
						}
					}
				}

				.action-buttons {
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
</style>