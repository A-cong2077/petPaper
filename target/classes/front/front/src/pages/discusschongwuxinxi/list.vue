<template>
	<div class="discuss-list-container">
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
									v-model="formSearch.nickname"
									placeholder="搜索用户名..."
									@keydown.enter.native="getList(1, curFenlei)"
									clearable
									class="search-input">
								</el-input>
							</div>
						</el-form-item>
						<el-form-item class="search-item">
							<div class="search-wrapper">
								<svg class="search-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
								</svg>
								<el-input
									v-model="formSearch.content"
									placeholder="搜索评论内容..."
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
						<el-button class="add-btn" v-if="btnAuth('discusschongwuxinxi','新增')" @click="add('/index/discusschongwuxinxiAdd')">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<line x1="12" y1="5" x2="12" y2="19"></line>
								<line x1="5" y1="12" x2="19" y2="12"></line>
							</svg>
							添加评论
						</el-button>
					</el-form>
				</div>
			</div>

			<!-- 评论列表 -->
			<div class="discuss-list">
				<div class="discuss-grid">
					<div v-for="(item,index) in dataList" :key="index" class="discuss-card" @click="toDetail(item)">
						<div class="card-header">
							<div class="user-avatar">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
									<circle cx="12" cy="7" r="4"></circle>
								</svg>
							</div>
							<div class="user-info">
								<h3 class="username">{{item.nickname || '匿名用户'}}</h3>
								<p class="comment-time">{{item.addtime ? item.addtime.split(' ')[0] : ''}}</p>
							</div>
						</div>
						<div class="card-content">
							<div class="comment-text">{{item.content || '暂无评论内容'}}</div>
							<div class="comment-stats">
								<div class="stat-item" v-if="item.thumbsupnum">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<path d="M14 9V5a3 3 0 0 0-3-3l-4 9v11h11.28a2 2 0 0 0 2-1.7l1.38-9a2 2 0 0 0-2-2.3zM7 22H4a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2h3"></path>
									</svg>
									<span>{{item.thumbsupnum}}</span>
								</div>
								<div class="stat-item" v-if="item.crazilynum">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<path d="M10 15V5a3 3 0 0 1 3-3l4 9v11h-4.28a2 2 0 0 0-2 1.7l-.38 2.5a2 2 0 0 1-2 1.3H7a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2z"></path>
									</svg>
									<span>{{item.crazilynum}}</span>
								</div>
							</div>
						</div>
						<div class="card-footer">
							<div class="view-btn">
								查看详情
							</div>
						</div>
					</div>
				</div>

				<!-- 空状态 -->
				<div v-if="dataList.length === 0" class="empty-state">
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
					</svg>
					<p>暂无评论</p>
					<el-button v-if="btnAuth('discusschongwuxinxi','新增')" type="primary" @click="add('/index/discusschongwuxinxiAdd')">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<line x1="12" y1="5" x2="12" y2="19"></line>
							<line x1="5" y1="12" x2="19" y2="12"></line>
						</svg>
						添加第一条评论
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
						name: '宠物信息评论表'
					}
				],
				formSearch: {
					nickname: '',
					content: '',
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
				if (this.formSearch.nickname != '') searchWhere.nickname = '%' + this.formSearch.nickname + '%';
				if (this.formSearch.content != '') searchWhere.content = '%' + this.formSearch.content + '%';
				let user = JSON.parse(localStorage.getItem('sessionForm'))
				if (this.sortType) searchWhere.sort = this.sortType
				if (this.sortOrder) searchWhere.order = this.sortOrder
				this.$http.get(`discusschongwuxinxi/${this.centerType?'page':'list'}`, {params: Object.assign(params, searchWhere)}).then(res => {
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
				this.$router.push({path: '/index/discusschongwuxinxiDetail', query: params});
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

	.discuss-list-container {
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

			// 评论列表
			.discuss-list {
				.discuss-grid {
					display: grid;
					grid-template-columns: repeat(3, 1fr);
					gap: 24px;
					margin-bottom: 40px;

					.discuss-card {
						background: $white;
						border-radius: $border-radius;
						padding: 20px;
						cursor: pointer;
						transition: all 0.3s;
						border: 1px solid $gray-border;
						box-shadow: 0 1px 4px rgba(0,0,0,0.05);

						&:hover {
							transform: translateY(-5px);
							box-shadow: $shadow-hover;
						}

						.card-header {
							display: flex;
							align-items: center;
							gap: 12px;
							margin-bottom: 16px;

							.user-avatar {
								width: 48px;
								height: 48px;
								border-radius: 50%;
								background: linear-gradient(135deg, $primary-light 0%, $primary-color 100%);
								display: flex;
								align-items: center;
								justify-content: center;

								svg {
									width: 24px;
									height: 24px;
									color: $white;
								}
							}

							.user-info {
								flex: 1;

								.username {
									font-size: 16px;
									font-weight: 600;
									color: #333;
									margin: 0 0 4px 0;
								}

								.comment-time {
									font-size: 13px;
									color: $gray-text;
									margin: 0;
								}
							}
						}

						.card-content {
							.comment-text {
								font-size: 14px;
								color: #333;
								line-height: 1.6;
								margin-bottom: 16px;
								min-height: 48px;
								display: -webkit-box;
								-webkit-line-clamp: 3;
								-webkit-box-orient: vertical;
								overflow: hidden;
							}

							.comment-stats {
								display: flex;
								gap: 16px;

								.stat-item {
									display: flex;
									align-items: center;
									gap: 4px;
									font-size: 13px;
									color: $gray-text;

									svg {
										width: 16px;
										height: 16px;
									}

									&:first-child {
										color: $success-color;

										svg {
											color: $success-color;
										}
									}

									&:last-child {
										color: $danger-color;

										svg {
											color: $danger-color;
										}
									}
								}
							}
						}

						.card-footer {
							margin-top: 16px;
							padding-top: 16px;
							border-top: 1px solid $gray-light;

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
		.discuss-list-container .main-content .discuss-list .discuss-grid {
			grid-template-columns: repeat(2, 1fr);
		}
	}

	@media (max-width: 768px) {
		.discuss-list-container {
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

				.discuss-list .discuss-grid {
					grid-template-columns: 1fr;
					gap: 16px;

					.discuss-card {
						padding: 16px;
					}
				}
			}
		}
	}
</style>