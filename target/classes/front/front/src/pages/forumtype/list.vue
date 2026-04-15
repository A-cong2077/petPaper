<template>
	<div class="forumtype-list-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2"><a>领养交流区分类</a></el-breadcrumb-item>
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

		<!-- 页面标题 -->
		<div class="page-header">
			<h1 class="page-title">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M3 3h18v18H3V3zm16 16H5V5h14v14z"></path>
					<path d="M8 12h8"></path>
					<path d="M12 8v8"></path>
					<circle cx="12" cy="12" r="2"></circle>
				</svg>
				分类管理
			</h1>
			<el-button v-if="btnAuth('forumtype','新增')" type="primary" class="add-btn" @click="add('/index/forumtypeAdd')">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<circle cx="12" cy="12" r="10"></circle>
					<line x1="12" y1="8" x2="12" y2="16"></line>
					<line x1="8" y1="12" x2="16" y2="12"></line>
				</svg>
				新增分类
			</el-button>
		</div>

		<!-- 搜索区域 -->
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
								v-model="formSearch.typename"
								placeholder="搜索分类名称..."
								@keydown.enter.native="getList(1)"
								clearable
								class="search-input">
							</el-input>
						</div>
					</el-form-item>
					<el-button class="search-btn" type="primary" @click="getList(1)">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<circle cx="11" cy="11" r="8"></circle>
							<path d="m21 21-4.35-4.35"></path>
						</svg>
						查询
					</el-button>
				</el-form>
			</div>
			</div>

		<!-- 分类列表 -->
		<div class="type-list">
			<div class="type-grid">
				<div v-for="(item, index) in dataList" :key="index" class="type-card" @click.stop="toDetail(item)">
					<div class="card-icon">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M3 3h18v18H3V3zm16 16H5V5h14v14z"></path>
							<path d="M8 12h8"></path>
							<path d="M12 8v8"></path>
							<circle cx="12" cy="12" r="2"></circle>
						</svg>
					</div>
					<div class="card-content">
						<h3 class="type-name">{{item.typename}}</h3>
						<div class="type-meta">
							<div class="meta-item">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<circle cx="12" cy="12" r="10"></circle>
									<polyline points="12 6 12 12 16 14"></polyline>
								</svg>
								<span>创建时间：{{item.addtime ? item.addtime.split(' ')[0] : '-'}}</span>
							</div>
						</div>
					</div>
					<div class="card-footer">
						<div class="action-btn">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<circle cx="12" cy="12" r="10"></circle>
								<polyline points="12 6 12 10 16 14"></polyline>
							</svg>
							查看详情
						</div>
					</div>
				</div>
			</div>

			<!-- 空状态 -->
			<div v-if="dataList.length === 0" class="empty-state">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M3 3h18v18H3V3zm16 16H5V5h14v14z"></path>
					<path d="M8 12h8"></path>
					<path d="M12 8v8"></path>
					<circle cx="12" cy="12" r="2"></circle>
				</svg>
				<p>暂无分类</p>
				<el-button v-if="btnAuth('forumtype','新增')" type="primary" @click="add('/index/forumtypeAdd')">
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<circle cx="12" cy="12" r="10"></circle>
						<line x1="12" y1="8" x2="12" y2="16"></line>
						<line x1="8" y1="12" x2="16" y2="12"></line>
					</svg>
					创建第一个分类
				</el-button>
			</div>
		</div>

		<!-- 分页 -->
		<el-pagination
			background
			class="pagination"
			:pager-count="7"
			:page-size="pageSize"
			:page-sizes="pageSizes"
			prev-text="上一页"
			next-text="下一页"
			:hide-on-single-page="false"
			:layout='["total","prev","pager","next","sizes","jumper"].join()'
			:total="total"
			@current-change="curChange"
			@size-change="sizeChange"
			@prev-click="prevClick"
			@next-click="nextClick">
		</el-pagination>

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
						name: '领养交流区类型'
					}
				],
				formSearch: {
					typename: '',
				},
				fenlei: [],
				feileiColumn: '',
				dataList: [],
				total: 1,
				pageSize: 12, // 改为12，方便3x4或4x3布局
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
				if (this.formSearch.typename != '') searchWhere.typename = '%' + this.formSearch.typename + '%';
				let user = JSON.parse(localStorage.getItem('sessionForm'))
				if (this.sortType) searchWhere.sort = this.sortType
				if (this.sortOrder) searchWhere.order = this.sortOrder
				this.$http.get(`forumtype/${this.centerType?'page':'list'}`, {params: Object.assign(params, searchWhere)}).then(res => {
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
				this.$router.push({path: '/index/forumtypeDetail', query: params});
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

	.forumtype-list-container {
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

				.item2 a {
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

		// 页面标题
		.page-header {
			display: flex;
			justify-content: space-between;
			align-items: center;
			margin-bottom: 30px;
			padding: 20px 30px;
			background: $white;
			border-radius: $border-radius;
			box-shadow: $shadow;

			.page-title {
				display: flex;
				align-items: center;
				gap: 10px;
				font-size: 24px;
				font-weight: 600;
				color: #333;
				margin: 0;

				svg {
					width: 28px;
					height: 28px;
					color: $primary-color;
				}
			}

			.add-btn {
				display: inline-flex;
				align-items: center;
				gap: 6px;

				svg {
					width: 16px;
					height: 16px;
				}
			}
		}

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

					.search-btn {
						display: inline-flex;
						align-items: center;
						gap: 6px;
						padding: 10px 24px;
						border-radius: 8px;
						font-size: 14px;
						font-weight: 500;
						background: $primary-color;
						border-color: $primary-color;

						svg {
							width: 16px;
							height: 16px;
						}

						&:hover {
							background: $primary-dark;
							border-color: $primary-dark;
						}
					}
				}
			}
		}

		// 分类列表
		.type-list {
			.type-grid {
				display: grid;
				grid-template-columns: repeat(4, 1fr);
				gap: 24px;
				margin-bottom: 40px;

				.type-card {
					background: $white;
					border-radius: $border-radius;
					padding: 30px;
					text-align: center;
					cursor: pointer;
					transition: all 0.3s;
					border: 1px solid $gray-border;
					box-shadow: 0 1px 4px rgba(0,0,0,0.05);

					&:hover {
						transform: translateY(-5px);
						box-shadow: $shadow-hover;
						border-color: $primary-color;
					}

					.card-icon {
						width: 60px;
						height: 60px;
						margin: 0 auto 20px;
						background: linear-gradient(135deg, $primary-light, $primary-color);
						border-radius: 50%;
						display: flex;
						align-items: center;
						justify-content: center;

						svg {
							width: 28px;
							height: 28px;
							color: $white;
						}
					}

					.card-content {
						.type-name {
							font-size: 18px;
							font-weight: 600;
							color: #333;
							margin: 0 0 12px;
							line-height: 1.4;
						}

						.type-meta {
							.meta-item {
								display: flex;
								align-items: center;
								justify-content: center;
								gap: 6px;
								font-size: 13px;
								color: $gray-text;
								margin-bottom: 8px;

								svg {
									width: 14px;
									height: 14px;
								}
							}
						}
					}

					.card-footer {
						margin-top: 20px;
						padding-top: 20px;
						border-top: 1px solid $gray-border;

						.action-btn {
							display: inline-flex;
							align-items: center;
							gap: 6px;
							font-size: 13px;
							color: $primary-color;
							font-weight: 500;
							transition: color 0.3s;

							svg {
								width: 14px;
								height: 14px;
							}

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

	// 响应式设计
	@media (max-width: 1200px) {
		.forumtype-list-container .type-list .type-grid {
			grid-template-columns: repeat(3, 1fr);
		}
	}

	@media (max-width: 768px) {
		.forumtype-list-container {
			padding: 10px;

			.page-header {
				flex-direction: column;
				gap: 16px;
				align-items: stretch;
				padding: 16px;

				.page-title {
					font-size: 20px;
					text-align: center;

					svg {
						width: 24px;
						height: 24px;
					}
				}

				.add-btn {
					justify-content: center;
				}
			}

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

			.type-list {
				.type-grid {
					grid-template-columns: repeat(2, 1fr);
					gap: 16px;

					.type-card {
						padding: 20px;

						.card-icon {
							width: 50px;
							height: 50px;

							svg {
								width: 24px;
								height: 24px;
							}
						}

						.card-content {
							.type-name {
								font-size: 16px;
							}
						}
					}
				}
			}
		}
	}
</style>
