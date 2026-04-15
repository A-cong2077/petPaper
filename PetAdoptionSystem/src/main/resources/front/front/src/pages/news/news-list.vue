<template>
	<div class="news-list-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2"><a>新闻资讯</a></el-breadcrumb-item>
			</el-breadcrumb>
		</div>

		<!-- 页面标题 -->
		<div class="page-header">
			<h1 class="page-title">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M4 22h16a2 2 0 0 0 2-2V4a2 2 0 0 0-2-2H8a2 2 0 0 0-2 2v16a2 2 0 0 1-2 2Zm0 0a2 2 0 0 1-2-2v-9c0-1.1.9-2 2-2h2"></path>
					<path d="M18 14h-8"></path>
					<path d="M15 18h-5"></path>
					<path d="M10 6h8"></path>
				</svg>
				新闻资讯
			</h1>
		</div>

		<div class="main-content">
			<!-- 左侧内容区 -->
			<div class="content-area">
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
										v-model="title"
										placeholder="搜索新闻标题..."
										@keydown.enter.native="getNewsList(1)"
										clearable
										class="search-input">
									</el-input>
								</div>
							</el-form-item>
							<el-button class="search-btn" type="primary" @click="getNewsList(1)">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<circle cx="11" cy="11" r="8"></circle>
									<path d="m21 21-4.35-4.35"></path>
								</svg>
								查询
							</el-button>
						</el-form>
					</el-card>
				</div>

				<!-- 分类筛选 -->
				<div class="filter-section">
					<el-card class="filter-card" shadow="hover">
						<div slot="header" class="card-header">
							<h3 class="card-title">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M22 19a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5l2 3h9a2 2 0 0 1 2 2z"></path>
								</svg>
								新闻分类
							</h3>
						</div>
						<div class="category-list">
							<div class="category-item"
								@click="categoryClick(0)"
								:class="{ active: categoryIndex == 0 }">
								全部
							</div>
							<div v-for="(item,index) in categoryList"
								:key="index"
								class="category-item"
								@click="categoryClick(index+1)"
								:class="{ active: categoryIndex == index+1 }">
								{{item.typename}}
							</div>
						</div>
					</el-card>
				</div>

				<!-- 新闻列表 -->
				<div class="news-section">
					<div class="news-grid">
						<div v-for="(item,index) in newsList"
							:key="index"
							class="news-card"
							@click="toNewsDetail(item)">
							<div class="card-image">
								<img v-if="item.picture" :src="baseUrl + item.picture" :alt="item.title">
								<div v-else class="no-image">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
										<circle cx="8.5" cy="8.5" r="1.5"></circle>
										<polyline points="21 15 16 10 5 21"></polyline>
									</svg>
								</div>
								<div class="card-category" v-if="item.typename">
									{{ item.typename }}
								</div>
							</div>
							<div class="card-content">
								<h3 class="card-title">{{ item.title }}</h3>
								<p class="card-desc">{{ item.introduction || '暂无简介' }}</p>
								<div class="card-meta">
									<div class="meta-item">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<circle cx="12" cy="12" r="10"></circle>
											<polyline points="12 6 12 12 16 14"></polyline>
										</svg>
										<span>{{item.addtime ? item.addtime.split(' ')[0] : '-'}}</span>
									</div>
									<div class="meta-item">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
											<circle cx="12" cy="12" r="3"></circle>
										</svg>
										<span>{{item.clicknum || 0}}</span>
									</div>
									<div class="meta-item" v-if="item.thumbsupnum">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<path d="M14 9V5a3 3 0 0 0-3-3l-4 9v11h11.28a2 2 0 0 0 2-1.7l1.38-9a2 2 0 0 0-2-2.3zM7 22H4a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2h3"></path>
										</svg>
										<span>{{item.thumbsupnum}}</span>
									</div>
								</div>
							</div>
							<div class="card-footer">
								<div class="read-more">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<polyline points="9 18 15 12 9 6"></polyline>
									</svg>
									阅读全文
								</div>
							</div>
						</div>
					</div>

					<!-- 空状态 -->
					<div v-if="newsList.length === 0" class="empty-state">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M4 22h16a2 2 0 0 0 2-2V4a2 2 0 0 0-2-2H8a2 2 0 0 0-2 2v16a2 2 0 0 1-2 2Zm0 0a2 2 0 0 1-2-2v-9c0-1.1.9-2 2-2h2"></path>
						</svg>
						<p>暂无新闻</p>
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
			</div>

			<!-- 右侧热门新闻 -->
			<div class="sidebar">
				<el-card class="hot-news-card" shadow="hover">
					<div slot="header" class="card-header">
						<h3 class="card-title">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon>
							</svg>
							热门新闻
						</h3>
					</div>
					<div class="hot-list">
						<div v-for="item in hotList"
							:key="item.id"
							class="hot-item"
							@click="toNewsDetail(item)">
							<div class="hot-image">
								<img v-if="item.picture" :src="baseUrl + item.picture" :alt="item.title">
								<div v-else class="no-image">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
										<circle cx="8.5" cy="8.5" r="1.5"></circle>
										<polyline points="21 15 16 10 5 21"></polyline>
									</svg>
								</div>
							</div>
							<div class="hot-content">
								<h4 class="hot-title">{{ item.title }}</h4>
								<div class="hot-meta">
									<span class="hot-date">{{item.addtime ? item.addtime.split(' ')[0] : '-'}}</span>
									<span class="hot-views">
										<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
											<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
											<circle cx="12" cy="12" r="3"></circle>
										</svg>
										{{item.clicknum || 0}}
									</span>
								</div>
							</div>
						</div>
					</div>
				</el-card>
			</div>
		</div>
	</div>
</template>

<script>
	export default {
		//数据集合
		data() {
			return {
				baseUrl: this.$config.baseUrl,
				breadcrumbItem: [
				  {
					name: '新闻资讯'
				  }
				],
				newsList: [],
				total: 1,
				pageSize: 12, // 改为12，方便3x4或4x3布局
				pageSizes: [],
				totalPage: 1,
				layouts: '',
				title: '',
				formSearch: {
					title: ''
				},
				categoryIndex: 0,
				categoryList: [],
				hotList: [],
			}
		},
		created() {
			this.getCategoryList()
			
			this.getHotList()
		},
		watch:{
			$route(newValue){
				this.getCategoryList()
			}
		},
		//方法集合
		methods: {
			getCategoryList(){
				this.$http.get('newstype/list', {}).then(res => {
					if (res.data.code == 0) {
						this.categoryList = res.data.data.list;
						if(this.$route.query.homeFenlei){
							for(let i=0;i<this.categoryList.length;i++) {
								if(this.$route.query.homeFenlei == this.categoryList[i].typename) {
									this.categoryIndex = i + 1;
									const currentRoute = this.$route;
									const routeWithoutQuery = { ...currentRoute };
									delete routeWithoutQuery.query;
									this.$router.replace(routeWithoutQuery)
									break;
								}
							}
						}
						this.getNewsList(1);
					}
				});
			},
			categoryClick(index) {
				this.categoryIndex = index
				this.getNewsList()
			},
			getNewsList(page) {
				let params = {page, limit: this.pageSize,sort:'addtime',order:'desc'};
				let searchWhere = {};
				if(this.title != '') searchWhere.title = '%' + this.title + '%';
				if(this.categoryIndex!=0){
					searchWhere.typename = this.categoryList[this.categoryIndex - 1].typename
				}
				this.$http.get('news/list', {params: Object.assign(params, searchWhere)}).then(res => {
					if (res.data.code == 0) {
						this.newsList = res.data.data.list;
						this.total = res.data.data.total;
						this.pageSize = Number(res.data.data.pageSize);
						this.totalPage = res.data.data.totalPage;
						if(this.pageSizes.length==0){
							this.pageSizes = [this.pageSize, this.pageSize*2, this.pageSize*3, this.pageSize*5];
						}
					}
				});
			},
			getHotList(){
				let params = {page:1, limit: 4,sort:'addtime',order:'desc'};
				this.$http.get('news/autoSort', {params: params}).then(res => {
					if (res.data.code == 0) {
						this.hotList = res.data.data.list;
					}
				});
			},
			curChange(page) {
				this.getNewsList(page);
			},
			sizeChange(size){
				this.pageSize = size
				this.getNewsList(1);
			},
			prevClick(page) {
				this.getNewsList(page);
			},
			nextClick(page) {
				this.getNewsList(page);
			},
			toNewsDetail(item) {
				this.$router.push({path: '/index/newsDetail', query: {id: item.id}});
			}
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

	.news-list-container {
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

		// 主内容区
		.main-content {
			display: grid;
			grid-template-columns: 1fr 350px;
			gap: 30px;

			.content-area {
				// 搜索区域
				.search-section {
					margin-bottom: 24px;

					.search-card {
						border-radius: $border-radius;
						overflow: hidden;

						.card-header {
							display: none;
						}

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

				// 分类筛选
				.filter-section {
					margin-bottom: 24px;

					.filter-card {
						border-radius: $border-radius;
						overflow: hidden;

						.card-header {
							padding: 20px 24px;
							border: none;
							background: $white;

							.card-title {
								display: flex;
								align-items: center;
								gap: 8px;
								margin: 0;
								font-size: 16px;
								font-weight: 600;
								color: #333;

								svg {
									width: 18px;
									height: 18px;
									color: $primary-color;
								}
							}
						}

						:deep(.el-card__body) {
							padding: 0 24px 20px;
						}

						.category-list {
							display: flex;
							flex-wrap: wrap;
							gap: 12px;

							.category-item {
								padding: 8px 20px;
								background: $gray-light;
								color: $gray-text;
								border-radius: 20px;
								cursor: pointer;
								transition: all 0.3s;
								font-size: 14px;
								border: 1px solid transparent;

								&:hover {
									color: $primary-color;
									background: #fff5ed;
									border-color: $primary-light;
								}

								&.active {
									color: $white;
									background: $primary-color;
									border-color: $primary-color;
								}
							}
						}
					}
				}

				// 新闻列表
				.news-section {
					.news-grid {
						display: grid;
						grid-template-columns: repeat(3, 1fr);
						gap: 24px;
						margin-bottom: 40px;

						.news-card {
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

								.card-image img {
									transform: scale(1.05);
								}
							}

							.card-image {
								position: relative;
								height: 200px;
								overflow: hidden;

								img {
									width: 100%;
									height: 100%;
									object-fit: cover;
									transition: transform 0.3s;
								}

								.no-image {
									display: flex;
									align-items: center;
									justify-content: center;
									width: 100%;
									height: 100%;
									background: $gray-light;

									svg {
										width: 48px;
										height: 48px;
										color: $gray-text;
										opacity: 0.5;
									}
								}

								.card-category {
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

								.card-title {
									font-size: 16px;
									font-weight: 600;
									color: #333;
									margin: 0 0 12px;
									line-height: 1.4;
									display: -webkit-box;
									-webkit-line-clamp: 2;
									-webkit-box-orient: vertical;
									overflow: hidden;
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
									justify-content: space-between;
									align-items: center;

									.meta-item {
										display: flex;
										align-items: center;
										gap: 4px;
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

								.read-more {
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

			// 右侧边栏
			.sidebar {
				.hot-news-card {
					border-radius: $border-radius;
					overflow: hidden;
					position: sticky;
					top: 20px;

					.card-header {
						padding: 0;
						border: none;
						background: $white;

						.card-title {
							display: flex;
							align-items: center;
							gap: 8px;
							margin: 0;
							font-size: 16px;
							font-weight: 600;
							color: #333;

							svg {
								width: 18px;
								height: 18px;
								color: $primary-color;
							}
						}
					}

					:deep(.el-card__body) {
						padding: 20px;
					}

					.hot-list {
						display: flex;
						flex-direction: column;
						gap: 16px;

						.hot-item {
							display: flex;
							gap: 12px;
							padding: 12px;
							background: $gray-light;
							border-radius: $border-radius;
							cursor: pointer;
							transition: all 0.3s;

							&:hover {
								background: #fff5ed;
								transform: translateX(4px);
							}

							.hot-image {
								width: 80px;
								height: 60px;
								flex-shrink: 0;
								border-radius: 8px;
								overflow: hidden;

								img {
									width: 100%;
									height: 100%;
									object-fit: cover;
								}

								.no-image {
									display: flex;
									align-items: center;
									justify-content: center;
									width: 100%;
									height: 100%;
									background: $white;

									svg {
										width: 24px;
										height: 24px;
										color: $gray-text;
										opacity: 0.5;
									}
								}
							}

							.hot-content {
								flex: 1;
								min-width: 0;

								.hot-title {
									font-size: 14px;
									font-weight: 500;
									color: #333;
									margin: 0 0 8px;
									line-height: 1.4;
									display: -webkit-box;
									-webkit-line-clamp: 2;
									-webkit-box-orient: vertical;
									overflow: hidden;
								}

								.hot-meta {
									display: flex;
									justify-content: space-between;
									align-items: center;
									font-size: 12px;
									color: $gray-text;

									.hot-views {
										display: flex;
										align-items: center;
										gap: 4px;

										svg {
											width: 12px;
											height: 12px;
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}

	// 响应式设计
	@media (max-width: 1200px) {
		.news-list-container .main-content {
			grid-template-columns: 1fr;

			.content-area .news-section .news-grid {
				grid-template-columns: repeat(2, 1fr);
			}
		}
	}

	@media (max-width: 768px) {
		.news-list-container {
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

			.main-content {
				gap: 20px;

				.content-area {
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

					.filter-section .filter-card {
						:deep(.el-card__body) {
							padding: 0 16px 16px;
						}
					}

					.news-section .news-grid {
						grid-template-columns: 1fr;
						gap: 16px;

						.news-card {
							.card-image {
								height: 180px;
							}

							.card-content {
								padding: 16px;

								.card-title {
									font-size: 15px;
								}
							}
						}
					}
				}

				.sidebar .hot-news-card {
					position: static;

					.hot-list .hot-item {
						.hot-image {
							width: 60px;
							height: 45px;
						}

						.hot-content .hot-title {
							font-size: 13px;
						}
					}
				}
			}
		}
	}
</style>
