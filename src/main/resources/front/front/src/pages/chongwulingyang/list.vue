<template>
	<div class="adoption-list-container">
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
						<el-button class="add-btn" v-if="btnAuth('chongwulingyang','新增')" type="primary" @click="add('/index/chongwulingyangAdd')">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<line x1="12" y1="5" x2="12" y2="19"></line>
								<line x1="5" y1="12" x2="19" y2="12"></line>
							</svg>
							新增申请
						</el-button>
					</el-form>
				</div>
			</div>

			<!-- 领养申请列表 -->
			<div class="adoption-list">
				<div class="adoption-grid">
					<div v-for="(item,index) in dataList" :key="index" class="adoption-card" @click="toDetail(item)">
						<div class="adoption-image-container">
							<img @click.stop="imgPreView(item.chongwutupian)"
								 v-if="item.chongwutupian && item.chongwutupian.substr(0,4)=='http'&&item.chongwutupian.split(',w').length>1"
								 :src="item.chongwutupian"
								 class="adoption-image" />
							<img @click.stop="imgPreView(item.chongwutupian.split(',')[0])"
								 v-else-if="item.chongwutupian && item.chongwutupian.substr(0,4)=='http'"
								 :src="item.chongwutupian.split(',')[0]"
								 class="adoption-image" />
							<img @click.stop="imgPreView(baseUrl + (item.chongwutupian?item.chongwutupian.split(',')[0]:''))"
								 v-else
								 :src="baseUrl + (item.chongwutupian?item.chongwutupian.split(',')[0]:'')"
								 class="adoption-image" />
							<div class="adoption-overlay" v-if="item.sfsh === '是'">
								<span class="status-badge approved">已审核</span>
							</div>
						</div>
						<div class="adoption-info">
							<h3 class="adoption-title">{{item.chongwumingcheng}}</h3>
							<div class="adoption-id">申请编号：{{item.lingyangbianhao}}</div>
							<div class="adoption-details">
								<div class="detail-item">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
									</svg>
									<span class="label">品种：</span>
									<span class="value">{{item.chongwupinzhong || '未填写'}}</span>
								</div>
								<div class="detail-item">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<circle cx="12" cy="12" r="10"></circle>
										<line x1="12" y1="8" x2="12" y2="12"></line>
										<line x1="12" y1="16" x2="12.01" y2="16"></line>
									</svg>
									<span class="label">性别：</span>
									<span class="value">{{item.xingbie || '未填写'}}</span>
								</div>
								<div class="detail-item">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<rect x="3" y="11" width="18" height="10" rx="2" ry="2"></rect>
										<path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
									</svg>
									<span class="label">年龄：</span>
									<span class="value">{{item.nianling || '未填写'}}</span>
								</div>
							</div>
							<div class="adoption-people">
								<div class="people-group">
									<h4>申请人信息</h4>
									<div class="people-info">
										<div class="info-row">
											<span class="name">{{item.xingming || item.zhanghao}}</span>
											<span class="account">（{{item.zhanghao}}）</span>
										</div>
										<div class="info-row">
											<span class="time">申请时间：{{item.shenqingshijian}}</span>
										</div>
									</div>
								</div>
								<div class="people-group" v-if="item.lingyangrenxingming || item.lingyangrenzhanghao">
									<h4>领养人信息</h4>
									<div class="people-info">
										<div class="info-row">
											<span class="name">{{item.lingyangrenxingming || item.lingyangrenzhanghao}}</span>
											<span class="account">（{{item.lingyangrenzhanghao}}）</span>
										</div>
									</div>
								</div>
							</div>
							<div class="adoption-footer">
								<div class="date-info">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
										<line x1="16" y1="2" x2="16" y2="6"></line>
										<line x1="8" y1="2" x2="8" y2="6"></line>
										<line x1="3" y1="10" x2="21" y2="10"></line>
									</svg>
									<span>{{item.addtime.split(' ')[0]}}</span>
								</div>
								<div class="status-indicator">
									<span class="status-dot" :class="item.sfsh"></span>
									<span class="status-text">{{getStatusText(item.sfsh)}}</span>
								</div>
							</div>
						</div>
					</div>
				</div>

				<!-- 空状态 -->
				<div v-if="dataList.length === 0" class="empty-state">
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
						<polyline points="14,2 14,8 20,8"></polyline>
						<line x1="16" y1="13" x2="8" y2="13"></line>
						<line x1="16" y1="17" x2="8" y2="17"></line>
					</svg>
					<p>暂无领养申请</p>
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
						name: '宠物领养'
					}
				],
				formSearch: {
					chongwumingcheng: '',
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
				if (this.formSearch.chongwumingcheng != '') searchWhere.chongwumingcheng = '%' + this.formSearch.chongwumingcheng + '%';
				if(!this.centerType){
					params['sfsh'] = '是';
				}
				let user = JSON.parse(localStorage.getItem('sessionForm'))
				if (this.sortType) searchWhere.sort = this.sortType
				if (this.sortOrder) searchWhere.order = this.sortOrder
				this.$http.get(`chongwulingyang/${this.centerType?'page':'list'}`, {params: Object.assign(params, searchWhere)}).then(res => {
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
				this.$router.push({path: '/index/chongwulingyangDetail', query: params});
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
			getStatusText(sfsh) {
				switch(sfsh) {
					case '是':
						return '已通过';
					case '否':
						return '未通过';
					default:
						return '待审核';
				}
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

	.adoption-list-container {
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

			// 领养申请列表
			.adoption-list {
				.adoption-grid {
					display: grid;
					grid-template-columns: repeat(3, 1fr);
					gap: 24px;
					margin-bottom: 40px;

					.adoption-card {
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

						.adoption-image-container {
							position: relative;
							height: 220px;
							overflow: hidden;

							.adoption-image {
								width: 100%;
								height: 100%;
								object-fit: cover;
							}

							.adoption-overlay {
								position: absolute;
								top: 12px;
								right: 12px;

								.status-badge {
									background: rgba(255, 255, 255, 0.95);
									color: $success-color;
									padding: 4px 12px;
									border-radius: 20px;
									font-size: 12px;
									font-weight: 600;
									}
							}
						}

						.adoption-info {
							padding: 20px;

							.adoption-title {
								font-size: 20px;
								font-weight: 600;
								color: #333;
								margin: 0 0 8px 0;
								overflow: hidden;
								text-overflow: ellipsis;
								white-space: nowrap;
							}

							.adoption-id {
								font-size: 14px;
								color: $gray-text;
								margin-bottom: 16px;
								font-family: 'Courier New', monospace;
							}

							.adoption-details {
								margin-bottom: 16px;

								.detail-item {
									display: flex;
									align-items: center;
									gap: 8px;
									margin-bottom: 8px;

									svg {
										width: 16px;
										height: 16px;
										color: $primary-color;
										flex-shrink: 0;
									}

									.label {
										font-size: 14px;
										color: $gray-text;
										flex-shrink: 0;
									}

									.value {
										font-size: 14px;
										color: #333;
									}
								}
							}

							.adoption-people {
								margin-bottom: 16px;

								.people-group {
									margin-bottom: 12px;

									&:last-child {
										margin-bottom: 0;
									}

									h4 {
										font-size: 14px;
										font-weight: 600;
										color: #333;
										margin: 0 0 8px 0;
									}

									.people-info {
										.info-row {
											display: flex;
											gap: 8px;
											margin-bottom: 4px;

											&:last-child {
												margin-bottom: 0;
											}

											.name {
												font-size: 14px;
												font-weight: 500;
												color: #333;
											}

											.account {
												font-size: 13px;
												color: $gray-text;
											}

											.time {
												font-size: 13px;
												color: $gray-text;
											}
										}
									}
								}
							}

							.adoption-footer {
								display: flex;
								justify-content: space-between;
								align-items: center;
								padding-top: 12px;
								border-top: 1px solid $gray-light;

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

								.status-indicator {
									display: flex;
									align-items: center;
									gap: 6px;

									.status-dot {
										width: 8px;
										height: 8px;
										border-radius: 50%;

										&.是 {
											background-color: $success-color;
										}

										&.否 {
											background-color: $danger-color;
										}

										&.待审核 {
											background-color: $warning-color;
										}
									}

									.status-text {
										font-size: 13px;
										font-weight: 500;

										&.是 {
											color: $success-color;
										}

										&.否 {
											color: $danger-color;
										}

										&.待审核 {
											color: $warning-color;
										}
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
		.adoption-list-container .main-content .adoption-list .adoption-grid {
			grid-template-columns: repeat(2, 1fr);
		}
	}

	@media (max-width: 768px) {
		.adoption-list-container {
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

				.adoption-list .adoption-grid {
					grid-template-columns: 1fr;
					gap: 16px;
				}
			}
		}
	}
</style>