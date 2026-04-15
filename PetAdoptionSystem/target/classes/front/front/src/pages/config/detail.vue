<template>
	<div class="config-detail-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" :to="'/index/config?centerType=' + (centerType?'1':'0')"><a>{{item.name}}</el-breadcrumb-item>
				<el-breadcrumb-item class="item3"><a href="javascript:void(0);">详情</a></el-breadcrumb-item>
			</el-breadcrumb>
		</div>

		<!-- 返回按钮 -->
		<div v-if="centerType" class="back-section">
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
			<!-- 左侧：图片展示区 -->
			<div class="image-section">
				<div class="image-gallery" v-if="detailBanner.length">
					<div class="main-image">
						<img :src="swiperBigUrl" alt="轮播图" class="main-img" />
					</div>
					<div class="thumbnail-list">
						<div v-for="(item, index) in detailBanner" :key="index"
							 class="thumbnail-item"
							 :class="{ active: swiperBigUrl === (item.substr(0,4)=='http' ? item : baseUrl + item) }"
							 @click="swiperClick3(item.substr(0,4)=='http' ? item : baseUrl + item)">
							<img :src="item.substr(0,4)=='http' ? item : baseUrl + item" alt="缩略图" class="thumbnail-img" />
						</div>
					</div>
				</div>
				<div class="no-image" v-else>
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
						<circle cx="8.5" cy="8.5" r="1.5"></circle>
						<polyline points="21 15 16 10 5 21"></polyline>
					</svg>
					<span>暂无图片</span>
				</div>
			</div>

			<!-- 右侧：详细信息区 -->
			<div class="info-section">
				<!-- 标题区域 -->
				<div class="title-card">
					<h1 class="main-title">{{detail.name || '轮播图详情'}}</h1>
				</div>

				<!-- 基本信息 -->
				<div class="info-card">
					<h3 class="card-title">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<circle cx="12" cy="12" r="10"></circle>
							<line x1="12" y1="16" x2="12" y2="12"></line>
							<line x1="12" y1="8" x2="12.01" y2="8"></line>
						</svg>
						基本信息
					</h3>
					<div class="info-grid">
						<div class="info-item full-width">
							<span class="label">名称</span>
							<span class="value">{{detail.name || '未设置'}}</span>
						</div>
						<div class="info-item full-width">
							<span class="label">URL</span>
							<span class="value url-value">
								<a v-if="detail.url" :href="detail.url" target="_blank">{{detail.url}}</a>
								<span v-else>未设置</span>
							</span>
						</div>
					</div>
				</div>

				<!-- 操作按钮 -->
				<div class="action-buttons">
					<el-button class="edit-btn" v-if="btnAuth('config','修改')" @click="editClick">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
							<path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
						</svg>
						修改
					</el-button>
					<el-button class="delete-btn" v-if="btnAuth('config','删除')" @click="delClick">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<polyline points="3 6 5 6 21 6"></polyline>
							<path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
						</svg>
						删除
					</el-button>
				</div>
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
				tablename: 'config',
				baseUrl: '',
				breadcrumbItem: [
					{
						name: '轮播图管理'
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
					this.$router.push({path: '/index/config', query: params});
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
				this.$router.push(`/index/configAdd?type=edit&&id=${this.detail.id}`);
			},
			// 删除
			async delClick(){
				await this.$confirm('是否删除此轮播图？') .then(_ => {
					this.$http.post('config/delete', [this.detail.id]).then(async res => {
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

	.config-detail-container {
		max-width: 1400px;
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
			display: flex;
			gap: 30px;
			align-items: flex-start;

			// 左侧图片区
			.image-section {
				flex: 0 0 500px;
				background: $white;
				border-radius: $border-radius;
				padding: 20px;
				box-shadow: $shadow;

				.image-gallery {
					.main-image {
						width: 100%;
						height: 350px;
						border-radius: 8px;
						overflow: hidden;
						margin-bottom: 16px;
						background: $gray-light;
						display: flex;
						align-items: center;
						justify-content: center;

						.main-img {
							width: 100%;
							height: 100%;
							object-fit: cover;
						}
					}

					.thumbnail-list {
						display: flex;
						gap: 10px;
						overflow-x: auto;
						padding: 5px 0;

						&::-webkit-scrollbar {
							height: 6px;
						}

						&::-webkit-scrollbar-thumb {
							background: $gray-border;
							border-radius: 3px;
						}

						.thumbnail-item {
							flex: 0 0 80px;
							height: 80px;
							border-radius: 6px;
							overflow: hidden;
							cursor: pointer;
							border: 2px solid transparent;
							transition: all 0.3s;

							&:hover {
								border-color: $primary-light;
							}

							&.active {
								border-color: $primary-color;
							}

							.thumbnail-img {
								width: 100%;
								height: 100%;
								object-fit: cover;
							}
						}
					}
				}

				.no-image {
					display: flex;
					flex-direction: column;
					align-items: center;
					justify-content: center;
					height: 350px;
					color: $gray-text;
					background: $gray-light;
					border-radius: 8px;

					svg {
						width: 64px;
						height: 64px;
						margin-bottom: 16px;
						opacity: 0.5;
					}

					span {
						font-size: 16px;
					}
				}
			}

			// 右侧信息区
			.info-section {
				flex: 1;
				display: flex;
				flex-direction: column;
				gap: 20px;

				// 标题卡片
				.title-card {
					background: $white;
					border-radius: $border-radius;
					padding: 24px;
					box-shadow: $shadow;

					.main-title {
						font-size: 28px;
						font-weight: 600;
						color: #333;
						margin: 0;
					}
				}

				// 信息卡片
				.info-card {
					background: $white;
					border-radius: $border-radius;
					padding: 24px;
					box-shadow: $shadow;

					.card-title {
						display: flex;
						align-items: center;
						gap: 8px;
						font-size: 18px;
						font-weight: 600;
						color: #333;
						margin: 0 0 20px 0;
						padding-bottom: 12px;
						border-bottom: 1px solid $gray-light;

						svg {
							width: 20px;
							height: 20px;
							color: $primary-color;
						}
					}

					.info-grid {
						display: grid;
						grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
						gap: 16px;

						.info-item {
							display: flex;
							flex-direction: column;
							gap: 4px;

							&.full-width {
								grid-column: 1 / -1;
							}

							.label {
								font-size: 13px;
								color: $gray-text;
								font-weight: 500;
							}

							.value {
								font-size: 15px;
								color: #333;
								font-weight: 500;
								word-break: break-all;

								&.url-value {
									a {
										color: $primary-color;
										text-decoration: none;
										transition: color 0.3s;

										&:hover {
											color: $primary-dark;
											text-decoration: underline;
										}
									}
								}
							}
						}
					}
				}

				// 操作按钮
				.action-buttons {
					display: flex;
					gap: 12px;
					flex-wrap: wrap;
					padding: 20px;
					background: $white;
					border-radius: $border-radius;
					box-shadow: $shadow;

					.el-button {
						display: inline-flex;
						align-items: center;
						gap: 6px;
						padding: 10px 20px;
						border-radius: 6px;
						font-size: 14px;
						font-weight: 500;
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
						background: $danger-color;
						border-color: $danger-color;
						color: $white;

						&:hover {
							background: #f78989;
							border-color: #f78989;
						}
					}
				}
			}
		}
	}

	// 响应式设计
	@media (max-width: 1200px) {
		.config-detail-container {
			.main-content {
				flex-direction: column;

				.image-section {
					flex: 1;
					width: 100%;
				}

				.info-section {
					width: 100%;
				}
			}
		}
	}

	@media (max-width: 768px) {
		.config-detail-container {
			padding: 10px;

			.main-content {
				gap: 20px;

				.image-section {
					padding: 16px;

					.image-gallery {
						.main-image {
							height: 250px;
						}

						.thumbnail-list {
							.thumbnail-item {
								flex: 0 0 60px;
								height: 60px;
							}
						}
					}

					.no-image {
						height: 250px;
					}
				}

				.info-section {
					gap: 16px;

					.title-card,
					.info-card,
					.action-buttons {
						padding: 16px;
					}

					.title-card {
						.main-title {
							font-size: 24px;
						}
					}

					.info-card {
						.info-grid {
							grid-template-columns: 1fr;
						}
					}

					.action-buttons {
						.el-button {
							flex: 1;
							justify-content: center;
						}
					}
				}
			}
		}
	}
</style>