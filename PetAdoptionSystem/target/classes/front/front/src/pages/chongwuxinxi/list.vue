<template>
	<div class="pet-list-container">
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
									v-model="formSearch.chongwumingcheng"
									placeholder="搜索宠物名称..."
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
						<el-button class="add-btn" v-if="btnAuth('chongwuxinxi','新增')" type="primary" @click="add('/index/chongwuxinxiAdd')">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<line x1="12" y1="5" x2="12" y2="19"></line>
								<line x1="5" y1="12" x2="19" y2="12"></line>
							</svg>
							添加宠物
						</el-button>
					</el-form>
				</div>

				<!-- 筛选选项 -->
				<div class="filter-options">
					<div class="filter-group" v-for="(item,index) in selectOptionsList" :key="index">
						<div class="filter-label">{{item.name}}</div>
						<div class="filter-items">
							<div class="filter-item"
								 @click="selectClick2(item,-1)"
								 :class="item.check ==-1 ? 'active' : ''">
								全部
							</div>
							<div class="filter-item"
								 @click="selectClick2(item,index1)"
								 :class="item.check == index1 ? 'active' : ''"
								 v-for="(item1,index1) in item.list"
								 :key="index1">
								{{item1}}
							</div>
						</div>
					</div>
				</div>

				<!-- 排序选项 -->
				<div class="sort-section">
					<el-button class="sort-btn" @click="sortClick('storeupnum')" :class="{ active: sortType === 'storeupnum' }">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" v-if="sortType!='storeupnum'">
							<path d="M19 21l-7-5-7 5V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2z"></path>
						</svg>
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" v-else-if="sortType=='storeupnum'&&sortOrder=='desc'">
							<path d="M3 6h18"></path>
							<path d="M7 12h10"></path>
							<path d="M10 18h4"></path>
						</svg>
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" v-else-if="sortType=='storeupnum'&&sortOrder=='asc'">
							<path d="M3 18h18"></path>
							<path d="M7 12h10"></path>
							<path d="M10 6h4"></path>
						</svg>
						收藏数排序
					</el-button>
				</div>
			</div>

			<!-- 宠物列表 -->
			<div class="pet-list">
				<div class="pet-grid">
					<div v-for="(item,index) in dataList" :key="index" class="pet-card" @click="toDetail(item)">
						<div class="pet-image-container">
							<img @click.stop="imgPreView(item.chongwutupian)"
								 v-if="item.chongwutupian && item.chongwutupian.substr(0,4)=='http'&&item.chongwutupian.split(',w').length>1"
								 :src="item.chongwutupian"
								 class="pet-image" />
							<img @click.stop="imgPreView(item.chongwutupian.split(',')[0])"
								 v-else-if="item.chongwutupian && item.chongwutupian.substr(0,4)=='http'"
								 :src="item.chongwutupian.split(',')[0]"
								 class="pet-image" />
							<img @click.stop="imgPreView(baseUrl + (item.chongwutupian?item.chongwutupian.split(',')[0]:''))"
								 v-else
								 :src="baseUrl + (item.chongwutupian?item.chongwutupian.split(',')[0]:'')"
								 class="pet-image" />
							<div class="pet-status" v-if="item.zhuangtai">
								<span class="status-tag">{{item.zhuangtai}}</span>
							</div>
						</div>
						<div class="pet-info">
							<h3 class="pet-name">{{item.chongwumingcheng}}</h3>
							<div class="pet-details">
								<div class="detail-item">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
									</svg>
									<span>{{item.chongwuleixing}}</span>
								</div>
								<div class="detail-item">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<path d="M22 12h-4l-3 9L9 3l-3 9H2"></path>
									</svg>
									<span>{{item.jiankangzhuangkuang}}</span>
								</div>
							</div>
							<div class="pet-meta">
								<div class="meta-item">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
										<line x1="16" y1="2" x2="16" y2="6"></line>
										<line x1="8" y1="2" x2="8" y2="6"></line>
										<line x1="3" y1="10" x2="21" y2="10"></line>
									</svg>
									<span>{{item.addtime.split(' ')[0]}}</span>
								</div>
								<div class="meta-item">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
										<circle cx="12" cy="7" r="4"></circle>
									</svg>
									<span>{{item.zhanghao}}</span>
								</div>
								<div class="meta-item">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
									</svg>
									<span>{{item.storeupnum}}</span>
								</div>
							</div>
						</div>
					</div>
				</div>

				<!-- 空状态 -->
				<div v-if="dataList.length === 0" class="empty-state">
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
					</svg>
					<p>暂无宠物信息</p>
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
						name: '宠物信息'
					}
				],
				formSearch: {
					chongwumingcheng: '',
					chongwuleixing: '',
					zhuangtai: '',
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
				chongwuleixingOptions: [],
				zhuangtaiOptions: [],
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
			await this.$http.get('option/chongwuleixing/chongwuleixing').then(res => {
				if (res.data.code == 0) {
					this.chongwuleixingOptions = res.data.data;
					this.selectOptionsList.push({name:'宠物类型',list:this.chongwuleixingOptions,tableName: 'chongwuleixing',check: -1})
				}
			});
			this.zhuangtaiOptions = '已领养,待领养'.split(',');
			this.selectOptionsList.push({name:'状态',list:this.zhuangtaiOptions,tableName: 'zhuangtai',check: -1})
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
				if (this.formSearch.chongwumingcheng != '') searchWhere.chongwumingcheng = '%' + this.formSearch.chongwumingcheng + '%';
				if (this.formSearch.chongwuleixing != '') searchWhere.chongwuleixing = this.formSearch.chongwuleixing;
				if (this.formSearch.zhuangtai != '') searchWhere.zhuangtai = this.formSearch.zhuangtai;
				if(!this.centerType){
					params['sfsh'] = '是';
				}
				let user = JSON.parse(localStorage.getItem('sessionForm'))
				if (this.sortType) searchWhere.sort = this.sortType
				if (this.sortOrder) searchWhere.order = this.sortOrder
				this.$http.get(`chongwuxinxi/${this.centerType?'page':'list'}`, {params: Object.assign(params, searchWhere)}).then(res => {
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
				this.$router.push({path: '/index/chongwuxinxiDetail', query: params});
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

	.pet-list-container {
		max-width: 1400px;
		margin: 0 auto;
		padding: 20px;
		background: $gray-bg;
		min-height: 100vh;

		// 面包屑导航
		.breadcrumb-section {
			margin-bottom: 20px;

			.custom-breadcrumb {
				.item1 {
					a {
						color: $gray-text;
						text-decoration: none;
						transition: color 0.3s;

						&:hover {
							color: $primary-color;
						}
					}
				}

				.item2 {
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
			// 搜索和筛选区域
			.filter-section {
				background: $white;
				border-radius: $border-radius;
				padding: 24px;
				margin-bottom: 30px;
				box-shadow: $shadow;

				.search-card {
					margin-bottom: 20px;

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

				// 筛选选项
				.filter-options {
					.filter-group {
						padding: 16px 0;
						border-bottom: 1px solid $gray-light;

						&:last-child {
							border-bottom: none;
						}

						.filter-label {
							font-size: 14px;
							font-weight: 600;
							color: #333;
							margin-bottom: 12px;
						}

						.filter-items {
							display: flex;
							flex-wrap: wrap;
							gap: 12px;

							.filter-item {
								padding: 6px 16px;
								border: 1px solid $gray-border;
								border-radius: 20px;
								font-size: 14px;
								color: $gray-text;
								cursor: pointer;
								transition: all 0.3s;
								background: $white;

								&:hover {
									border-color: $primary-color;
									color: $primary-color;
								}

								&.active {
									background: $primary-color;
									border-color: $primary-color;
									color: $white;
								}
							}
						}
					}
				}

				// 排序选项
				.sort-section {
					margin-top: 16px;
					padding-top: 16px;
					border-top: 1px solid $gray-light;

					.sort-btn {
						display: inline-flex;
						align-items: center;
						gap: 6px;
						padding: 8px 16px;
						border: 1px solid $gray-border;
						border-radius: 6px;
						background: $white;
						color: $gray-text;
						font-size: 14px;
						cursor: pointer;
						transition: all 0.3s;

						svg {
							width: 16px;
							height: 16px;
						}

						&:hover {
							border-color: $primary-color;
							color: $primary-color;
						}

						&.active {
							background: $primary-color;
							border-color: $primary-color;
							color: $white;
						}
					}
				}
			}

			// 宠物列表
			.pet-list {
				.pet-grid {
					display: grid;
					grid-template-columns: repeat(4, 1fr);
					gap: 24px;
					margin-bottom: 40px;

					.pet-card {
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

						.pet-image-container {
							position: relative;
							height: 220px;
							overflow: hidden;

							.pet-image {
								width: 100%;
								height: 100%;
								object-fit: cover;
								transition: transform 0.3s;
							}

							.pet-status {
								position: absolute;
								top: 12px;
								right: 12px;

								.status-tag {
									background: rgba(255, 255, 255, 0.95);
									color: $primary-color;
									padding: 4px 12px;
									border-radius: 20px;
									font-size: 12px;
									font-weight: 600;
								}
							}
						}

						.pet-info {
							padding: 16px;

							.pet-name {
								font-size: 18px;
								font-weight: 600;
								color: #333;
								margin: 0 0 12px 0;
								overflow: hidden;
								text-overflow: ellipsis;
								white-space: nowrap;
							}

							.pet-details {
								margin-bottom: 12px;

								.detail-item {
									display: flex;
									align-items: center;
									gap: 6px;
									font-size: 14px;
									color: $gray-text;
									margin-bottom: 6px;

									svg {
										width: 16px;
										height: 16px;
										color: $primary-color;
									}

									span {
										overflow: hidden;
										text-overflow: ellipsis;
										white-space: nowrap;
									}
								}
							}

							.pet-meta {
								display: flex;
								justify-content: space-between;
								align-items: center;
								padding-top: 12px;
								border-top: 1px solid $gray-light;

								.meta-item {
									display: flex;
									align-items: center;
									gap: 4px;
									font-size: 12px;
									color: $gray-text;

									svg {
										width: 14px;
										height: 14px;
										color: $primary-color;
									}

									span {
										overflow: hidden;
										text-overflow: ellipsis;
										white-space: nowrap;
										max-width: 60px;
									}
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
						margin: 0;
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
		.pet-list-container .main-content .pet-list .pet-grid {
			grid-template-columns: repeat(3, 1fr);
		}
	}

	@media (max-width: 992px) {
		.pet-list-container .main-content .pet-list .pet-grid {
			grid-template-columns: repeat(2, 1fr);
		}
	}

	@media (max-width: 768px) {
		.pet-list-container {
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

					.filter-options .filter-group .filter-items {
						.filter-item {
							font-size: 13px;
							padding: 4px 12px;
						}
					}
				}

				.pet-list .pet-grid {
					grid-template-columns: 1fr;
					gap: 16px;
				}
			}
		}
	}
</style>