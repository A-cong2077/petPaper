<template>
	<div class="forumreport-list-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2"><a>领养交流区举报</a></el-breadcrumb-item>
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
					<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
				</svg>
				举报管理
			</h1>
			<el-button v-if="btnAuth('forumreport','新增')" type="primary" class="add-btn" @click="add('/index/forumreportAdd')">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"></path>
				</svg>
				新增举报
			</el-button>
		</div>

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
								v-model="formSearch.title"
								placeholder="搜索帖子标题..."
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
				</el-form>
			</div>
		</div>

		<!-- 举报列表 -->
		<div class="report-list">
			<div class="report-grid">
				<div v-for="item in dataList" :key="item.id" class="report-card" @click="toDetail(item)">
					<div class="card-header">
						<h3 class="report-title">{{item.title}}</h3>
						<span class="report-status" :class="getStatusClass(item.status)">{{item.status || '未处理'}}</span>
					</div>

					<div class="card-content">
						<div class="report-info">
							<div class="info-item">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
								</svg>
								<span>举报原因：{{item.reason}}</span>
							</div>
							<div class="info-item">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M12 2L2 7v10c0 5.55 3.84 10.74 9 12 5.16-1.26 9-6.45 9-12V7l-10-5z"></path>
								</svg>
								<span>举报类型：{{item.reporttype || '主题帖举报'}}</span>
							</div>
							<div class="info-item" v-if="item.handleadvise">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
									<polyline points="14 2 14 8 20 8"></polyline>
									<line x1="16" y1="13" x2="8" y2="13"></line>
									<line x1="16" y1="17" x2="8" y2="17"></line>
								</svg>
								<span>处理建议：{{item.handleadvise}}</span>
							</div>
						</div>

						<div class="report-image" v-if="item.picture">
							<img :src="baseUrl + item.picture.split(',')[0]"
								:alt="item.title"
								@click.stop="imgPreView(baseUrl + item.picture.split(',')[0])">
						</div>
					</div>

					<div class="card-footer">
						<div class="report-users">
							<div class="user-info">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
									<circle cx="12" cy="7" r="4"></circle>
								</svg>
								<span>举报人：{{item.username}}</span>
							</div>
							<div class="user-info" v-if="item.reportedusername">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
									<circle cx="8.5" cy="7" r="4"></circle>
								</svg>
								<span>被举报人：{{item.reportedusername}}</span>
							</div>
						</div>
						<div class="view-btn">查看详情</div>
					</div>
				</div>
			</div>

			<!-- 空状态 -->
			<div v-if="dataList.length === 0" class="empty-state">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
				</svg>
				<p>暂无举报记录</p>
				<el-button v-if="btnAuth('forumreport','新增')" type="primary" @click="add('/index/forumreportAdd')">
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"></path>
					</svg>
					创建第一条举报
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
						name: '领养交流区举报'
					}
				],
				formSearch: {
					title: '',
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
				if (this.formSearch.title != '') searchWhere.title = '%' + this.formSearch.title + '%';
				let user = JSON.parse(localStorage.getItem('sessionForm'))
				if (this.sortType) searchWhere.sort = this.sortType
				if (this.sortOrder) searchWhere.order = this.sortOrder
				this.$http.get(`forumreport/${this.centerType?'page':'list'}`, {params: Object.assign(params, searchWhere)}).then(res => {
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
				this.$router.push({path: '/index/forumreportDetail', query: params});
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

	.forumreport-list-container {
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

		// 举报列表
		.report-list {
			.report-grid {
				display: grid;
				grid-template-columns: repeat(3, 1fr);
				gap: 24px;
				margin-bottom: 40px;

				.report-card {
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

					.card-header {
						padding: 16px 20px;
						border-bottom: 1px solid $gray-border;
						display: flex;
						justify-content: space-between;
						align-items: center;

						.report-title {
							margin: 0;
							font-size: 16px;
							font-weight: 600;
							color: #333;
							flex: 1;
							line-height: 1.4;
							overflow: hidden;
							text-overflow: ellipsis;
							white-space: nowrap;
						}

						.report-status {
							padding: 4px 10px;
							border-radius: 12px;
							font-size: 12px;
							font-weight: 500;
							white-space: nowrap;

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

					.card-content {
						padding: 20px;

						.report-info {
							margin-bottom: 16px;

							.info-item {
								display: flex;
								align-items: center;
								gap: 8px;
								margin-bottom: 8px;
								font-size: 14px;
								color: $gray-text;

								svg {
									width: 16px;
									height: 16px;
									flex-shrink: 0;
								}

								span {
									overflow: hidden;
									text-overflow: ellipsis;
									white-space: nowrap;
								}
							}
						}

						.report-image {
							img {
								width: 100%;
								height: 160px;
								object-fit: cover;
								border-radius: 8px;
								border: 1px solid $gray-border;
								transition: transform 0.3s;

								&:hover {
									transform: scale(1.05);
								}
							}
						}
					}

					.card-footer {
						padding: 0 20px 20px;
						display: flex;
						justify-content: space-between;
						align-items: center;

						.report-users {
							display: flex;
							flex-direction: column;
							gap: 6px;
							flex: 1;

							.user-info {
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
						}

						.view-btn {
							font-size: 13px;
							color: $primary-color;
							font-weight: 500;
							transition: color 0.3s;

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
		.forumreport-list-container .report-list .report-grid {
			grid-template-columns: repeat(2, 1fr);
		}
	}

	@media (max-width: 768px) {
		.forumreport-list-container {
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

			.report-list {
				.report-grid {
					grid-template-columns: 1fr;
					gap: 16px;

					.report-card {
						.card-content {
							.report-image img {
								height: 140px;
							}
						}
					}
				}
			}
		}
	}
</style>
