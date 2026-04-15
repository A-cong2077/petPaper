<template>
	<div class="my-forum-list-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" to="/index/center"><a>个人中心</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item3"><a href="javascript:void(0);">我的发布</a></el-breadcrumb-item>
			</el-breadcrumb>
		</div>

		<!-- 返回按钮 -->
		<div class="back-section">
			<el-button class="back-btn" @click="backClick">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M19 12H5"></path>
					<path d="M12 19l-7-7 7-7"></path>
				</svg>
				返回个人中心
			</el-button>
		</div>

		<!-- 页面标题 -->
		<div class="page-header">
			<h1 class="page-title">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
				</svg>
				我的帖子发布
			</h1>
			<el-button type="primary" class="add-btn" @click="toAdd">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"></path>
				</svg>
				发布新帖子
			</el-button>
		</div>

		<!-- 帖子列表 -->
		<div class="forum-list">
			<div class="forum-grid">
				<div v-for="(item, index) in tableData" :key="item.id" class="forum-card">
					<div class="card-image">
						<img v-if="item.cover"
							 :src="$config.baseUrl + item.cover.split(',')[0]"
							 :alt="item.title"
							 :preview-src-list="[$config.baseUrl + item.cover.split(',')[0]]" />
						<div v-else class="no-image">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
							</svg>
						</div>
					</div>
					<div class="card-content">
						<h3 class="post-title">{{item.title}}</h3>
						<div class="post-meta">
							<div class="meta-item">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<circle cx="12" cy="12" r="10"></circle>
									<polyline points="12 6 12 12 16 14"></polyline>
								</svg>
								<span>{{item.addtime}}</span>
							</div>
							<div class="meta-item" :class="{ 'top-item': item.istop == 1 }">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M12 2L15.09 8.26L22 9.27L17 14.14L18.18 21L12 17.77L5.82 21L7 14.14L2 9.27L8.91 8.26L12 2Z"></path>
								</svg>
								<span>{{item.istop==1?'已置顶':'未置顶'}}</span>
							</div>
							<div class="meta-item" v-if="item.toptime">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<circle cx="12" cy="12" r="10"></circle>
									<polyline points="12 6 12 12 16 14"></polyline>
								</svg>
								<span>置顶时间：{{item.toptime}}</span>
							</div>
							<div class="meta-item anonymous" :class="{ 'is-anon': item.isanon == 1 }">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
									<circle cx="12" cy="7" r="4"></circle>
								</svg>
								<span>{{item.isanon==1?'匿名发布':'实名发布'}}</span>
							</div>
							<div class="meta-item deleted" v-if="item.delflag == 1">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<polyline points="3 6 5 6 21 6"></polyline>
									<path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
								</svg>
								<span>已删除</span>
							</div>
						</div>
					</div>
					<div class="card-actions">
						<el-button class="edit-btn" size="small" @click="handleEdit(index, item)">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
								<path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
							</svg>
							修改
						</el-button>
						<el-button class="delete-btn" size="small" type="danger" @click="handleDelete(index, item)">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polyline points="3 6 5 6 21 6"></polyline>
								<path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
							</svg>
							删除
						</el-button>
					</div>
				</div>
			</div>

			<!-- 空状态 -->
			<div v-if="tableData.length === 0" class="empty-state">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
				</svg>
				<p>您还没有发布任何帖子</p>
				<el-button type="primary" @click="toAdd">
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
			:page-sizes="[12, 24, 36, 48]"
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
</template>

<script>
	export default {
		data() {
			return {
				layouts: '',
				tableData: [],
				total: 1,
				pageSize: 12, // 改为12，方便3x4布局
				totalPage: 1
			}
		},
		created() {
			this.getMyForumList(1);
		},
		methods: {
			backClick() {
				this.$router.push('/index/center')
			},
			toAdd() {
				this.$router.push('/index/forumAdd');
			},
			getMyForumList(page) {
				this.$http.get('forum/page', {params: {page, limit: this.pageSize, parentid: 0, sort: 'istop,toptime', order: 'desc,desc'}}).then(res => {
					if (res.data.code == 0) {
						this.tableData = res.data.data.list;
						this.total = res.data.data.total;
						this.pageSize = Number(res.data.data.pageSize);
						this.totalPage = res.data.data.totalPage;
					}
				});
			},
			curChange(page) {
				this.getMyForumList(page);
			},
			sizeChange(size){
				this.pageSize = size
				this.getMyForumList(1);
			},
			prevClick(page) {
				this.getMyForumList(page);
			},
			nextClick(page) {
				this.getMyForumList(page);
			},
			handleEdit(index, row) {
				this.$router.push({path: '/index/forumAdd', query: {id: row.id}})
			},
			handleDelete(index, row) {
				this.$confirm('是否确认删除此帖子？', '提示', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					let delIds = new Array();
					delIds.push(row.id);
					this.$http.post('forum/delete', delIds).then(res => {
						if (res.data.code == 0) {
							this.$message({
								type: 'success',
								message: '删除成功!',
								duration: 1500,
								onClose: () => {
									this.getMyForumList(1);
								}
							});
						}
					});
				}).catch(() => {});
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

	.my-forum-list-container {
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
					box-shadow: $shadow;
					transition: all 0.3s;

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
							margin: 0 0 16px;
							line-height: 1.4;
							display: -webkit-box;
							-webkit-line-clamp: 2;
							-webkit-box-orient: vertical;
							overflow: hidden;
						}

						.post-meta {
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
									flex-shrink: 0;
								}

								&.top-item {
									color: $warning-color;

									svg {
										color: $warning-color;
									}
								}

								&.anonymous {
									&.is-anon {
										color: $primary-color;

										svg {
											color: $primary-color;
										}
									}
								}

								&.deleted {
									color: $danger-color;

									svg {
										color: $danger-color;
									}
								}
							}
						}
					}

					.card-actions {
						padding: 0 20px 20px;
						display: flex;
						gap: 12px;

						.el-button {
							flex: 1;
							display: inline-flex;
							align-items: center;
							justify-content: center;
							gap: 6px;
							padding: 8px 16px;
							font-size: 13px;

							svg {
								width: 14px;
								height: 14px;
							}

							&.edit-btn {
								border-color: $primary-color;
								color: $primary-color;

								&:hover {
									background: $primary-color;
									border-color: $primary-color;
									color: $white;
								}
							}

							&.delete-btn {
								&:hover {
									opacity: 0.8;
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
		.my-forum-list-container .forum-list .forum-grid {
			grid-template-columns: repeat(2, 1fr);
		}
	}

	@media (max-width: 768px) {
		.my-forum-list-container {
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

			.forum-list {
				.forum-grid {
					grid-template-columns: 1fr;
					gap: 16px;

					.forum-card {
						.card-image {
							height: 160px;
						}

						.card-content {
							padding: 16px;

							.post-title {
								font-size: 15px;
							}
						}

						.card-actions {
							padding: 0 16px 16px;
						}
					}
				}
			}
		}
	}
</style>