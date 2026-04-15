<template>
	<div class="home-preview">
		<!-- 公告区域 -->
		<div id="animate_newsnews" class="news-section animate__animated">
			<div class="section-header">
				<div class="header-content">
					<h2 class="section-title">
						<svg class="title-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M22 17H2a3 3 0 0 0 3-3V9a7 7 0 0 1 14 0v5a3 3 0 0 0 3 3zm-8.27 4a2 2 0 0 1-3.46 0"></path>
						</svg>
						平台公告
					</h2>
					<p class="section-subtitle">Platform Announcements</p>
				</div>
				<div class="section-decoration"></div>
			</div>

			<div class="news-container">
				<!-- 左侧公告卡片区域 -->
				<div class="featured-news">
					<!-- 第一个公告卡片 -->
					<div v-if="newsList.length > 0" class="featured-card" @click="toDetail('newsDetail', newsList[0])">
						<div class="card-image">
							<img :src="newsList[0].picture ? baseUrl + newsList[0].picture : '/static/img/default-news.jpg'" :alt="newsList[0].title">
						</div>
						<div class="card-content">
							<h3 class="card-title">{{newsList[0].title}}</h3>
							<p class="card-desc">{{newsList[0].introduction}}</p>
							<div class="card-meta">
								<span class="meta-item">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<circle cx="12" cy="12" r="10"></circle>
										<polyline points="12 6 12 12 16 14"></polyline>
									</svg>
									{{newsList[0].addtime.split(' ')[0]}}
								</span>
							</div>
						</div>
					</div>

					<!-- 第二个公告卡片 -->
					<div v-if="newsList.length > 1" class="featured-card" @click="toDetail('newsDetail', newsList[1])">
						<div class="card-image">
							<img :src="newsList[1].picture ? baseUrl + newsList[1].picture : '/static/img/default-news.jpg'" :alt="newsList[1].title">
						</div>
						<div class="card-content">
							<h3 class="card-title">{{newsList[1].title}}</h3>
							<p class="card-desc">{{newsList[1].introduction}}</p>
							<div class="card-meta">
								<span class="meta-item">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<circle cx="12" cy="12" r="10"></circle>
										<polyline points="12 6 12 12 16 14"></polyline>
									</svg>
									{{newsList[1].addtime.split(' ')[0]}}
								</span>
							</div>
						</div>
					</div>
				</div>

				<!-- 右侧公告列表 -->
				<div class="news-list">
					<div class="list-header">
						<h3>最新公告</h3>
						<span class="list-count">共 {{newsList.length}} 条</span>
					</div>
					<div class="news-grid">
						<div v-for="(item, index) in newsList.slice(2, 7)"
							 :key="index"
							 class="news-item"
							 @click="toDetail('newsDetail', item)">
							<div class="news-icon">
								<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M22 17H2a3 3 0 0 0 3-3V9a7 7 0 0 1 14 0v5a3 3 0 0 0 3 3zm-8.27 4a2 2 0 0 1-3.46 0"></path>
								</svg>
							</div>
							<div class="news-content">
								<h4 class="news-title">{{item.title}}</h4>
								<p class="news-desc">{{item.introduction}}</p>
								<div class="news-footer">
									<span class="news-date">{{item.addtime.split(' ')[0]}}</span>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div class="section-footer">
				<button class="more-button" @click="moreBtn('news')">
					<span>查看更多公告</span>
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<polyline points="9 18 15 12 9 6"></polyline>
					</svg>
				</button>
			</div>
		</div>

		<!-- 宠物信息推荐 -->
		<div id="animate_recommendchongwuxinxi" class="pets-section animate__animated">
			<div class="section-header">
				<div class="header-content">
					<h2 class="section-title">
						<svg class="title-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
						</svg>
						宠物推荐
					</h2>
					<p class="section-subtitle">Find Your Perfect Companion</p>
				</div>
				<div class="section-decoration"></div>
			</div>

			<div class="pets-container" v-if="chongwuxinxiRecommend.length">
				<!-- 宠物卡片网格 -->
				<div class="pets-grid">
					<div v-for="(item, index) in chongwuxinxiRecommend.slice(0, 8)"
						 :key="index"
						 class="pet-card"
						 @click="toDetail('chongwuxinxiDetail', item)">
						<div class="pet-image-container">
							<img :src="item.chongwutupian ? baseUrl + item.chongwutupian.split(',')[0] : '/static/img/default-pet.jpg'"
								 :alt="item.chongwumingcheng"
								 class="pet-image">
							<div class="pet-status" v-if="item.jiankangzhuangkuang">
								<span class="status-label">{{item.jiankangzhuangkuang}}</span>
							</div>
						</div>
						<div class="pet-info">
							<h3 class="pet-name">{{item.chongwumingcheng}}</h3>
							<div class="pet-details">
								<span class="pet-type">{{item.chongwuleixing}}</span>
							</div>
							<div class="pet-actions">
								<button class="adopt-btn">
									<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
										<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
									</svg>
									申请领养
								</button>
							</div>
						</div>
					</div>
				</div>
			</div>

			<div v-else class="no-pets">
				<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
					<path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path>
				</svg>
				<p>暂无待领养的宠物</p>
			</div>

			<div class="section-footer">
				<button class="more-button" @click="moreBtn('chongwuxinxi')">
					<span>查看更多宠物</span>
					<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
						<polyline points="9 18 15 12 9 6"></polyline>
					</svg>
				</button>
			</div>
		</div>
	</div>
</template>

<script>
import 'animate.css'
import Swiper from "swiper";

	export default {
		//数据集合
		data() {
			return {
				baseUrl: '',
				newsList: [],
				chongwuxinxiRecommend: [],


				newListSwiper13news: null,



			}
		},
		created() {
			this.baseUrl = this.$config.baseUrl;
			this.getNewsList();
			this.getList();
		},
		mounted() {
			window.addEventListener('scroll', this.handleScroll)
			setTimeout(()=>{
				this.handleScroll()
			},100)

			this.swiperChanges()
		},
		beforeDestroy() {
			window.removeEventListener('scroll', this.handleScroll)
		},
		//方法集合
		methods: {
			swiperChanges() {
				if (this['newListSwiper13news']) this['newListSwiper13news'].destroy()
				setTimeout(()=>{
					this['newListSwiper13news'] = new Swiper(".new-list-13news", {"pagination":{"el":".swiper-pagination","clickable":true}})
				},750)
			},
			recommendIndexClick12(index, name) {
				this['recommendIndex12' + name] = index
				this.getList()

				document.querySelectorAll('.recommend .list12' + name + ' .list .item').forEach(el => {
					el.classList.remove("active")
				})
				setTimeout(() => {
					document.querySelectorAll('.recommend .list12' + name + ' .list .item').forEach(el => {
						el.classList.add("active")
					})
				}, 1);
			},



			handleScroll() {
				let arr = [
					{id:'about',css:'animate__fadeInLeftBig'},
					{id:'system',css:'animate__slideInUp'},
					{id:'animate_recommendchongwuxinxi',css:'animate__zoomIn'},
					{id:'animate_newsnews',css:'animate__lightSpeedInLeft'},
				]

				for (let i in arr) {
					let doc = document.getElementById(arr[i].id)
					if (doc) {
						let top = doc.offsetTop
						let win_top = window.innerHeight + window.pageYOffset
						// console.log(top,win_top)
						if (win_top > top && doc.classList.value.indexOf(arr[i].css) < 0) {
							// console.log(doc)
							doc.classList.add(arr[i].css)
						}
					}
				}
			},
			preHttp(str) {
				return str && str.substr(0,4)=='http';
			},
			preHttp2(str) {
				return str && str.split(',w').length>1;
			},
			getNewsList() {
				let data = {
					page: 1,
					limit: 10,
					sort: 'addtime',
					order: 'desc'
				}
				this.$http.get('news/list', {params: data}).then(res => {
					if (res.data.code == 0) {
						this.newsList = res.data.data.list;

					}
				});
			},
			getList() {
				let autoSortUrl = "";
				let data = {}
				autoSortUrl = "chongwuxinxi/autoSort";
				if(localStorage.getItem('frontToken')) {
					autoSortUrl = "chongwuxinxi/autoSort2";
				}
				data = {
					page: 1,
					limit: 10,
				}
				data['sfsh'] = '是'
				this.$http.get(autoSortUrl, {params: data}).then(res => {
					if (res.data.code == 0) {
						this.chongwuxinxiRecommend = res.data.data.list;
					}
				});

			},
			toDetail(path, item) {
				this.$router.push({path: '/index/' + path, query: {id: item.id}});
			},
			moreBtn(path) {
				this.$router.push({path: '/index/' + path});
			}
		}
	}
</script>

<style rel="stylesheet/scss" lang="scss" scoped>
	// 全局变量
	$primary-color: #FF8C42; // 橙色主色
	$primary-light: #FFB366; // 浅橙色
	$primary-dark: #E67E22; // 深橙色
	$white: #FFFFFF;
	$gray-light: #F5F5F5;
	$gray-bg: #FAFAFA;
	$gray-text: #666666;
	$gray-border: #E0E0E0;
	$shadow: 0 2px 12px rgba(0,0,0,0.08);
	$shadow-hover: 0 8px 24px rgba(255, 140, 66, 0.15);
	$border-radius: 12px;

	.home-preview {
		max-width: 1400px;
		margin: 0 auto;
		padding: 40px 20px;
		background: $gray-bg;

		// 通用区域样式
		.news-section, .pets-section {
			background: $white;
			border-radius: $border-radius;
			padding: 40px;
			margin-bottom: 40px;
			box-shadow: $shadow;
		}

		// 区域标题样式
		.section-header {
			display: flex;
			align-items: center;
			justify-content: space-between;
			margin-bottom: 40px;
			position: relative;

			.header-content {
				flex: 1;

				.section-title {
					display: flex;
					align-items: center;
					gap: 12px;
					font-size: 32px;
					font-weight: 700;
					color: #333;
					margin: 0 0 8px 0;

					.title-icon {
						width: 40px;
						height: 40px;
						color: $primary-color;
					}
				}

				.section-subtitle {
					font-size: 16px;
					color: $gray-text;
					margin: 0;
					font-weight: 400;
					letter-spacing: 1px;
				}
			}

			.section-decoration {
				width: 200px;
				height: 4px;
				background: linear-gradient(90deg, $primary-color, $primary-light);
				border-radius: 2px;
				align-self: flex-end;
				margin-left: 40px;
			}
		}

		// 公告区域样式
		.news-section {
			.news-container {
				display: grid;
				grid-template-columns: 1fr 1fr;
				gap: 40px;
				align-items: start;
			}

			.featured-news {
				display: flex;
				flex-direction: column;
				gap: 20px;
				height: 100%;

				.featured-card {
					cursor: pointer;
					border-radius: $border-radius;
					overflow: hidden;
					background: $white;
					border: 1px solid $gray-border;
					box-shadow: 0 1px 4px rgba(0,0,0,0.05);
					flex: 1;
					display: flex;
					flex-direction: column;

					&:hover {
						box-shadow: 0 4px 12px rgba(0,0,0,0.1);
					}

					.card-image {
						height: 180px;
						overflow: hidden;

						img {
							width: 100%;
							height: 100%;
							object-fit: cover;
						}
					}

					.card-content {
						padding: 18px;
						flex: 1;
						display: flex;
						flex-direction: column;

						.card-title {
							font-size: 18px;
							font-weight: 600;
							color: #333;
							margin: 0 0 10px 0;
							line-height: 1.4;
							overflow: hidden;
							display: -webkit-box;
							-webkit-line-clamp: 2;
							-webkit-box-orient: vertical;
						}

						.card-desc {
							font-size: 14px;
							color: $gray-text;
							line-height: 1.5;
							margin: 0 0 15px 0;
							flex: 1;
							display: -webkit-box;
							-webkit-line-clamp: 3;
							-webkit-box-orient: vertical;
							overflow: hidden;
						}

						.card-meta {
							display: flex;
							gap: 16px;
							margin-top: auto;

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
				}
			}

			.news-list {
				height: 100%;
				display: flex;
				flex-direction: column;

				.list-header {
					display: flex;
					justify-content: space-between;
					align-items: center;
					margin-bottom: 20px;

					h3 {
						font-size: 20px;
						font-weight: 600;
						color: #333;
						margin: 0;
					}

					.list-count {
						font-size: 14px;
						color: $gray-text;
						background: $gray-light;
						padding: 4px 12px;
						border-radius: 20px;
					}
				}

				.news-grid {
					display: flex;
					flex-direction: column;
					gap: 12px;
					flex: 1;

					.news-item {
						display: flex;
						gap: 16px;
						padding: 16px;
						background: $gray-light;
						border-radius: $border-radius;
						cursor: pointer;
						transition: all 0.2s ease;
						flex: 1;

						&:hover {
							background: #f0f0f0;
						}

						.news-icon {
							width: 36px;
							height: 36px;
							background: $white;
							border-radius: 8px;
							display: flex;
							align-items: center;
							justify-content: center;
							flex-shrink: 0;

							svg {
								width: 18px;
								height: 18px;
								color: $primary-color;
							}
						}

						.news-content {
							flex: 1;
							display: flex;
							flex-direction: column;
							justify-content: center;

							.news-title {
								font-size: 15px;
								font-weight: 600;
								color: #333;
								margin: 0 0 6px 0;
								line-height: 1.4;
								overflow: hidden;
								display: -webkit-box;
								-webkit-line-clamp: 1;
								-webkit-box-orient: vertical;
							}

							.news-desc {
								font-size: 13px;
								color: $gray-text;
								line-height: 1.5;
								margin: 0 0 10px 0;
								display: -webkit-box;
								-webkit-line-clamp: 2;
								-webkit-box-orient: vertical;
								overflow: hidden;
							}

							.news-footer {
								display: flex;
								justify-content: space-between;
								align-items: center;
								margin-top: auto;

								.news-date {
									font-size: 12px;
									color: $gray-text;
								}
							}
						}
					}
				}
			}
		}

		// 宠物推荐区域样式
		.pets-section {
			.pets-container {
				.pets-grid {
					display: grid;
					grid-template-columns: repeat(4, 1fr);
					gap: 24px;

					.pet-card {
						background: $white;
						border-radius: $border-radius;
						overflow: hidden;
						cursor: pointer;
						border: 1px solid $gray-border;
						box-shadow: 0 1px 4px rgba(0,0,0,0.05);

						&:hover {
							box-shadow: 0 4px 12px rgba(0,0,0,0.1);
						}

						.pet-image-container {
							position: relative;
							height: 200px;
							overflow: hidden;

							.pet-image {
								width: 100%;
								height: 100%;
								object-fit: cover;
							}

							.pet-status {
								position: absolute;
								top: 12px;
								right: 12px;

								.status-label {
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
							padding: 20px;

							.pet-name {
								font-size: 18px;
								font-weight: 600;
								color: #333;
								margin: 0 0 8px 0;
								text-align: center;
								overflow: hidden;
								display: -webkit-box;
								-webkit-line-clamp: 1;
								-webkit-box-orient: vertical;
							}

							.pet-details {
								margin-bottom: 16px;

								.pet-type {
									display: inline-block;
									background: $gray-light;
									color: $gray-text;
									padding: 4px 12px;
									border-radius: 16px;
									font-size: 13px;
									width: 100%;
									text-align: center;
								}
							}

							.pet-actions {
								.adopt-btn {
									width: 100%;
									display: flex;
									align-items: center;
									justify-content: center;
									gap: 8px;
									background: $primary-color;
									color: $white;
									border: none;
									padding: 10px 16px;
									border-radius: 8px;
									font-size: 14px;
									font-weight: 500;
									cursor: pointer;

									svg {
										width: 16px;
										height: 16px;
									}
								}
							}
						}
					}
				}
			}

			.no-pets {
				text-align: center;
				padding: 60px 20px;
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

		// 查看更多按钮
		.section-footer {
			text-align: center;
			margin-top: 40px;

			.more-button {
				display: inline-flex;
				align-items: center;
				gap: 8px;
				background: $primary-color;
				color: $white;
				border: none;
				padding: 12px 32px;
				border-radius: 25px;
				font-size: 15px;
				font-weight: 500;
				cursor: pointer;
				transition: background 0.2s ease;

				svg {
					width: 16px;
					height: 16px;
				}

				&:hover {
					background: $primary-dark;
				}
			}
		}

		// 响应式设计
		@media (max-width: 1200px) {
			.pets-section .pets-container .pets-grid {
				grid-template-columns: repeat(3, 1fr);
			}
		}

		@media (max-width: 992px) {
			.news-section .news-container {
				grid-template-columns: 1fr;
			}

			.pets-section .pets-container .pets-grid {
				grid-template-columns: repeat(2, 1fr);
			}
		}

		@media (max-width: 768px) {
			padding: 20px 10px;

			.news-section, .pets-section {
				padding: 24px;
			}

			.section-header {
				flex-direction: column;
				align-items: flex-start;
				gap: 16px;

				.section-decoration {
					display: none;
				}
			}

			.section-title {
				font-size: 24px !important;
			}

			.pets-section .pets-container .pets-grid {
				grid-template-columns: 1fr;
			}
		}
	}
</style>