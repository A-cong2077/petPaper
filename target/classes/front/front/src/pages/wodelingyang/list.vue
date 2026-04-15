<template>
	<div class="wodelingyang-list-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2"><a>我的领养</a></el-breadcrumb-item>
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
					<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
				</svg>
				我的领养
			</h1>
		</div>

		<!-- 搜索区域 -->
		<div class="search-section">
			<el-card class="search-card" shadow="hover">
				<el-form :inline="true" :model="formSearch" class="search-form">
					<el-form-item class="search-item">
						<div class="search-wrapper">
							<svg class="search-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<circle cx="11" cy="11" r="8"></circle>
								<path d="m21 21-4.35-4.35"></path>
							</svg>
							<el-input
								v-model="formSearch.lingyangbianhao"
								placeholder="搜索领养编号..."
								@keydown.enter.native="getList(1)"
								clearable
								prefix-icon="el-icon-search"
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
					<el-button v-if="btnAuth('wodelingyang','新增')" class="add-btn" @click="add('/index/wodelingyangAdd')">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<line x1="12" y1="5" x2="12" y2="19"></line>
							<line x1="5" y1="12" x2="19" y2="12"></line>
						</svg>
						发布领养
					</el-button>
				</el-form>
			</el-card>
		</div>

		<!-- 领养列表 -->
		<div class="list-section">
			<div class="list-grid">
				<div
					v-for="(item, index) in dataList"
					:key="index"
					class="list-card"
					@click="toDetail(item)">
					<div class="card-image">
						<div class="no-image">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
							</svg>
						</div>
						<div class="card-type">领养信息</div>
					</div>
					<div class="card-content">
						<h3 class="card-id">{{item.lingyangbianhao}}</h3>
						<h4 class="card-title">{{item.chongwumingcheng}}</h4>
						<p class="card-desc" v-if="item.chongwujinkuang">{{item.chongwujinkuang}}</p>
						<div class="card-meta">
							<div class="meta-item">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<circle cx="12" cy="12" r="10"></circle>
									<polyline points="12 6 12 12 16 14"></polyline>
								</svg>
								<span>上传时间：{{item.shangchuanshijian ? item.shangchuanshijian.split(' ')[0] : '-'}}</span>
							</div>
							<div class="meta-item">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
									<circle cx="12" cy="7" r="4"></circle>
								</svg>
								<span>发布人：{{item.zhanghao}}</span>
							</div>
						</div>
					</div>
					<div class="card-footer">
						<div class="view-detail">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polyline points="9 18 15 12 9 6"></polyline>
							</svg>
							查看详情
						</div>
					</div>
				</div>
			</div>

			<!-- 空状态 -->
			<div v-if="dataList.length === 0" class="empty-state">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
				</svg>
				<p>暂无领养信息</p>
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
		</div>

		<!-- 图片预览对话框 -->
		<el-dialog title="预览图" :visible.sync="previewVisible" width="50%" class="preview-dialog" v-if="previewImg">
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
						name: '我的领养'
					}
				],
				formSearch: {
					lingyangbianhao: '',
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
				if (this.formSearch.lingyangbianhao != '') searchWhere.lingyangbianhao = '%' + this.formSearch.lingyangbianhao + '%';
				let user = JSON.parse(localStorage.getItem('sessionForm'))
				if (this.sortType) searchWhere.sort = this.sortType
				if (this.sortOrder) searchWhere.order = this.sortOrder
				this.$http.get(`wodelingyang/${this.centerType?'page':'list'}`, {params: Object.assign(params, searchWhere)}).then(res => {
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
				this.$router.push({path: '/index/wodelingyangDetail', query: params});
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

	.wodelingyang-list-container {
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
		}

		// 搜索区域
		.search-section {
			margin-bottom: 30px;

			.search-card {
				border-radius: $border-radius;
				overflow: hidden;

				:deep(.el-card__body) {
					padding: 20px;
				}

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

					.search-btn, .add-btn {
						display: inline-flex;
						align-items: center;
						gap: 6px;
						padding: 10px 24px;
						border-radius: 8px;
						font-size: 14px;
						font-weight: 500;
						transition: all 0.3s;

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
							background: darken($success-color, 10%);
							border-color: darken($success-color, 10%);
						}
					}
				}
			}
		}

		// 领养列表
		.list-section {
			.list-grid {
				display: grid;
				grid-template-columns: repeat(3, 1fr);
				gap: 24px;
				margin-bottom: 40px;

				.list-card {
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
						border-color: $primary-color;

						.card-image .no-image {
							background: linear-gradient(135deg, $primary-light, $primary-color);

							svg {
								color: $white;
								transform: scale(1.1);
							}
						}
					}

					.card-image {
						position: relative;
						height: 180px;
						overflow: hidden;

						.no-image {
							display: flex;
							align-items: center;
							justify-content: center;
							width: 100%;
							height: 100%;
							background: $gray-light;
							transition: all 0.3s;

							svg {
								width: 48px;
								height: 48px;
								color: $gray-text;
								opacity: 0.5;
								transition: all 0.3s;
							}
						}

						.card-type {
							position: absolute;
							top: 12px;
							right: 12px;
							padding: 4px 12px;
							background: rgba(255, 140, 66, 0.9);
							color: $white;
							border-radius: 12px;
							font-size: 12px;
							font-weight: 500;
							backdrop-filter: blur(4px);
						}
					}

					.card-content {
						padding: 20px;

						.card-id {
							font-size: 14px;
							color: $gray-text;
							margin: 0 0 8px;
							font-weight: 500;
						}

						.card-title {
							font-size: 18px;
							font-weight: 600;
							color: #333;
							margin: 0 0 12px;
							line-height: 1.4;
						}

						.card-desc {
							font-size: 14px;
							color: $gray-text;
							line-height: 1.6;
							margin-bottom: 16px;
							display: -webkit-box;
							-webkit-line-clamp: 2;
							-webkit-box-orient: vertical;
							overflow: hidden;
						}

						.card-meta {
							display: flex;
							flex-direction: column;
							gap: 8px;

							.meta-item {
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
					}

					.card-footer {
						padding: 0 20px 20px;

						.view-detail {
							display: inline-flex;
							align-items: center;
							gap: 4px;
							color: $primary-color;
							font-size: 13px;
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
		.wodelingyang-list-container .list-section .list-grid {
			grid-template-columns: repeat(2, 1fr);
		}
	}

	@media (max-width: 768px) {
		.wodelingyang-list-container {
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
			}

			.search-section .search-card {
				:deep(.el-card__body) {
					padding: 16px;
				}

				.search-form {
					flex-direction: column;
					align-items: stretch;

					.search-item {
						min-width: auto;
					}
				}
			}

			.list-section .list-grid {
				grid-template-columns: 1fr;
				gap: 16px;

				.list-card {
					.card-image {
						height: 160px;
					}

					.card-content {
						padding: 16px;

						.card-title {
							font-size: 16px;
						}
					}
				}
			}
		}
	}
</style>