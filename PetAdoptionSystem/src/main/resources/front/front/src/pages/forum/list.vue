<template>
	<div class="forum-list-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2"><a>领养交流区</a></el-breadcrumb-item>
			</el-breadcrumb>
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
								v-model="title"
								placeholder="搜索帖子标题..."
								@keydown.enter.native="getForumList(1)"
								clearable
								class="search-input">
							</el-input>
						</div>
					</el-form-item>
					<el-button class="search-btn" type="primary" @click="getForumList(1)">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<circle cx="11" cy="11" r="8"></circle>
							<path d="m21 21-4.35-4.35"></path>
						</svg>
						查询
					</el-button>
					<el-button class="pub-btn" type="primary" @click="toForumAdd">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"></path>
						</svg>
						发布帖子
					</el-button>
				</el-form>
			</div>
		</div>

		<!-- 分类筛选 -->
		<div class="category-section">
			<div class="category-item"
				 v-for="(item, index) in categoryList"
				 :key="index"
				 @click="categoryClick(index)"
				 :class="{ active: categoryIndex == index }">
				{{item.typename}}
			</div>
		</div>

		<!-- 帖子列表 -->
		<div class="forum-list">
			<div class="forum-grid">
				<div v-for="item in forumList" :key="item.id" class="forum-card" @click="toForumDetail(item)">
					<div class="card-image">
						<img v-if="item.cover"
							 :src="$config.baseUrl + item.cover.split(',')[0]"
							 :alt="item.title"
							 @click.stop="imgPreView($config.baseUrl + item.cover.split(',')[0])" />
						<div v-else class="no-image">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
							</svg>
						</div>
					</div>
					<div class="card-content">
						<h3 class="post-title">{{item.title}}</h3>
						<div class="post-meta">
							<div class="meta-item author">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
									<circle cx="12" cy="7" r="4"></circle>
								</svg>
								<span>{{item.isanon==1&&item.userid!=userid?'匿名':item.username}}</span>
							</div>
							<div class="meta-item time">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<circle cx="12" cy="12" r="10"></circle>
									<polyline points="12 6 12 12 16 14"></polyline>
								</svg>
								<span>{{item.addtime ? item.addtime.split(' ')[0] : ''}}</span>
							</div>
						</div>
					</div>
					<div class="card-footer">
						<div class="view-btn">查看详情</div>
					</div>
				</div>
			</div>

			<!-- 空状态 -->
			<div v-if="forumList.length === 0" class="empty-state">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
				</svg>
				<p>暂无帖子</p>
				<el-button type="primary" @click="toForumAdd">
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"></path>
					</svg>
					发布第一条帖子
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
				formSearch: {},
				title: '',
				layouts: '',
				forumList: [],
				total: 1,
				pageSize: 12, // 改为12，方便3x4布局
				pageSizes: [],
				totalPage: 1,
				previewImg: '',
				previewVisible: false,
				userid: Number(localStorage.getItem('frontUserid')),
				categoryIndex: -1,
				categoryList: [],
			}
		},
		created() {
			this.getCategoryList()
		},
		watch:{
			$route(newValue){
				this.getCategoryList()
			}
		},
		//方法集合
		methods: {
			getCategoryList(){
				this.$http.get('forumtype/list', {}).then(res => {
					if (res.data.code == 0) {
						this.categoryList = res.data.data.list
						if(this.$route.query.homeFenlei){
							for(let i=0;i<this.categoryList.length;i++) {
								if(this.$route.query.homeFenlei == this.categoryList[i].typename) {
									this.categoryIndex = i;
									const currentRoute = this.$route;
									const routeWithoutQuery = { ...currentRoute };
									delete routeWithoutQuery.query;
									this.$router.replace(routeWithoutQuery)
									break;
								}
							}
						}
						this.getForumList(1);
					}
				});
			},
			categoryClick(index) {
				this.categoryIndex = this.categoryIndex == index ? -1 : index
				this.getForumList()
			},
			imgPreView(url){
				this.previewImg = url
				this.previewVisible = true
			},
			getForumList(page) {
				let params = {page, limit: this.pageSize, isdone: '开放', sort: 'istop,toptime', order: 'desc,desc',delflag: 0};
				let searchWhere = {};
				if(this.title != '') searchWhere.title = '%' + this.title + '%';
				if(this.categoryIndex>=0){
					searchWhere.typename = this.categoryList[this.categoryIndex].typename
				}
				this.$http.get('forum/flist', {params: Object.assign(params, searchWhere)}).then(res => {
					if (res.data.code == 0) {
						this.forumList = res.data.data.list;
						this.total = res.data.data.total;
						this.pageSize = Number(res.data.data.pageSize);
						this.totalPage = res.data.data.totalPage;
						if(this.pageSizes.length==0){
							this.pageSizes = [this.pageSize, this.pageSize*2, this.pageSize*3, this.pageSize*5];
						}
					}
				});
			},
			curChange(page) {
				this.getForumList(page);
			},
			prevClick(page) {
				this.getForumList(page);
			},
			sizeChange(size){
				this.pageSize = size
				this.getForumList(1);
			},
			nextClick(page) {
				this.getForumList(page);
			},
			toForumAdd() {
				this.$router.push('/index/forumAdd');
			},
			toForumDetail(item) {
				this.$router.push({path: '/index/forumDetail', query: {id: item.id}});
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

	.forum-list-container {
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
					.pub-btn {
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

					.pub-btn {
						background: $primary-color;
						border-color: $primary-color;

						&:hover {
							background: $primary-dark;
							border-color: $primary-dark;
						}
					}
				}
			}
		}

		// 分类筛选
		.category-section {
			display: flex;
			gap: 12px;
			margin-bottom: 30px;
			flex-wrap: wrap;

			.category-item {
				padding: 8px 20px;
				background: $white;
				border: 1px solid $gray-border;
				border-radius: 20px;
				font-size: 14px;
				color: $gray-text;
				cursor: pointer;
				transition: all 0.3s;

				&:hover {
					color: $primary-color;
					border-color: $primary-color;
				}

				&.active {
					color: $white;
					background: $primary-color;
					border-color: $primary-color;
				}
			}
		}

		// 帖子列表
		.forum-list {
			.forum-grid {
				display: grid;
				grid-template-columns: repeat(3, 1fr);
				gap: 24px;
				margin-bottom: 40px;

				.forum-card {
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

					.card-image {
						height: 200px;
						overflow: hidden;
						position: relative;

						img {
							width: 100%;
							height: 100%;
							object-fit: cover;
							transition: transform 0.3s;
						}

						&:hover img {
							transform: scale(1.05);
						}

						.no-image {
							width: 100%;
							height: 100%;
							background: $gray-light;
							display: flex;
							align-items: center;
							justify-content: center;

							svg {
								width: 48px;
								height: 48px;
								color: $gray-text;
								opacity: 0.5;
							}
						}
					}

					.card-content {
						padding: 20px;

						.post-title {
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

						.post-meta {
							display: flex;
							gap: 16px;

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
		.forum-list-container .forum-list .forum-grid {
			grid-template-columns: repeat(2, 1fr);
		}
	}

	@media (max-width: 768px) {
		.forum-list-container {
			padding: 10px;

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

			.forum-list .forum-grid {
				grid-template-columns: 1fr;
				gap: 16px;

				.forum-card {
					.card-image {
						height: 160px;
					}
				}
			}
		}
	}
</style>