<template>
	<div class="main-containers">
		<div class="body-containers">
			<div class="top-container">
				<!-- Logo和标题 -->
				<div class="logo-section">
					<div class="logo-icon">
						<svg class="home-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
							<polyline points="9 22 9 12 15 12 15 22"></polyline>
						</svg>
					</div>
					<div class="top_title" @click="goMenu('/index/home')">
						<h1>宠物领养平台</h1>
						<p>给每个小生命一个温暖的家</p>
					</div>
				</div>

				<!-- 用户区域 -->
				<div class="user-section">
					<div class="contact-info">
						<svg class="phone-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
							<path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"></path>
						</svg>
						<span class="contact-text">领养咨询：400-123-4567</span>
					</div>

					<el-dropdown class="dropdown-box" @command="handleCommand" trigger="click">
						<div class="el-dropdown-link user-profile" v-show="Token">
							<div class="avatar-wrapper">
								<img class="top_avatar2" v-show="headportrait&&Token" :src="headportrait?baseUrl + headportrait:require('@/assets/avator.png')">
								<span class="online-status"></span>
							</div>
							<div class="user-info">
								<span class="username">{{username}}</span>
								<span class="user-role">领养人</span>
							</div>
							<svg class="dropdown-arrow" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<polyline points="6 9 12 15 18 9"></polyline>
							</svg>
						</div>
						<div class="el-dropdown-link login-btn" v-show="!Token" @click="toLogin">
							<svg class="login-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
								<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
								<circle cx="12" cy="7" r="4"></circle>
							</svg>
							<span>登录 / 注册</span>
						</div>
						<el-dropdown-menu class="top-el-dropdown-menu" slot="dropdown" v-show="Token">
							<el-dropdown-item v-show="notAdmin" class="user-item" :command="'user'">
								<svg class="menu-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
									<circle cx="12" cy="7" r="4"></circle>
								</svg>
								个人中心
							</el-dropdown-item>
							<el-dropdown-item class="register-item" :command="'register'">
								<svg class="menu-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path>
									<polyline points="16 17 21 12 16 7"></polyline>
									<line x1="21" y1="12" x2="9" y2="12"></line>
								</svg>
								退出登录
							</el-dropdown-item>
						</el-dropdown-menu>
					</el-dropdown>
				</div>
			</div>


			<div class="menu-preview">
				<div class="menu-wrapper">
					<div class="menu-list">
						<div class="menu-item menu-home" :class="activeMenu=='/index/home'?'menu-active':''" @click="goMenu('/index/home')">
							<div class="menu-content">
								<svg class="menu-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"></path>
									<polyline points="9 22 9 12 15 12 15 22"></polyline>
								</svg>
								<span class="menu-text">首页</span>
							</div>
							<div class="menu-indicator"></div>
						</div>
						<div class="menu-item" v-for="(item,index) in menuList" :key="index"
							@mouseenter="menuShowClick4(index)"
							@mouseleave="menuShowClick4(-1)"
							:class="activeMenu==item.url?'menu-active':''"
							@click.stop="goMenu(item.url)">
							<div class="menu-content">
								<div class="menu-icon" v-html="getMenuIconSvg(index)"></div>
								<span class="menu-text">{{item.name}}</span>
							</div>
							<div class="menu-indicator"></div>
							<transition name="menu-dropdown">
								<div v-if="showType4==index&&item.hasCate" class="menu-child-list">
									<div class="child-item" v-for="(items,indexs) in item.cateList" :key="indexs" @click.stop="cateClick(item.url,items)">
										<span class="child-dots">•</span>
										{{items}}
									</div>
								</div>
							</transition>
						</div>
						<div class="menu-item menu-user" :class="activeMenu=='/index/center'?'menu-active':''" @click="goMenu('/index/center')" v-if="Token && notAdmin">
							<div class="menu-content">
								<svg class="menu-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
									<path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
									<circle cx="12" cy="7" r="4"></circle>
								</svg>
								<span class="menu-text">个人中心</span>
							</div>
							<div class="menu-indicator"></div>
						</div>
					</div>
				</div>
			</div>

			<div class="banner-preview" v-if="carouselChange()">
				<div class="swiper-container mySwiper3">
					<div class="swiper-wrapper">
						<div class="swiper-slide" v-for="item in carouselList" :key="item.id">
							<div class="swiper-item">
								<el-image v-if="preHttp(item.value)" @click="carouselClick(item.url)" :src="item.value" fit="cover"></el-image>
								<el-image v-else @click="carouselClick(item.url)" :src="baseUrl + item.value" fit="cover"></el-image>
							</div>
						</div>
					</div>
					<div class="banner-hidden">
					</div>
					<!-- Add Pagination -->
					<div class="swiper-pagination"></div>
					<!-- Add Arrows -->
					<div class="swiper-button-next">
						<span class="icon iconfont icon-jiantou18"></span>
					</div>
					<div class="swiper-button-prev">
						<span class="icon iconfont icon-jiantou39"></span>
					</div>
				</div>
			</div>
			<router-view id="scrollView"></router-view>
			
			<div class="bottom-preview">
				<div class="footer"><div v-html="bottomContent"></div></div>
			</div>
		</div>
		
	</div>
</template>

<script>
	import Vue from 'vue'
	import Swiper from "swiper";
	import axios from 'axios'
export default {
	data() {
		return {
			activeIndex: '0',
			baseUrl: '',
			carouselList: [],
			carouselForm: {
				inHome: true,
				inOther: true,
			},
			menuList: [],
			headportrait: localStorage.getItem('frontHeadportrait')?localStorage.getItem('frontHeadportrait'):'',
			Token: localStorage.getItem('frontToken'),
			username: localStorage.getItem('username'),
			notAdmin: localStorage.getItem('frontSessionTable')!='"users"',
			iconArr: [
				'el-icon-star-off',
				'el-icon-goods',
				'el-icon-warning',
				'el-icon-question',
				'el-icon-info',
				'el-icon-help',
				'el-icon-picture-outline-round',
				'el-icon-camera-solid',
				'el-icon-video-camera-solid',
				'el-icon-video-camera',
				'el-icon-bell',
				'el-icon-s-cooperation',
				'el-icon-s-order',
				'el-icon-s-platform',
				'el-icon-s-operation',
				'el-icon-s-promotion',
				'el-icon-s-release',
				'el-icon-s-ticket',
				'el-icon-s-management',
				'el-icon-s-open',
				'el-icon-s-shop',
				'el-icon-s-marketing',
				'el-icon-s-flag',
				'el-icon-s-comment',
				'el-icon-s-finance',
				'el-icon-s-claim',
				'el-icon-s-opportunity',
				'el-icon-s-data',
				'el-icon-s-check'
			],
			bottomContent: '',
			showType4: -1,
		}
	},
	async created() {
		this.baseUrl = this.$config.baseUrl;
		this.menuList = this.$config.indexNav;
		this.getCarousel();
		if(localStorage.getItem('frontToken') && localStorage.getItem('frontToken')!=null) {
			this.getSession()
		}
		this.cateList = this.$config.cateList
		if(this.cateList.length){
			for(let x in this.menuList){
				for(let i in this.cateList){
					if(this.menuList[x].name==this.cateList[i].name){
						await this.$http.get(`option/${this.cateList[i].refTable}/${this.cateList[i].refColumn}`).then(rs=>{
							this.menuList[x].cateList = rs.data.data
							this.menuList[x].hasCate = true
						})
					}
				}
			}
		}
	},
	mounted() {
		this.activeIndex = localStorage.getItem('keyPath') || '0';


		// banner
		setTimeout(()=>{
			new Swiper(".mySwiper3", {"navigation":{"nextEl":".swiper-button-next","prevEl":".swiper-button-prev"},"pagination":{"el":".swiper-pagination","clickable":true},"autoplay":{"delay":2500,"disableOnInteraction":false},"effect":"fade"})
		}, 500)

	},
	computed: {
		activeMenu() {
			const route = this.$route
			const {
				meta,
				path
			} = route
			// if st path, the sidebar will highlight the path you sete
			if (meta.activeMenu) {
				return meta.activeMenu
			}
			return path
		},
	},
	watch: {
		$route(newValue) {
			let that = this
			let url = window.location.href
			let arr = url.split('#')
			for (let x in this.menuList) {
				if (newValue.path == this.menuList[x].url) {
					this.activeIndex = x
				}
			}
			this.Token = localStorage.getItem('frontToken')
			if(arr[1]!='/index/home'){
				var element = document.getElementById('scrollView');
				var distance = element.offsetTop;
				window.scrollTo( 0, distance )
			}else{
				window.scrollTo( 0, 0 )
			}
		},
		headportrait(){
			this.$forceUpdate()
		},
	},
	methods: {
		getMenuIconSvg(index) {
			const icons = [
				// 宠物信息 - 爪印
				'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path><polyline points="22 4 12 14.01 9 11.01"></polyline></svg>',
				// 领养申请 - 文档
				'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line></svg>',
				// 志愿者 - 心形
				'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path></svg>',
				// 救助中心 - 定位
				'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>',
				// 宠物知识 - 书本
				'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path></svg>',
				// 关于我们 - 团队
				'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg>',
				// 联系我们 - 邮件
				'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path><polyline points="22,6 12,13 2,6"></polyline></svg>',
				// 公告 - 喇叭
				'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"></path><path d="M13.73 21a2 2 0 0 1-3.46 0"></path></svg>',
				// 活动中心 - 日历
				'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg>',
				// 捐助 - 礼物
				'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="20 12 20 22 4 22 4 12"></polyline><rect x="2" y="7" width="20" height="5"></rect><line x1="12" y1="22" x2="12" y2="7"></line><path d="M12 7H7.5a2.5 2.5 0 0 1 0-5c1 0 2.5 1 2.5 1s1.5-1 2.5-1a2.5 2.5 0 0 1 0 5H12"></path></svg>'
			];
			return icons[index] || '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"></circle></svg>';
		},
		cateClick(url,fenlei){
			this.$router.push(url + '?homeFenlei=' + fenlei);
		},
		preHttp(str) {
			return str && str.substr(0,4)=='http';
		},

		async getSession() {
			await this.$http.get(`${localStorage.getItem('UserTableName')}/session`, {emulateJSON: true}).then(async res => {
				if (res.data.code == 0) {
					if(localStorage.getItem('UserTableName')== 'yonghu') {
						localStorage.setItem('username', res.data.data.zhanghao);
					}
					localStorage.setItem('sessionForm',JSON.stringify(res.data.data))
					localStorage.setItem('frontUserid', res.data.data.id);
					if(res.data.data.vip) {
						localStorage.setItem('vip', res.data.data.vip);
					}
					if(res.data.data.touxiang) {
						this.headportrait = res.data.data.touxiang
						localStorage.setItem('frontHeadportrait', res.data.data.touxiang);
					} else if(res.data.data.headportrait) {
						this.headportrait = res.data.data.headportrait
						localStorage.setItem('frontHeadportrait', res.data.data.headportrait);
					}
				}
			});
		},
		handleSelect(keyPath) {
			if (keyPath) {
				localStorage.setItem('keyPath', keyPath)
			}
		},
		toLogin() {
		  this.$router.push('/login');
		},
		logout() {
			localStorage.clear();
			Vue.http.headers.common['Token'] = "";
			this.$router.push('/index/home');
			this.activeIndex = '0'
			localStorage.setItem('keyPath', this.activeIndex)
			this.Token = ''
			this.$forceUpdate()
			this.$message({
				message: '登出成功',
				type: 'success',
				duration: 1000,
			});
		},
		getCarousel() {
			this.$http.get('config/list', {params: { page: 1, limit: 3 }}).then(res => {
				if (res.data.code == 0) {
					this.carouselList = res.data.data.list;
				}
			});
		},
		// 轮播图跳转
		carouselClick(url) {
			if (url) {
				if (url.indexOf('https') != -1) {
					window.open(url)
				} else {
					this.$router.push(url)
				}
			}
		},
		carouselChange(){
			let url = window.location.href
			let arr = url.split('#')
			return (this.carouselForm.inHome&&arr[1]=='/index/home')||(this.carouselForm.inOther&&arr[1]!='/index/home')
		},
		goBackend() {
			localStorage.setItem('Token', localStorage.getItem('frontToken'));
			localStorage.setItem('role', localStorage.getItem('frontRole'));
			localStorage.setItem('sessionTable', localStorage.getItem('frontSessionTable'));
			localStorage.setItem('headportrait', localStorage.getItem('frontHeadportrait'));
			localStorage.setItem('userid', Number(localStorage.getItem('frontUserid')));
			localStorage.setItem('adminName', localStorage.getItem('username'));
			window.location.href = `${this.$config.baseUrl}admin/dist/index.html`
			
		},
		menuShowClick4(index){
			this.showType4 = index
		},
		goMenu(path) {
			this.$router.push(path);
		},
		handleCommand(name){
			if(name == 'register') {
				this.logout()
			}
			else if (name == 'user'){
				this.goMenu('/index/center')
			}
			else if (name == 'login'){
				this.toLogin()
			}
		},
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
	$gray-text: #666666;
	$shadow: 0 2px 12px rgba(0,0,0,0.08);

	// 下拉菜单样式
	.top-el-dropdown-menu {
		border: 1px solid #EBEEF5;
		border-radius: 8px;
		padding: 8px 0;
		box-shadow: 0 4px 20px rgba(0,0,0,0.1);
		margin-top: 10px;
		background: $white;
		min-width: 160px;

		.el-dropdown-menu__item {
			padding: 10px 20px;
			color: #333;
			font-size: 14px;
			transition: all 0.3s ease;

			.menu-icon {
				margin-right: 10px;
				width: 16px;
				height: 16px;
				display: inline-block;
				vertical-align: middle;

				svg {
					width: 100%;
					height: 100%;
				}
			}

			&:hover {
				background: $gray-light;
				color: $primary-color;
			}
		}

		.user-item, .register-item {
			border: none;
			padding: 10px 20px;
			margin: 0;
			color: #333;
			background: transparent;
			width: 100%;
			font-size: 14px;
			line-height: 1.5;
			height: auto;
			display: flex;
			align-items: center;
			transition: all 0.3s ease;

			.menu-icon {
				margin-right: 10px;
				width: 16px;
				height: 16px;
				display: inline-block;
				vertical-align: middle;

				svg {
					width: 100%;
					height: 100%;
				}
			}

			&:hover {
				background: $gray-light;
				color: $primary-color;
			}
		}
	}

	// 主容器
	.main-containers {
		.body-containers {
			padding: 0;
			margin: 0;
			background: $gray-light;
			min-height: 100vh;
			position: relative;

			// 顶部容器
			.top-container {
				padding: 20px 140px;
				z-index: 1002;
				display: flex;
				justify-content: space-between;
				align-items: center;
				background: $white;
				width: 100%;
				position: relative;
				height: 100px;
				box-shadow: $shadow;

				// Logo区域
				.logo-section {
					display: flex;
					align-items: center;
					gap: 20px;
					cursor: pointer;

					.logo-icon {
						width: 60px;
						height: 60px;
						background: linear-gradient(135deg, $primary-color, $primary-light);
						border-radius: 15px;
						display: flex;
						align-items: center;
						justify-content: center;
						box-shadow: 0 4px 15px rgba(255, 140, 66, 0.3);

						.home-icon {
							width: 30px;
							height: 30px;
							color: $white;
						}
					}

					.top_title {
						h1 {
							margin: 0;
							padding: 0;
							color: #333;
							font-weight: 600;
							font-size: 28px;
							line-height: 1.2;
						}

						p {
							margin: 5px 0 0 0;
							padding: 0;
							color: $gray-text;
							font-size: 14px;
							font-weight: normal;
						}
					}

					&:hover .logo-icon {
						transform: scale(1.05);
						transition: transform 0.3s ease;
					}
				}

				// 用户区域
				.user-section {
					display: flex;
					align-items: center;
					gap: 40px;

					.contact-info {
						display: flex;
						align-items: center;
						gap: 10px;
						color: $gray-text;
						font-size: 14px;

						.phone-icon {
							width: 18px;
							height: 18px;
							color: $primary-color;
						}
					}

					.dropdown-box {
						.el-dropdown-link {
							display: flex;
							align-items: center;
							gap: 12px;
							padding: 10px 20px;
							background: $white;
							border: 2px solid $primary-color;
							border-radius: 25px;
							cursor: pointer;
							transition: all 0.3s ease;

							&.user-profile {
								.avatar-wrapper {
									position: relative;

									.top_avatar2 {
										width: 36px;
										height: 36px;
										border-radius: 50%;
										object-fit: cover;
										border: 2px solid $primary-color;
									}

									.online-status {
										position: absolute;
										bottom: 0;
										right: 0;
										width: 10px;
										height: 10px;
										background: #4CAF50;
										border: 2px solid $white;
										border-radius: 50%;
									}
								}

								.user-info {
									display: flex;
									flex-direction: column;
									align-items: flex-start;

									.username {
										font-size: 14px;
										font-weight: 600;
										color: #333;
										line-height: 1.2;
									}

									.user-role {
										font-size: 12px;
										color: $gray-text;
										line-height: 1.2;
									}
								}

								.dropdown-arrow {
									width: 12px;
									height: 12px;
									color: $primary-color;
								}
							}

							&.login-btn {
								background: $primary-color;
								color: $white;
								border: none;

								.login-icon {
									width: 18px;
									height: 18px;
								}

								span {
									font-size: 14px;
									font-weight: 500;
								}
							}

							&:hover {
								transform: translateY(-2px);
								box-shadow: 0 4px 12px rgba(255, 140, 66, 0.3);

								&.login-btn {
									background: $primary-dark;
								}
							}
						}
					}
				}
			}

			// 导航栏
			.menu-preview {
				background: $white;
				box-shadow: $shadow;
				position: sticky;
				top: 0;
				z-index: 1001;

				.menu-wrapper {
					max-width: 1200px;
					margin: 0 auto;

					.menu-list {
						display: flex;
						justify-content: center;
						align-items: center;
						height: 60px;
						gap: 10px;

						.menu-item {
							position: relative;
							cursor: pointer;

							.menu-content {
								display: flex;
								flex-direction: column;
								align-items: center;
								justify-content: center;
								padding: 8px 20px;
								border-radius: 10px;
								transition: all 0.3s ease;

								.menu-icon {
									width: 24px;
									height: 24px;
									margin-bottom: 4px;
									color: #666;

									svg {
										width: 100%;
										height: 100%;
									}
								}

								.menu-text {
									font-size: 14px;
									color: #333;
									font-weight: 500;
								}
							}

							.menu-indicator {
								position: absolute;
								bottom: 0;
								left: 50%;
								transform: translateX(-50%) scaleX(0);
								width: 60%;
								height: 3px;
								background: $primary-color;
								border-radius: 3px;
								transition: transform 0.3s ease;
							}

							&:hover .menu-content {
								background: rgba(255, 140, 66, 0.1);
								border-radius: 10px;

								.menu-icon {
									color: $primary-color;
								}

								.menu-text {
									color: $primary-color;
								}
							}

							&:hover .menu-indicator {
								transform: translateX(-50%) scaleX(1);
							}

							&.menu-active .menu-content {
								background: rgba(255, 140, 66, 0.15);

								.menu-icon {
									color: $primary-color;
								}

								.menu-text {
									color: $primary-color;
									font-weight: 600;
								}
							}

							&.menu-active .menu-indicator {
								transform: translateX(-50%) scaleX(1);
							}

							// 子菜单
							.menu-child-list {
								position: absolute;
								top: 100%;
								left: 50%;
								transform: translateX(-50%);
								background: $white;
								border-radius: 10px;
								box-shadow: 0 4px 20px rgba(0,0,0,0.1);
								padding: 10px 0;
								min-width: 180px;
								margin-top: 10px;

								.child-item {
									padding: 10px 20px;
									color: #333;
									font-size: 14px;
									display: flex;
									align-items: center;
									gap: 10px;
									transition: all 0.3s ease;

									.child-dots {
										color: $primary-color;
										font-size: 16px;
										font-weight: bold;
									}

									&:hover {
										background: $gray-light;
										color: $primary-color;
									}
								}
							}
						}
					}
				}
			}

			// 轮播图区域
			.banner-preview {
				padding: 40px 0;
				background: $white;
				position: relative;
				height: auto;

				.swiper-container {
					max-width: 1200px;
					margin: 0 auto;
					padding: 0 20px;
					border-radius: 20px;
					overflow: hidden;
					box-shadow: 0 8px 32px rgba(0,0,0,0.1);
				}

				.swiper-button-prev:after,
				.swiper-button-next:after {
					display: none;
				}

				.swiper-slide {
					.swiper-item {
						width: 100%;
						height: auto;

						.el-image {
							object-fit: cover;
							width: 100%;
							height: 480px;
							border-radius: 20px;
						}
					}
				}

				.swiper-pagination {
					left: 0;
					bottom: 30px;
					width: 100%;
					z-index: 10;

					:deep(.swiper-pagination-bullet) {
						border-radius: 50%;
						margin: 0 6px;
						background: $white;
						opacity: 0.5;
						width: 10px;
						height: 10px;
						transition: all 0.3s ease;
					}

					:deep(.swiper-pagination-bullet:hover) {
						opacity: 0.8;
						transform: scale(1.2);
					}

					:deep(.swiper-pagination-bullet.swiper-pagination-bullet-active) {
						background: $primary-color;
						opacity: 1;
						transform: scale(1.2);
					}
				}

				.swiper-button-next,
				.swiper-button-prev {
					margin-top: -20px;
					top: 50%;
					width: 48px;
					height: 48px;
					background: rgba(255, 255, 255, 0.9);
					border-radius: 50%;
					display: flex;
					align-items: center;
					justify-content: center;
					cursor: pointer;
					transition: all 0.3s ease;
					box-shadow: 0 4px 16px rgba(0,0,0,0.15);
					z-index: 10;

					.icon {
						color: $primary-color;
						font-size: 20px;
					}

					&:hover {
						background: $white;
						transform: scale(1.1);
						box-shadow: 0 6px 20px rgba(0,0,0,0.2);
					}
				}

				.swiper-button-next {
					right: 40px;
				}

				.swiper-button-prev {
					left: 40px;
				}
			}

			// 底部区域
			.bottom-preview {
				width: 100%;
				height: auto;
				background: #333;

				.footer {
					padding: 40px calc((100% - 1200px)/2);
					margin: 0 auto;
					overflow: hidden;
					color: #ccc;
					width: 100%;
					min-height: 120px;
					text-align: center;
					height: auto;

					:deep(div) {
						a {
							color: $primary-color;
							text-decoration: none;

							&:hover {
								color: $primary-light;
							}
						}
					}
				}
			}
		}
	}

	// 过渡动画
	.menu-dropdown-enter-active,
	.menu-dropdown-leave-active {
		transition: all 0.3s ease;
		transform-origin: top center;
	}

	.menu-dropdown-enter,
	.menu-dropdown-leave-to {
		opacity: 0;
		transform: translateX(-50%) scaleY(0);
	}
</style>
