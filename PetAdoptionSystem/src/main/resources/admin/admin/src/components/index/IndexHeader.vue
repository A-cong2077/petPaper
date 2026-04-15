<template>
	<div class="navbar">
		<div class="title">
			<span class="title-name">{{this.$project.projectName}}</span>
		</div>
		<el-dropdown class="dropdown-box" @command="handleCommand" trigger="click">
			<div class="el-dropdown-link">
				<el-image v-if="user" :src="avatar?this.$base.url + avatar : require('@/assets/img/avator.png')" fit="cover"></el-image>
				<span class="label">欢迎您，</span>
				<span class="nickname">{{this.$storage.get('adminName')}}</span>
				<span class="icon iconfont icon-xiala"></span>
			</div>
			<el-dropdown-menu class="top-el-dropdown-menu" slot="dropdown">
				<el-dropdown-item class="item1" :command="''">
					<span class="icon iconfont icon-home19"></span>
					首页
				</el-dropdown-item>
				<el-dropdown-item class="item2" :command="'center'">
					<span class="icon iconfont icon-touxiang03"></span>
					个人中心
				</el-dropdown-item>
				<el-dropdown-item v-if="this.$storage.get('role')!='管理员'" class="item3" :command="'front'">
					<span class="icon iconfont icon-fanhui12"></span>
					退出到前台
				</el-dropdown-item>
				<el-dropdown-item class="item4" :command="'logout'">
					<span class="icon iconfont icon-fanhui13"></span>
					退出登录
				</el-dropdown-item>
			</el-dropdown-menu>
		</el-dropdown>
	</div>
</template>

<script>
	import {
		Loading
	} from 'element-ui';
	import axios from 'axios';
	export default {
		data() {
			return {
				dialogVisible: false,
				ruleForm: {},
				user: null,
			};
		},
		created() {
		},
		computed: {
			avatar(){
				return this.$storage.get('headportrait')?this.$storage.get('headportrait'):''
			},
		},
		mounted() {
			let sessionTable = this.$storage.get("sessionTable")
			this.$http({
				url: sessionTable + '/session',
				method: "get"
			}).then(({
				data
			}) => {
				if (data && data.code === 0) {
					if(sessionTable == 'yonghu') {
						this.$storage.set('headportrait',data.data.touxiang)
					}
					if(sessionTable == 'users') {
						this.$storage.set('headportrait',data.data.image)
					}
					this.$storage.set('userForm',JSON.stringify(data.data))
					this.user = data.data;
					this.$storage.set('userid',data.data.id);
				} else {
					let message = this.$message
					message.error(data.msg);
				}
			});
		},
		methods: {
			handleCommand(name) {
				if (name == 'logout') {
					this.onLogout()
				} 
				else if (name == 'front') {
					this.onIndexTap()
				}
				else {
					let router = this.$router
					name = '/'+name
					router.push(name)
				}
			},
			onLogout() {
				let storage = this.$storage
				let router = this.$router
				storage.clear()
				this.$store.dispatch('tagsView/delAllViews')
				router.replace({
					name: "login"
				});
			},
			onIndexTap(){
				localStorage.setItem("frontToken", localStorage.getItem("Token"));
				localStorage.setItem("frontRole", localStorage.getItem("role"));
				localStorage.setItem("frontSessionTable", localStorage.getItem("sessionTable"));
				localStorage.setItem("frontHeadportrait", localStorage.getItem("headportrait"));
				localStorage.setItem("UserTableName", localStorage.getItem("sessionTable"));
				localStorage.setItem("frontUserid", localStorage.getItem("userid"));
				localStorage.setItem("username", localStorage.getItem("adminName"));
				window.location.href = `${this.$base.indexUrl}`
			},
		}
	};
</script>


<style lang="scss" scoped>
	// 全局变量
	$primary-color: #FF8C42;
	$primary-dark: #E67E22;
	$primary-light: #FFB366;
	$white: #FFFFFF;
	$gray-light: #F5F5F5;
	$gray-text: #666666;
	$gray-border: #E0E0E0;
	$shadow: 0 2px 12px rgba(0,0,0,0.08);
	$shadow-hover: 0 8px 24px rgba(255, 140, 66, 0.15);
	$border-radius: 8px;

	.navbar {
		background: linear-gradient(135deg, $primary-color 0%, $primary-dark 100%);
		box-shadow: $shadow;
		position: relative;
		overflow: hidden;

		&::before {
			content: '';
			position: absolute;
			top: 0;
			left: 0;
			right: 0;
			bottom: 0;
			background: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23ffffff' fill-opacity='0.05'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E") repeat;
			opacity: 0.1;
		}

		.title {
			flex: 1 1 auto;
			display: flex;
			justify-content: center;
			align-items: center;
			order: 1;
			padding: 0 20px;

			.title-name {
				padding: 0;
				color: $white;
				font-weight: 700;
				font-size: 28px;
				text-shadow: 0 2px 4px rgba(0,0,0,0.2);
				letter-spacing: 1px;
				position: relative;
				z-index: 1;
				animation: titleGlow 2s ease-in-out infinite alternate;
			}
		}

		.dropdown-box {
			color: $white;
			flex: 0 0 auto;
			display: flex;
			font-size: inherit;
			right: 20px;
			order: 5;
			padding: 0 20px;
			position: relative;
			z-index: 10;

			.el-dropdown-link {
				display: flex;
				align-items: center;
				padding: 8px 16px;
				border-radius: $border-radius;
				background: rgba(255, 255, 255, 0.1);
				backdrop-filter: blur(10px);
				transition: all 0.3s;
				cursor: pointer;

				&:hover {
					background: rgba(255, 255, 255, 0.2);
					transform: translateY(-2px);
					box-shadow: 0 4px 12px rgba(0,0,0,0.15);
				}

				.el-image {
					border-radius: 50%;
					margin: 0 10px 0 0;
					object-fit: cover;
					display: inline-block;
					width: 42px;
					height: 42px;
					border: 2px solid rgba(255, 255, 255, 0.3);
					box-shadow: 0 2px 8px rgba(0,0,0,0.2);
					transition: all 0.3s;

					&:hover {
						transform: scale(1.05);
						border-color: rgba(255, 255, 255, 0.5);
					}
				}

				.label {
					color: inherit;
					display: none;
					font-size: inherit;
					line-height: 32px;
				}

				.nickname {
					color: $white;
					display: block;
					font-size: 16px;
					line-height: 32px;
					font-weight: 500;
					text-shadow: 0 1px 2px rgba(0,0,0,0.2);
					margin-right: 8px;
				}

				.iconfont {
					margin: 0 0 0 5px;
					color: $white;
					font-size: 14px;
					transition: transform 0.3s;
				}

				&:hover .iconfont {
					transform: translateY(2px);
				}
			}

			/deep/ .top-el-dropdown-menu {
				border: none;
				border-radius: $border-radius;
				padding: 12px 0;
				box-shadow: $shadow-hover;
				margin: 18px 0 0 0;
				background: $white;
				min-width: 200px;
				overflow: hidden;

				.el-dropdown-menu__item {
					cursor: pointer;
					padding: 12px 24px;
					margin: 0;
					outline: 0;
					color: $gray-text;
					background: $white;
					font-size: 14px;
					line-height: 20px;
					list-style: none;
					transition: all 0.3s;
					position: relative;
					display: flex;
					align-items: center;
					gap: 12px;

					&::before {
						content: '';
						position: absolute;
						left: 0;
						top: 0;
						bottom: 0;
						width: 3px;
						background: $primary-color;
						transform: translateX(-100%);
						transition: transform 0.3s;
					}

					&:hover {
						background: rgba(255, 140, 66, 0.1);
						color: $primary-color;
						padding-left: 30px;

						&::before {
							transform: translateX(0);
						}

						.iconfont {
							color: $primary-color;
							transform: scale(1.1);
						}
					}

					&.item1,
					&.item2,
					&.item3,
					&.item4 {
						border-bottom: 1px solid $gray-light;

						&:last-child {
							border-bottom: none;
						}
					}

					.iconfont {
						margin: 0;
						color: $gray-text;
						font-size: 16px;
						transition: all 0.3s;
					}

					// 特定图标样式
					&.item1 .iconfont { // 首页
						&:hover {
							animation: bounce 0.6s ease-in-out;
						}
					}

					&.item2 .iconfont { // 个人中心
						&:hover {
							animation: rotate 0.6s ease-in-out;
						}
					}

					&.item3 .iconfont { // 退出到前台
						&:hover {
							animation: slideLeft 0.6s ease-in-out;
						}
					}

					&.item4 .iconfont { // 退出登录
						&:hover {
							animation: fadeOut 0.6s ease-in-out;
						}
					}
				}
			}
		}
	}

	// 动画定义
	@keyframes titleGlow {
		0% {
			text-shadow: 0 2px 4px rgba(0,0,0,0.2);
		}
		100% {
			text-shadow: 0 2px 8px rgba(255,255,255,0.3);
		}
	}

	@keyframes bounce {
		0%, 20%, 50%, 80%, 100% {
			transform: translateY(0);
		}
		40% {
			transform: translateY(-4px);
		}
		60% {
			transform: translateY(-2px);
		}
	}

	@keyframes rotate {
		0% {
			transform: rotate(0deg);
		}
		100% {
			transform: rotate(360deg);
		}
	}

	@keyframes slideLeft {
		0% {
			transform: translateX(0);
		}
		50% {
			transform: translateX(-3px);
		}
		100% {
			transform: translateX(0);
		}
	}

	@keyframes fadeOut {
		0% {
			opacity: 1;
		}
		50% {
			opacity: 0.5;
		}
		100% {
			opacity: 1;
		}
	}
</style>
