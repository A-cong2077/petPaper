<template>
	<div>
		<div class="login-container">
			<el-form class="login_form animate__animated animate__backInDown">
				<div class="login_form2">
					<div class="title-container">
						<h1>宠物领养管理系统</h1>
						<p>欢迎回来，请登录您的账户</p>
					</div>
					<div v-if="loginType==1" class="list-item">
						<div class="lable">
							<i class="el-icon-user"></i>
							账号
						</div>
						<input placeholder="请输入账号" name="username" type="text" v-model="rulesForm.username">
					</div>
					<div v-if="loginType==1" class="list-item">
						<div class="lable">
							<i class="el-icon-lock"></i>
							密码
						</div>
						<div class="password-box">
							<input placeholder="请输入密码" name="password" :type="showPassword?'text':'password'" v-model="rulesForm.password">
							<span class="icon iconfont" :class="showPassword?'el-icon-view':'el-icon-hide'" @click="showPassword=!showPassword"></span>
						</div>
					</div>

					<div class="list-item select" v-if="roles.length>1">
						<div class="lable">
							<i class="el-icon-user-solid"></i>
							角色
						</div>
						<el-select v-model="rulesForm.role" placeholder="请选择角色">
							<el-option v-if="loginType==1||(loginType==2&&item.roleName!='管理员')" v-for="item in roles" :key="item.roleName" :label="item.roleName" :value="item.roleName" />
						</el-select>
					</div>

		
					<div class="login-btn">
						<div class="login-btn1">
							<el-button v-if="loginType==1" type="primary" @click="login()" class="loginInBt">登录</el-button>
						</div>
						<div class="login-btn2">
						</div>
						<div class="login-btn3">
						</div>
					</div>
				</div>
			</el-form>
		</div>
	</div>
</template>
<script>
	import 'animate.css'
	import menu from "@/utils/menu";
	export default {
		data() {
			return {
				verifyCheck2: false,
				flag: false,
				baseUrl:this.$base.url,
				loginType: 1,
				rulesForm: {
					username: "",
					password: "",
					role: "",
				},
				menus: [],
				roles: [],
				tableName: "",
				showPassword: false,
			};
		},
		mounted() {
			let menus = menu.list();
			this.menus = menus;

			for (let i = 0; i < this.menus.length; i++) {
				if (this.menus[i].hasBackLogin=='是') {
					this.roles.push(this.menus[i])
				}
			}

		},
		created() {

		},
		destroyed() {
		},
		components: {
		},
		methods: {

			//注册
			register(tableName){
				this.$storage.set("loginTable", tableName);
				this.$router.push({path:'/register',query:{pageFlag:'register'}})
			},
			// 登陆
			login() {

				if (!this.rulesForm.username) {
					this.$message.error("请输入用户名");
					return;
				}
				if (!this.rulesForm.password) {
					this.$message.error("请输入密码");
					return;
				}
				if(this.roles.length>1) {
					if (!this.rulesForm.role) {
						this.$message.error("请选择角色");
						return;
					}

					let menus = this.menus;
					for (let i = 0; i < menus.length; i++) {
						if (menus[i].roleName == this.rulesForm.role) {
							this.tableName = menus[i].tableName;
						}
					}
				} else {
					this.tableName = this.roles[0].tableName;
					this.rulesForm.role = this.roles[0].roleName;
				}
		
				this.loginPost()
			},
			loginPost() {
				this.$http({
					url: `${this.tableName}/login?username=${this.rulesForm.username}&password=${this.rulesForm.password}`,
					method: "post"
				}).then(({ data }) => {
					if (data && data.code === 0) {
						this.$storage.set("Token", data.token);
						this.$storage.set("role", this.rulesForm.role);
						this.$storage.set("sessionTable", this.tableName);
						this.$storage.set("adminName", this.rulesForm.username);
						this.$router.replace({ path: "/" });
					} else {
						this.$message.error(data.msg);
					}
				});
			},
		}
	}
</script>

<style lang="scss" scoped>
	// 全局变量
	$primary-color: #FF8C42;
	$primary-dark: #E67E22;
	$primary-light: #FFB366;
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
		font-size: 16px !important;
		font-weight: 500 !important;
		padding: 12px 30px !important;
		border-radius: $border-radius !important;
		transition: all 0.3s !important;

		&:hover,
		&:focus,
		&:active {
			background-color: $primary-dark !important;
			border-color: $primary-dark !important;
			transform: translateY(-2px);
			box-shadow: $shadow-hover !important;
		}

		&.is-active,
		&:active:focus {
			background-color: $primary-dark !important;
			border-color: $primary-dark !important;
		}
	}

	// Element UI 输入框样式覆盖
	:deep(.el-input__inner) {
		border: 1px solid $gray-border !important;
		border-radius: $border-radius !important;
		padding: 0 16px !important;
		height: 48px !important;
		line-height: 48px !important;
		font-size: 14px !important;
		transition: all 0.3s !important;

		&:focus {
			border-color: $primary-color !important;
			box-shadow: 0 0 0 2px rgba(255, 140, 66, 0.2) !important;
		}
	}

	:deep(.el-select) {
		.el-input__inner {
			border: 1px solid $gray-border !important;
			border-radius: $border-radius !important;
			padding: 0 16px !important;
			height: 48px !important;
			line-height: 48px !important;
			font-size: 14px !important;

			&:focus {
				border-color: $primary-color !important;
				box-shadow: 0 0 0 2px rgba(255, 140, 66, 0.2) !important;
			}
		}
	}

	.login-container {
		min-height: 100vh;
		display: flex;
		align-items: center;
		justify-content: center;
		background: linear-gradient(135deg, $primary-light 0%, $primary-color 50%, $primary-dark 100%);
		position: relative;
		overflow: hidden;

		// 背景装饰图案
		&::before {
			content: '';
			position: absolute;
			top: 0;
			left: 0;
			right: 0;
			bottom: 0;
			background-image:
				radial-gradient(circle at 20% 80%, rgba(255, 255, 255, 0.1) 0%, transparent 50%),
				radial-gradient(circle at 80% 20%, rgba(255, 255, 255, 0.1) 0%, transparent 50%),
				radial-gradient(circle at 40% 40%, rgba(255, 255, 255, 0.05) 0%, transparent 50%);
			}

		// 宠物爪印装饰
		&::after {
			content: '';
			position: absolute;
			top: 50%;
			left: 50%;
			transform: translate(-50%, -50%);
			width: 600px;
			height: 600px;
			background: url("data:image/svg+xml,%3Csvg width='100' height='100' viewBox='0 0 100 100' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M40 20C40 20 45 10 50 10C55 10 60 20 60 20C60 20 65 15 70 20C70 20 75 25 80 30C80 30 85 35 90 40C90 40 85 45 80 50C80 50 75 55 70 60C70 60 65 65 60 70C60 70 55 75 50 80C50 80 45 75 40 70C40 70 35 65 30 60C30 60 25 55 20 50C20 50 15 45 10 40C10 40 15 35 20 30C20 30 25 25 30 20C30 20 35 15 40 20Z' fill='rgba(255,255,255,0.1)'/%3E%3C/svg%3E") no-repeat center center;
			background-size: contain;
			opacity: 0.3;
		}

		.login_form {
			background: $white;
			border-radius: 20px;
			box-shadow: $shadow-hover;
			width: 480px;
			padding: 50px 60px;
			position: relative;
			z-index: 10;
			animation: slideInUp 0.6s ease-out;

			// 顶部装饰线
			&::before {
				content: '';
				position: absolute;
				top: 0;
				left: 0;
				right: 0;
				height: 4px;
				background: linear-gradient(90deg, $primary-color 0%, $primary-light 50%, $primary-color 100%);
				border-radius: 20px 20px 0 0;
			}

			.login_form2 {
				width: 100%;
			}

			// 标题区域
			.title-container {
				text-align: center;
				margin-bottom: 40px;
				position: relative;

				// 宠物图标
				&::before {
					content: '🐾';
					font-size: 48px;
					display: block;
					margin-bottom: 16px;
					animation: bounce 2s infinite;
				}

				h1 {
					color: #333;
					font-size: 28px;
					font-weight: 700;
					margin: 0;
					line-height: 1.2;
				}

				p {
					color: $gray-text;
					font-size: 14px;
					margin: 8px 0 0 0;
					opacity: 0.8;
				}
			}

			// 表单项
			.list-item {
				margin-bottom: 24px;

				.lable {
					color: #333;
					font-size: 14px;
					font-weight: 500;
					margin-bottom: 8px;
					display: block;
				}

				input {
					width: 100%;
					height: 48px;
					border: 1px solid $gray-border;
					border-radius: $border-radius;
					padding: 0 16px;
					font-size: 14px;
					transition: all 0.3s;
					background: $white;

					&:focus {
						border-color: $primary-color;
						box-shadow: 0 0 0 3px rgba(255, 140, 66, 0.1);
					}

					&::placeholder {
						color: #999;
					}
				}

				.password-box {
					position: relative;

					input {
						padding-right: 48px;
					}

					.iconfont {
						position: absolute;
						right: 16px;
						top: 50%;
						transform: translateY(-50%);
						color: $gray-text;
						font-size: 20px;
						cursor: pointer;
						transition: all 0.3s;

						&:hover {
							color: $primary-color;
						}
					}
				}

				// 角色选择器
				&.select {
					.lable {
						margin-bottom: 8px;
					}
				}
			}

			// 登录按钮区域
			.login-btn {
				margin-top: 32px;

				.login-btn1 {
					width: 100%;

					.loginInBt {
						width: 100%;
						height: 48px;
						font-size: 16px;
						font-weight: 500;
						border: none;
						border-radius: $border-radius;
						background: linear-gradient(135deg, $primary-color 0%, $primary-dark 100%);
						color: $white;
						cursor: pointer;
						transition: all 0.3s;
						box-shadow: 0 4px 12px rgba(255, 140, 66, 0.3);
						position: relative;
						overflow: hidden;

						&::before {
							content: '';
							position: absolute;
							top: 0;
							left: -100%;
							width: 100%;
							height: 100%;
							background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
							transition: left 0.5s;
						}

						&:hover {
							transform: translateY(-2px);
							box-shadow: 0 8px 20px rgba(255, 140, 66, 0.4);

							&::before {
								left: 100%;
							}
						}

						&:active {
							transform: translateY(0);
						}
					}
				}

				.login-btn2,
				.login-btn3 {
					display: none;
				}

				// 底部链接
				.register,
				.forget {
					display: inline-block;
					color: $gray-text;
					text-decoration: none;
					font-size: 14px;
					margin-top: 16px;
					transition: color 0.3s;
					cursor: pointer;

					&:hover {
						color: $primary-color;
					}
				}

				.forget {
					margin-left: 24px;
				}
			}
		}
	}

	// 动画定义
	@keyframes slideInUp {
		from {
			opacity: 0;
			transform: translateY(30px);
		}
		to {
			opacity: 1;
			transform: translateY(0);
		}
	}

	@keyframes bounce {
		0%, 20%, 50%, 80%, 100% {
			transform: translateY(0);
		}
		40% {
			transform: translateY(-10px);
		}
		60% {
			transform: translateY(-5px);
		}
	}

	// 响应式设计
	@media (max-width: 768px) {
		.login-container {
			padding: 20px;

			.login_form {
				width: 100%;
				max-width: 400px;
				padding: 40px 30px;

				.title-container {
					margin-bottom: 30px;

					&::before {
						font-size: 36px;
					}

					h1 {
						font-size: 24px;
					}
				}

				.login-btn {
					margin-top: 24px;
				}
			}
		}
	}

	@media (max-width: 480px) {
		.login-container {
			.login_form {
				padding: 30px 20px;

				.title-container {
					margin-bottom: 24px;

					&::before {
						font-size: 32px;
					}

					h1 {
						font-size: 20px;
					}

					p {
						font-size: 12px;
					}
				}

				.list-item {
					margin-bottom: 20px;
				}
			}
		}
	}
</style>
