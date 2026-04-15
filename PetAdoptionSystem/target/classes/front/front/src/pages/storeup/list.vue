<template>
	<div class="storeup-list-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" to="/index/center"><a>个人中心</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item3"><a href="javascript:void(0);">我的收藏</a></el-breadcrumb-item>
			</el-breadcrumb>
		</div>

		<!-- 返回按钮 -->
		<div class="back-section">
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
					<path d="M19 21l-7-5-7 5V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2z"></path>
				</svg>
				我的收藏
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
								v-model="formSearch.name"
								placeholder="搜索收藏内容..."
								@keydown.enter.native="getStoreupList(1)"
								clearable
								class="search-input">
							</el-input>
						</div>
					</el-form-item>
					<el-button class="search-btn" type="primary" @click="getStoreupList(1)">
						<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<circle cx="11" cy="11" r="8"></circle>
							<path d="m21 21-4.35-4.35"></path>
						</svg>
						查询
					</el-button>
				</el-form>
			</el-card>
		</div>

		<!-- 收藏列表 -->
		<div class="storeup-section">
			<div class="storeup-grid">
				<div
					v-for="(item, index) in storeupList"
					:key="index"
					class="storeup-card"
					@click="toDetail(item)">
					<div class="card-image">
						<img
							v-if="item.picture && item.picture.substr(0,4)=='http'"
							:src="item.picture"
							:alt="item.name"
							class="image">
						<img
							v-else-if="item.picture && item.picture.substr(0,4)!='http'"
							:src="baseUrl + item.picture"
							:alt="item.name"
							class="image">
						<div v-else class="no-image">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M4 22h16a2 2 0 0 0 2-2V4a2 2 0 0 0-2-2H8a2 2 0 0 0-2 2v16a2 2 0 0 1-2 2Zm0 0a2 2 0 0 1-2-2v-9c0-1.1.9-2 2-2h2"></path>
								<path d="M18 14h-8"></path>
								<path d="M15 18h-5"></path>
								<path d="M10 6h8"></path>
							</svg>
						</div>
						<div class="card-type">
							{{ getTableName(item.tablename) }}
						</div>
					</div>
					<div class="card-content">
						<h3 class="card-title">{{ item.name }}</h3>
						<p class="card-desc" v-if="item.remark">{{ item.remark }}</p>
						<div class="card-meta">
							<div class="meta-item">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<circle cx="12" cy="12" r="10"></circle>
									<polyline points="12 6 12 12 16 14"></polyline>
								</svg>
								<span>{{ item.addtime ? item.addtime.split(' ')[0] : '-' }}</span>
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
			<div v-if="storeupList.length === 0" class="empty-state">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M19 21l-7-5-7 5V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2z"></path>
				</svg>
				<p>暂无收藏内容</p>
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
</template>

<script>
	import config from '@/config/config'
	export default {
		data() {
			return {
				layouts: '',
				baseUrl: config.baseUrl,
				formSearch: {
					name: ''
				},
				storeupType: 1,
				storeupList: [],
				total: 1,
				pageSize: 12, // 改为12，方便3x4或4x3布局
				pageSizes: [],
				totalPage: 1
			}
		},
		created() {
			this.storeupType = localStorage.getItem('storeupType');
			this.getStoreupList(1);
		},
		methods: {
			backClick() {
				this.$router.push('/index/center')
			},
			getStoreupList(page) {
				let params = {page, limit: this.pageSize, type: this.storeupType, userid: Number(localStorage.getItem('frontUserid')),sort:"addtime",order:"desc"};
				let searchWhere = {
				};
				if (this.formSearch.name != '') searchWhere.name = '%' + this.formSearch.name + '%';
				this.$http.get('storeup/list', {params: Object.assign(params, searchWhere)}).then(res => {
					if (res.data.code == 0) {
						this.storeupList = res.data.data.list;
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
				this.getStoreupList(page);
			},
			prevClick(page) {
				this.getStoreupList(page);
			},
			sizeChange(size){
				this.pageSize = size
				this.getStoreupList(1);
			},
			nextClick(page) {
				this.getStoreupList(page);
			},
			toDetail(item) {
				this.$router.push({path: `/index/${item.tablename}Detail`, query: {id:item.refid,storeupType:1}});
			},
			// 获取表名中文名称
			getTableName(tablename) {
				const tableNames = {
					'news': '新闻',
					'forumtype': '论坛分类',
					'forum': '论坛帖子',
					'forumreport': '论坛举报',
					'news': '新闻资讯',
					'yuangong': '员工信息',
					'gerenxinxi': '个人信息',
					'huiyuanxinxi': '会员信息',
					'huiyuanleixing': '会员类型',
					'dianpu': '店铺信息',
					'dianpuleixing': '店铺类型',
					'peichong': '配宠服务',
					'peichongleixing': '配宠类型',
					'chongwuxinxi': '宠物信息',
					'chongwupinzhong': '宠物品种',
					'lingyangxinxi': '领养信息',
					'lingyangjilu': '领养记录'
				};
				return tableNames[tablename] || tablename;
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

	.storeup-list-container {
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

		// 收藏列表
		.storeup-section {
			.storeup-grid {
				display: grid;
				grid-template-columns: repeat(4, 1fr);
				gap: 24px;
				margin-bottom: 40px;

				.storeup-card {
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

						.image {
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

						.card-title {
							font-size: 16px;
							font-weight: 600;
							color: #333;
							margin: 0 0 8px;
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
							margin-bottom: 12px;
							display: -webkit-box;
							-webkit-line-clamp: 2;
							-webkit-box-orient: vertical;
							overflow: hidden;
						}

						.card-meta {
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
		.storeup-list-container .storeup-section .storeup-grid {
			grid-template-columns: repeat(3, 1fr);
		}
	}

	@media (max-width: 768px) {
		.storeup-list-container {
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

			.storeup-section .storeup-grid {
				grid-template-columns: repeat(2, 1fr);
				gap: 16px;

				.storeup-card {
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
	}
</style>
