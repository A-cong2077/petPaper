<template>
	<div class="news-detail-container">
		<!-- 面包屑导航 -->
		<div class="breadcrumb-section">
			<el-breadcrumb :separator="''" class="custom-breadcrumb">
				<el-breadcrumb-item class="item1" to="/"><a>首页</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item2" to="/index/news"><a>新闻资讯</a></el-breadcrumb-item>
				<el-breadcrumb-item class="item3"><a href="javascript:void(0);">详情</a></el-breadcrumb-item>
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

		<div class="main-content">
			<!-- 左侧内容区 -->
			<div class="content-area">
				<!-- 文章详情 -->
				<el-card class="article-card" shadow="hover">
					<div class="article-header">
						<h1 class="article-title">{{detail.title}}</h1>
						<div class="article-meta">
							<div class="meta-item">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<circle cx="12" cy="12" r="10"></circle>
									<polyline points="12 6 12 12 16 14"></polyline>
								</svg>
								<span>{{detail.addtime ? detail.addtime.split(' ')[0] : '-'}}</span>
							</div>
							<div class="meta-item" v-if="detail.name">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
									<circle cx="12" cy="7" r="4"></circle>
								</svg>
								<span>{{detail.name}}</span>
							</div>
							<div class="meta-item">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
									<circle cx="12" cy="12" r="3"></circle>
								</svg>
								<span>{{detail.clicknum || 0}}</span>
							</div>
							<div class="meta-item">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M14 9V5a3 3 0 0 0-3-3l-4 9v11h11.28a2 2 0 0 0 2-1.7l1.38-9a2 2 0 0 0-2-2.3zM7 22H4a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2h3"></path>
								</svg>
								<span>{{detail.thumbsupnum || 0}}</span>
							</div>
							<div class="meta-item">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M19 21l-7-5-7 5V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2z"></path>
								</svg>
								<span>{{detail.storeupnum || 0}}</span>
							</div>
						</div>
					</div>

					<div class="article-actions">
						<el-button
							:class="['action-btn', zanType ? 'active' : '']"
							@click="zanClick">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M14 9V5a3 3 0 0 0-3-3l-4 9v11h11.28a2 2 0 0 0 2-1.7l1.38-9a2 2 0 0 0-2-2.3zM7 22H4a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2h3"></path>
							</svg>
							{{zanType ? '已点赞' : '点赞'}}
						</el-button>
						<el-button
							:class="['action-btn', collectType ? 'active' : '']"
							@click="collectClick">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M19 21l-7-5-7 5V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2z"></path>
							</svg>
							{{collectType ? '已收藏' : '收藏'}}
						</el-button>
					</div>

					<div class="article-content ql-snow ql-editor" v-html="detail.content"></div>
				</el-card>

				<!-- 上一篇/下一篇 -->
				<div class="navigation-box">
					<el-card class="nav-card" shadow="hover">
						<div class="nav-btn prev-btn" @click="prepDetailClick" :class="{ disabled: currentIndex === 0 }">
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polyline points="15 18 9 12 15 6"></polyline>
							</svg>
							<span>上一篇</span>
						</div>
						<div class="nav-btn next-btn" @click="nextDetailClick" :class="{ disabled: currentIndex === allList.length - 1 }">
							<span>下一篇</span>
							<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polyline points="9 18 15 12 9 6"></polyline>
							</svg>
						</div>
					</el-card>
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
							@click="toDetail(item.id)">
							<div class="hot-rank" :class="{ 'top-three': item.rank <= 3 }">
								{{ item.rank || hotList.indexOf(item) + 1 }}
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
				id: 0,
				detail: {},
				zanType: false,
				zanForm: {},
				collectType:false,
				collectForm: {},
				baseUrl:'',
				hotList: [],
				categoryList: [],
				currentIndex: 0,
				allList: [],
				storeupType: false,
			}
		},
		created() {
			if(this.$route.query.storeupType&&this.$route.query.storeupType!=0) {
				this.storeupType = true
			}
			this.id = this.$route.query.id
			this.baseUrl = this.$config.baseUrl;
			this.getCategoryList()
			this.getDetail()
			this.getNewsList()
			this.getHotList()
		},
		watch:{
			$route(newValue) {
				this.id = this.$route.query.id
			    this.getDetail()
			}
		},
		methods: {
			backClick() {
				if(this.storeupType){
					history.back()
				}else {
					this.$router.push({path: '/index/news'});
				}
			},
			getNewsList() {
				let params = {page:1, limit: 100,sort:'addtime',order:'desc'};
				this.$http.get('news/list', {params: params}).then(res => {
					if (res.data.code == 0) {
						for(let x in res.data.data.list){
							if(res.data.data.list[x].id == this.id){
								this.currentIndex = Number(x)
								break
							}
						}
						this.allList = res.data.data.list
					}
				});
			},
			// 上一篇
			prepDetailClick(){
				if(this.currentIndex == 0){
					this.$message.error('已经是第一篇了')
					return false
				}
				this.currentIndex--
				this.$router.push({path: '/index/newsDetail', query: {id: this.allList[this.currentIndex].id}});
			},
			// 下一篇
			nextDetailClick(){
				if(this.currentIndex == this.allList.length - 1){
					this.$message.error('已经是最后一篇了')
					return false
				}
				this.currentIndex++
				this.$router.push({path: '/index/newsDetail', query: {id: this.allList[this.currentIndex].id}});
			},
			getCategoryList(){
				this.$http.get('newstype/list', {}).then(res => {
					if (res.data.code == 0) {
						this.categoryList = res.data.data;
					}
				});
			},
			// 获取热门列表
			getHotList(){
				let params = {page:1, limit: 4,sort:'addtime',order:'desc'};
				this.$http.get('news/autoSort', {params: params}).then(res => {
					if (res.data.code == 0) {
						this.hotList = res.data.data.list;
					}
				});
			},
			// 跳转详情
			toDetail(id){
				this.$router.push({path: '/index/newsDetail', query: {id: id}});
			},
			getDetail(){
				this.$http.get(`news/detail/${this.id}`,{}).then(res=>{
					if(res.data&&res.data.code==0){
						this.detail = res.data.data
						window.scrollTo(0, 100)
						this.getZan()
						this.getCollect()
					}
				})
			},
			getZan() {
				this.$http.get('storeup/list', {
					params: {
						page: 1,
						limit: 1,
						type: '21',
						userid: Number(localStorage.getItem('frontUserid')),
						tablename: 'news',
						refid: this.id
					}
				}).then(res=>{
					if(res.data&&res.data.code==0){
						if(res.data.data.list.length){
							this.zanType = true
							this.zanForm = res.data.data.list[0]
						}else{
							this.zanType = false
						}
					}
				})
			},
			getCollect(){
				this.$http.get('storeup/list', {
					params: {
						page: 1,
						limit: 1,
						type: '1',
						userid: Number(localStorage.getItem('frontUserid')),
						tablename: 'news',
						refid: this.id
					}
				}).then(res=>{
					if(res.data&&res.data.code==0){
						if(res.data.data.list.length){
							this.collectType = true
							this.collectForm = res.data.data.list[0]
						}else{
							this.collectType = false
						}
					}
				})
			},
			zanClick() {
				if(this.zanType){
					this.$http.post('storeup/delete', [this.zanForm.id]).then(res => {
						if (res.data && res.data.code == 0) {
							this.$message.success('取消成功')
							this.detail.thumbsupnum--
							this.$http.post('news/update',this.detail).then(obj=>{})
							this.getZan()
						}
					})
				}else{
					let data = {
						name: this.detail.title,
						picture: this.detail.picture,
						refid: this.detail.id,
						type: '21',
						tablename: 'news',
						userid: Number(localStorage.getItem('frontUserid')),
					}
					this.$http.post('storeup/add', data).then(res => {
						if (res.data && res.data.code == 0) {
							this.$message.success('点赞成功')
							this.detail.thumbsupnum++
							this.$http.post('news/update',this.detail).then(obj=>{})
							this.getZan()
						}
					})
				}
			},
			collectClick(){
				if(this.collectType){
					this.$http.post('storeup/delete', [this.collectForm.id]).then(res => {
						if (res.data && res.data.code == 0) {
							this.$message.success('取消成功')
							this.detail.storeupnum--
							this.$http.post('news/update',this.detail).then(obj=>{})
							this.getCollect()
						}
					})
				}else{
					let data = {
						name: this.detail.title,
						picture: this.detail.picture,
						refid: this.detail.id,
						type: '1',
						tablename: 'news',
						userid: Number(localStorage.getItem('frontUserid')),
					}
					this.$http.post('storeup/add', data).then(res => {
						if (res.data && res.data.code == 0) {
							this.detail.storeupnum++
							this.$http.post('news/update',this.detail).then(obj=>{})
							this.$message.success('收藏成功')
							this.getCollect()
						}
					})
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

	.news-detail-container {
		max-width: 1200px;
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

		// 主内容区
		.main-content {
			display: grid;
			grid-template-columns: 1fr 350px;
			gap: 30px;

			.content-area {
				// 文章卡片
				.article-card {
					border-radius: $border-radius;
					overflow: hidden;
					margin-bottom: 24px;

					:deep(.el-card__body) {
						padding: 0;
					}

					.article-header {
						padding: 30px 30px 20px;

						.article-title {
							font-size: 28px;
							font-weight: 600;
							color: #333;
							margin: 0 0 20px;
							line-height: 1.4;
						}

						.article-meta {
							display: flex;
							gap: 24px;
							flex-wrap: wrap;

							.meta-item {
								display: flex;
								align-items: center;
								gap: 6px;
								font-size: 14px;
								color: $gray-text;

								svg {
									width: 16px;
									height: 16px;
								}
							}
						}
					}

					.article-actions {
						padding: 0 30px 20px;
						display: flex;
						gap: 16px;

						.action-btn {
							display: flex;
							align-items: center;
							gap: 6px;
							padding: 10px 20px;
							background: $gray-light;
							color: $gray-text;
							border: 1px solid $gray-border;
							border-radius: 20px;
							transition: all 0.3s;

							svg {
								width: 16px;
								height: 16px;
							}

							&:hover {
								color: $primary-color;
								border-color: $primary-color;
								background: #fff5ed;
							}

							&.active {
								color: $white;
								background: $primary-color;
								border-color: $primary-color;
							}
						}
					}

					.article-content {
						padding: 0 30px 30px;
						font-size: 16px;
						line-height: 1.8;
						color: #333;

						:deep(img) {
							max-width: 100%;
							height: auto;
							border-radius: $border-radius;
							margin: 10px 0;
						}

						:deep(p) {
							margin-bottom: 16px;
						}

						:deep(h1),
						:deep(h2),
						:deep(h3),
						:deep(h4),
						:deep(h5),
						:deep(h6) {
							margin-top: 24px;
							margin-bottom: 16px;
							color: #333;
						}
					}
				}

				// 导航卡片
				.navigation-box {
					.nav-card {
						border-radius: $border-radius;
						overflow: hidden;

						:deep(.el-card__body) {
							padding: 20px;
							display: flex;
							justify-content: space-between;
							gap: 20px;
						}

						.nav-btn {
							display: flex;
							align-items: center;
							gap: 8px;
							padding: 12px 24px;
							background: $white;
							color: $gray-text;
							border: 1px solid $gray-border;
							border-radius: 6px;
							cursor: pointer;
							transition: all 0.3s;
							flex: 1;
							justify-content: center;

							svg {
								width: 16px;
								height: 16px;
							}

							&:hover:not(.disabled) {
								color: $primary-color;
								border-color: $primary-color;
								background: #fff5ed;
							}

							&.disabled {
								color: #ccc;
								cursor: not-allowed;
								opacity: 0.6;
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
						gap: 12px;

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

							.hot-rank {
								width: 24px;
								height: 24px;
								display: flex;
								align-items: center;
								justify-content: center;
								background: $gray-border;
								color: $gray-text;
								border-radius: 50%;
								font-size: 12px;
								font-weight: 600;
								flex-shrink: 0;

								&.top-three {
									background: linear-gradient(135deg, $primary-light, $primary-color);
									color: $white;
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
		.news-detail-container .main-content {
			grid-template-columns: 1fr;

			.sidebar .hot-news-card {
				position: static;
			}
		}
	}

	@media (max-width: 768px) {
		.news-detail-container {
			padding: 10px;

			.back-section {
				margin-bottom: 16px;
			}

			.main-content {
				gap: 20px;

				.content-area {
					.article-card {
						.article-header {
							padding: 20px;

							.article-title {
								font-size: 22px;
							}

							.article-meta {
								gap: 16px;

								.meta-item {
									font-size: 13px;
								}
							}
						}

						.article-actions {
							padding: 0 20px 20px;

							.action-btn {
								padding: 8px 16px;
								font-size: 13px;
							}
						}

						.article-content {
							padding: 0 20px 20px;
							font-size: 15px;
						}
					}

					.navigation-box .nav-card :deep(.el-card__body) {
						padding: 16px;
						flex-direction: column;

						.nav-btn {
							padding: 10px;
							font-size: 13px;
						}
					}
				}

				.sidebar .hot-news-card {
					:deep(.el-card__body) {
						padding: 16px;
					}

					.hot-list .hot-item {
						padding: 10px;

						.hot-content {
							.hot-title {
								font-size: 13px;
							}
						}
					}
				}
			}
		}
	}
</style>