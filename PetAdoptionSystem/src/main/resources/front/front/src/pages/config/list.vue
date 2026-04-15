<template>
	<div class="config-list-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" v-for="(item, index) in breadcrumbItem" :key="index"><a>{{item.name}}</a></el-breadcrumb-item>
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
			<!-- 搜索和筛选区域 -->
			<div class="filter-section">
				<div class="search-card">
					<el-form :inline="true" :model="formSearch" class="search-form">
						<el-form-item class="search-item">
							<div class="search-wrapper">
								<svg class="search-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<circle cx="11" cy="11" r="8"></circle>
									<path d="m21 21-4.35-4.35"></path>
								</svg>
								<el-input
									v-model="formSearch.name"
									placeholder="搜索轮播图名称..."
									@keydown.enter.native="getList(1, curFenlei)"
									clearable
									class="search-input">
								</el-input>
							</div>
						</el-form-item>
						<el-button class="search-btn" type="primary" @click="getList(1, curFenlei)">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<circle cx="11" cy="11" r="8"></circle>
								<path d="m21 21-4.35-4.35"></path>
							</svg>
							查询
						</el-button>
						<el-button class="add-btn" v-if="btnAuth('config','新增')" @click="add('/index/configAdd')">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<line x1="12" y1="5" x2="12" y2="19"></line>
								<line x1="5" y1="12" x2="19" y2="12"></line>
							</svg>
							添加轮播图
						</el-button>
					</el-form>
				</div>
			</div>

			<!-- 轮播图列表 -->
			<div class="config-list">
				<div class="config-grid">
					<div v-for="(item,index) in dataList" :key="index" class="config-card" @click="toDetail(item)">
						<div class="config-image-container">
							<div class="carousel-placeholder">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
									<circle cx="8.5" cy="8.5" r="1.5"></circle>
									<polyline points="21 15 16 10 5 21"></polyline>
								</svg>
							</div>
							<div class="carousel-overlay">
								<span class="carousel-type">轮播图</span>
							</div>
						</div>
						<div class="config-info">
							<h3 class="config-title">{{item.name}}</h3>
							<div class="config-details">
								<div class="detail-item">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<path d="M10 13a5 5 0 0 0 7.54.54l3-3a5 5 0 0 0-7.07-7.07l-1.72 1.71"></path>
										<path d="M14 11a5 5 0 0 0-7.54-.54l-3 3a5 5 0 0 0 7.07 7.07l1.71-1.71"></path>
									</svg>
									<span class="label">URL：</span>
									<span class="value">{{item.url || '未设置'}}</span>
								</div>
							</div>
						</div>
						<div class="config-footer">
							<div class="date-info">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
									<line x1="16" y1="2" x2="16" y2="6"></line>
									<line x1="8" y1="2" x2="8" y2="6"></line>
									<line x1="3" y1="10" x2="21" y2="10"></line>
								</svg>
								<span>{{item.addtime ? item.addtime.split(' ')[0] : ''}}</span>
							</div>
							<div class="view-btn">
								查看详情
							</div>
						</div>
					</div>
				</div>

				<!-- 空状态 -->
				<div v-if="dataList.length === 0" class="empty-state">
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
						<line x1="9" y1="9" x2="15" y2="9"></line>
						<line x1="9" y1="15" x2="15" y2="15"></line>
					</svg>
					<p>暂无轮播图</p>
					<el-button v-if="btnAuth('config','新增')" type="primary" @click="add('/index/configAdd')">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<line x1="12" y1="5" x2="12" y2="19"></line>
							<line x1="5" y1="12" x2="19" y2="12"></line>
						</svg>
						添加第一个轮播图
					</el-button>
				</div>
			</div>

			<!-- 分页 -->
			<el-pagination
				background
				class="pagination"
				:pager-count="7"
				:page-size="pageSize"
				prev-text="上一页"
				next-text="下一页"
				:hide-on-single-page="false"
				:layout='["total","prev","pager","next","sizes","jumper"].join()'
				:total="total"
				:page-sizes="pageSizes"
				@current-change="curChange"
				@size-change="sizeChange"
				@prev-click="prevClick"
				@next-click="nextClick">
			</el-pagination>
		</div>

		<!-- 图片预览对话框 -->
		<el-dialog title="预览图" :visible.sync="previewVisible" width="50%" class="preview-dialog">
			<img :src="previewImg" alt="" style="width: 100%;">
		</el-dialog>
	</div>
</template>

<script>
	export default {
		//数据集合
		data() {
			return {
				selectIndex2: 0,
				selectOptionsList: [],
				layouts: '',
				swiperIndex: -1,
				baseUrl: '',
				breadcrumbItem: [
					{
						name: '轮播图管理'
					}
				],
				formSearch: {
					name: '',
				},
				fenlei: [],
				feileiColumn: '',
				dataList: [],
				total: 1,
				pageSize: 12, // 改为12，方便3x4布局
				pageSizes: [],
				totalPage: 1,
				curFenlei: '全部',
				isPlain: false,
				indexQueryCondition: '',
				timeRange: [],
				centerType:false,
				previewImg: '',
				previewVisible: false,
				sortType: 'id',
				sortOrder: 'desc',
			}
		},
		async created() {
			if(this.$route.query.centerType&&this.$route.query.centerType!=0){
				this.centerType = true
			}
			this.baseUrl = this.$config.baseUrl;
			await this.getFenlei();
			let fenlei = '全部'
			if(this.$route.query.homeFenlei){
				fenlei = this.$route.query.homeFenlei
			}
			this.getList(1, fenlei);
		},
		watch:{
			$route(newValue){
				this.getList(1, newValue.query.homeFenlei);
			}
		},
		//方法集合
		methods: {
			selectClick2(row,index) {
				row.check = index
				if(index == -1){
					this.formSearch[row.tableName] = ''
				}else {
					this.formSearch[row.tableName] = row.list[index]
				}
				this.getList()
			},
			add(path) {
				let query = {}
				if(this.centerType){
					query.centerType = 1
				}
				this.$router.push({path: path,query:query});
			},
			async getFenlei() {
			},
			getList(page, fenlei, ref = '') {
				let params = {
					page,
					limit: this.pageSize,
				};
				let searchWhere = {};
				if (this.formSearch.name != '') searchWhere.name = '%' + this.formSearch.name + '%';
				let user = JSON.parse(localStorage.getItem('sessionForm'))
				if (this.sortType) searchWhere.sort = this.sortType
				if (this.sortOrder) searchWhere.order = this.sortOrder
				this.$http.get(`config/${this.centerType?'page':'list'}`, {params: Object.assign(params, searchWhere)}).then(res => {
					if (res.data.code == 0) {
						this.dataList = res.data.data.list;
						this.total = Number(res.data.data.total);
						this.pageSize = Number(res.data.data.pageSize);
						this.totalPage = res.data.data.totalPage;
						if(this.pageSizes.length==0){
							this.pageSizes = [this.pageSize, this.pageSize*2, this.pageSize*3, this.pageSize*5];
						}
					}
				});
			},
			sortClick(type){
				if(this.sortType==type){
					if(this.sortOrder == 'desc'){
						this.sortOrder = 'asc'
					}else{
						this.sortOrder = 'desc'
					}
				}else{
					this.sortType = type
					this.sortOrder = 'desc'
				}
				this.getList(1, '全部')
			},
			curChange(page) {
				this.getList(page);
			},
			prevClick(page) {
				this.getList(page);
			},
			sizeChange(size){
				this.pageSize = size
				this.getList(1);
			},
			nextClick(page) {
				this.getList(page);
			},
			imgPreView(url){
				this.previewImg = url
				this.previewVisible = true
			},
			toDetail(item) {
				let params = {
					id: item.id
				}
				if(this.centerType){
					params.centerType = 1
				}
				this.$router.push({path: '/index/configDetail', query: params});
			},
			btnAuth(tableName,key){
				if(this.centerType){
					return this.isBackAuth(tableName,key)
				}else{
					return this.isAuth(tableName,key)
				}
			},
			backClick() {
				this.$router.push({path: '/index/center'});
			},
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

	.config-list-container {
		max-width: 1400px;
		margin: 0 auto;
		padding: 20px;
		background: $gray-bg;
		min-height: 100vh;

		// 面包屑导航
		.breadcrumb-section {
			margin-bottom: 20px;

			.custom-breadcrumb {
				.item1, .item2 {
					a {
						color: $gray-text;
						text-decoration: none;
						transition: color 0.3s;

						&:hover {
							color: $primary-color;
						}
					}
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
			// 搜索区域
			.filter-section {
				background: $white;
				border-radius: $border-radius;
				padding: 24px;
				margin-bottom: 30px;
				box-shadow: $shadow;

				.search-card {
					.search-form {
						display: flex;
						align-items: center;
						gap: 16px;
						flex-wrap: wrap;

						.search-item {
							flex: 1;
							min-width: 300px;

							.search-wrapper {
								position: relative;
								display: flex;
								align-items: center;

								.search-icon {
									position: absolute;
									left: 12px;
									width: 20px;
									height: 20px;
									color: $gray-text;
									z-index: 1;
								}

								:deep(.search-input) {
									.el-input__inner {
										padding-left: 40px;
										border: 1px solid $gray-border;
										border-radius: 8px;
										transition: all 0.3s;

										&:focus {
											border-color: $primary-color;
											box-shadow: 0 0 0 2px rgba(255, 140, 66, 0.2);
										}
									}
								}
							}
						}

						.search-btn,
						.add-btn {
							display: inline-flex;
							align-items: center;
							gap: 6px;
							padding: 10px 24px;
							border-radius: 8px;
							font-size: 14px;
							font-weight: 500;

							svg {
								width: 16px;
								height: 16px;
							}
						}

						.search-btn {
							background: $primary-color;
							border-color: $primary-color;

							&:hover {
								background: $primary-dark;
								border-color: $primary-dark;
							}
						}

						.add-btn {
							background: $success-color;
							border-color: $success-color;

							&:hover {
								background: #5daf34;
								border-color: #5daf34;
							}
						}
					}
				}
			}

			// 轮播图列表
			.config-list {
				.config-grid {
					display: grid;
					grid-template-columns: repeat(3, 1fr);
					gap: 24px;
					margin-bottom: 40px;

					.config-card {
						background: $white;
						border-radius: $border-radius;
						overflow: hidden;
						cursor: pointer;
						transition: all 0.3s;
						border: 1px solid $gray-border;
						box-shadow: 0 1px 4px rgba(0,0,0,0.05);

						&:hover {
							transform: translateY(-5px);
							box-shadow: $shadow-hover;
						}

						.config-image-container {
							position: relative;
							height: 200px;
							overflow: hidden;
							background: linear-gradient(135deg, #FFB366 0%, #FF8C42 100%);

							.carousel-placeholder {
								position: absolute;
								top: 50%;
								left: 50%;
								transform: translate(-50%, -50%);
								width: 80px;
								height: 80px;
								display: flex;
								align-items: center;
								justify-content: center;

								svg {
									width: 100%;
									height: 100%;
									color: rgba(255, 255, 255, 0.5);
								}
							}

							.carousel-overlay {
								position: absolute;
								top: 12px;
								right: 12px;

								.carousel-type {
									background: rgba(255, 255, 255, 0.95);
									color: $primary-color;
									padding: 4px 12px;
									border-radius: 20px;
									font-size: 12px;
									font-weight: 600;
								}
							}
						}

						.config-info {
							padding: 20px;

							.config-title {
								font-size: 18px;
								font-weight: 600;
								color: #333;
								margin: 0 0 12px 0;
								overflow: hidden;
								text-overflow: ellipsis;
								white-space: nowrap;
							}

							.config-details {
								.detail-item {
									display: flex;
									align-items: center;
									gap: 8px;
									margin-bottom: 8px;
									font-size: 14px;

									svg {
										width: 16px;
										height: 16px;
										color: $primary-color;
										flex-shrink: 0;
									}

									.label {
										color: $gray-text;
										flex-shrink: 0;
									}

									.value {
										color: #333;
										overflow: hidden;
										text-overflow: ellipsis;
										white-space: nowrap;
										flex: 1;
									}
								}
							}
						}

						.config-footer {
							padding: 0 20px 20px;
							display: flex;
							justify-content: space-between;
							align-items: center;

							.date-info {
								display: flex;
								align-items: center;
								gap: 6px;
								font-size: 13px;
								color: $gray-text;

								svg {
									width: 14px;
									height: 14px;
								}
							}

							.view-btn {
								font-size: 13px;
								color: $primary-color;
								font-weight: 500;
								transition: all 0.3s;

								&:hover {
									color: $primary-dark;
								}
							}
						}
					}
				}

				// 空状态
				.empty-state {
					text-align: center;
					padding: 80px 20px;
					color: $gray-text;

					svg {
						width: 64px;
						height: 64px;
						margin-bottom: 16px;
						opacity: 0.5;
					}

					p {
						font-size: 16px;
						margin: 0 0 20px 0;
					}

					.el-button {
						display: inline-flex;
						align-items: center;
						gap: 6px;
					}
				}
			}

			// 分页
			:deep(.pagination) {
				text-align: center;
				margin-top: 40px;

				.el-pager li {
					&.active {
						background-color: $primary-color;
						color: $white;
					}

					&:hover {
						color: $primary-color;
					}
				}

				.btn-prev,
				.btn-next {
					&:hover {
						color: $primary-color;
					}
				}
			}
		}
	}

	// 响应式设计
	@media (max-width: 1200px) {
		.config-list-container .main-content .config-list .config-grid {
			grid-template-columns: repeat(2, 1fr);
		}
	}

	@media (max-width: 768px) {
		.config-list-container {
			padding: 10px;

			.main-content {
				.filter-section {
					padding: 16px;

					.search-card .search-form {
						flex-direction: column;
						align-items: stretch;

						.search-item {
							min-width: auto;
						}
					}
				}

				.config-list .config-grid {
					grid-template-columns: 1fr;
					gap: 16px;
				}
			}
		}
	}
</style>