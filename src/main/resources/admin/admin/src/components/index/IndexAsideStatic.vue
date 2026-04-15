<template>
	<div class="menu-preview">
		<el-menu :default-active="activeMenu" :unique-opened="true" :style='{"border":0,"padding":"0 20px","listStyle":"none","margin":"0","flexWrap":"nowrap","background":"none","display":"flex","alignItems":"center","gap":"4px","position":"relative"}' mode="horizontal" class="el-menu-horizontal-2">
		    <el-menu-item class="home" :style='{"border":"0","padding":"0","listStyle":"none","margin":"0","backgroundColor":"transparent","color":"#333","float":"left"}' @click.native="menuHandler('')" index="/">
				<div class="el-tooltip">
					<i :style='{"verticalAlign":"middle","margin":"0 4px","fontSize":"18px","color":"inherit","textAlign":"center"}' class="icon iconfont icon-shouye-zhihui"></i>
					<span :style='{"verticalAlign":"middle","padding":"0 0 0 12px","fontSize":"14px","color":"inherit"}' slot="title">系统首页</span>
				</div>
			</el-menu-item>
		    <el-submenu class="user" popper-class="user" :popper-append-to-body="true" :style='{"border":"0","padding":"0","listStyle":"none","margin":"0","backgroundColor":"transparent","color":"#333","float":"left"}' index="1">
				<template slot="title">
					<i :style='{"verticalAlign":"middle","margin":"0 4px","fontSize":"18px","color":"inherit","textAlign":"center"}' class="icon iconfont icon-kuaijiezhifu"></i>
					<span :style='{"verticalAlign":"middle","padding":"0 0 0 12px","fontSize":"14px","color":"inherit"}' slot="title">个人中心</span>
				</template>
				<el-menu-item index="/updatePassword" @click="menuHandler('updatePassword')">修改密码</el-menu-item>
				<el-menu-item index="/center" @click="menuHandler('center')">个人信息</el-menu-item>
		    </el-submenu>
			<template v-for="(menu,index) in menuList.backMenu" v-if="menu.child.length&&menu.child[0].tableName!='hasBoard'">
				<el-submenu v-if="menu.child.length > 1 || !horizontalIsMultiple" class="other" popper-class="other" :popper-append-to-body="true" :style='{"border":"0","padding":"0","listStyle":"none","margin":"0","backgroundColor":"transparent","color":"#333","float":"left"}' :index="index+2+''">
					<template slot="title">
						<i :style='{"verticalAlign":"middle","margin":"0 4px","fontSize":"18px","color":"inherit","textAlign":"center"}' class="el-icon-menu" :class="icons[index]"></i>
						<span :style='{"verticalAlign":"middle","padding":"0 0 0 12px","fontSize":"14px","color":"inherit"}' slot="title">{{menu.menu + (horizontalFlag ? '管理' : '')}}</span>
					</template>
					<el-menu-item v-for="(child,sort) in menu.child" :key="sort" :index="'/'+child.tableName" @click="menuHandler(child.tableName)">{{ child.menu }}</el-menu-item>
				</el-submenu>
				<el-menu-item v-if="menu.child.length <= 1 && horizontalIsMultiple" class="other" popper-class="other" :style='{"border":"0","padding":"0","listStyle":"none","margin":"0","backgroundColor":"transparent","color":"#333","float":"left"}' @click="menuHandler(menu.child[0].tableName)" :index="'/'+menu.child[0].tableName">
					<div class="el-tooltip">
						<i :style='{"verticalAlign":"middle","margin":"0 4px","fontSize":"18px","color":"inherit","textAlign":"center"}' class="el-icon-menu" :class="icons[index]"></i>
						<span :style='{"verticalAlign":"middle","padding":"0 0 0 12px","fontSize":"14px","color":"inherit"}' slot="title">{{menu.child[0].menu + (horizontalFlag ? '管理' : '')}}</span>
					</div>
				</el-menu-item>
			</template>
		</el-menu>

	</div>
</template>

<script>
import menu from '@/utils/menu'
export default {
	data() {
		return {
			menuList: [],
			dynamicMenuRoutes: [],
			role: '',
			user: null,
			avatar:'',
			icons: [
				'el-icon-s-cooperation',
				'el-icon-s-order',
				'el-icon-s-platform',
				'el-icon-s-fold',
				'el-icon-s-unfold',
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
				'el-icon-s-custom',
				'el-icon-s-opportunity',
				'el-icon-s-data',
				'el-icon-s-check',
				'el-icon-s-grid',
				'el-icon-menu',
				'el-icon-chat-dot-square',
				'el-icon-message',
				'el-icon-postcard',
				'el-icon-position',
				'el-icon-microphone',
				'el-icon-close-notification',
				'el-icon-bangzhu',
				'el-icon-time',
				'el-icon-odometer',
				'el-icon-crop',
				'el-icon-aim',
				'el-icon-switch-button',
				'el-icon-full-screen',
				'el-icon-copy-document',
				'el-icon-mic',
				'el-icon-stopwatch',
			],
			menulistBorderBottom: {},
			horizontalFlag: false,
			horizontalIsMultiple: false,
		}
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
		}
	},
	watch:{
		avatar(){
			this.$forceUpdate()
		},
	},
	mounted() {
		const menus = menu.list()
		if(menus) {
			this.menuList = menus
		} else {
			let params = {
				page: 1,
				limit: 1,
				sort: 'id',
			}
			
			this.$http({
				url: "menu/list",
				method: "get",
				params: params
			}).then(({
				data
			}) => {
				if (data && data.code === 0) {
					this.menuList = JSON.parse(data.data.list[0].menujson);
					this.$storage.set("menus", this.menuList);
				}
			})
		}
		this.role = this.$storage.get('role')
		
		for(let i=0;i<this.menuList.length;i++) {
			if(this.menuList[i].roleName == this.role) {
				this.menuList = this.menuList[i];
				break;
			}
		}
		this.styleChange()
		
		let sessionTable = this.$storage.get("sessionTable")
		this.$http({
			url: sessionTable + '/session',
			method: "get"
		}).then(({
			data
		}) => {
			if (data && data.code === 0) {
				if(sessionTable == 'yonghu') {
					this.avatar = data.data.touxiang
				}
				if(sessionTable=='users') {
					this.avatar = data.data.image
				}
				this.user = data.data;
			} else {
				let message = this.$message
				message.error(data.msg);
			}
		});
	},
	created(){
		this.icons.sort(()=>{
			return (0.5-Math.random())
		})
	},
	methods: {
		collapse() {
		  this.isCollapse = !this.isCollapse
		  this.$emit('oncollapsechange', this.isCollapse)
		},
		styleChange() {
			this.$nextTick(() => {
												document.querySelectorAll('.el-menu-horizontal-demo .el-submenu .el-menu').forEach(el => {
				  el.removeAttribute('style')
				  const icon = {"border":"none"}
				  Object.keys(icon).forEach((key) => {
				    el.style[key] = icon[key]
				  })
				})
							})
		},
		menuHandler(name) {
			let router = this.$router
			name = '/'+name
			router.push(name)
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
	$gray-text: #666666;
	$gray-border: #E0E0E0;
	$shadow: 0 2px 12px rgba(0,0,0,0.08);
	$shadow-hover: 0 8px 24px rgba(255, 140, 66, 0.15);
	$border-radius: 8px;

	.menu-preview {
		background: $white;
		border-bottom: 1px solid $gray-border;
		box-shadow: $shadow;
		position: relative;
		z-index: 100;

		.el-scrollbar {
			height: 100%;

			& /deep/ .scrollbar-wrapper {
				overflow-x: hidden;
			}
		}
	}

	// 横向菜单主容器
	.el-menu-horizontal-2 {
		display: flex;
		align-items: center;
		background: $white !important;
		border: none !important;
		padding: 0;
		flex-wrap: nowrap;
		overflow-x: auto;
		overflow-y: hidden;
		justify-content: flex-start;
		// 隐藏滚动条但保持滚动功能
		&::-webkit-scrollbar {
			display: none;
		}
		-ms-overflow-style: none;
		scrollbar-width: none;

		// 首页菜单项
		> .el-menu-item.home {
			position: relative;
			padding: 0 12px !important;
			color: $gray-text !important;
			font-size: 14px;
			font-weight: 500;
			height: 60px;
			line-height: 60px;
			border: none !important;
			background: transparent !important;
			transition: all 0.3s;
			margin-right: 0 !important;

			&::after {
				content: '';
				position: absolute;
				bottom: 0;
				left: 50%;
				transform: translateX(-50%);
				width: 0;
				height: 3px;
				background: $primary-color;
				transition: width 0.3s;
			}

			&:hover,
			&.is-active {
				color: $primary-color !important;
				background: transparent !important;

				&::after {
					width: 100%;
				}

				.el-tooltip {
					i,
					span {
						color: $primary-color !important;
					}
				}
			}

			.el-tooltip {
				display: flex;
				align-items: center;
				gap: 8px;

				i {
					font-size: 18px;
					transition: transform 0.3s;
				}

				span {
					font-size: 14px;
				}

				&:hover i {
					transform: scale(1.1);
				}
			}
		}

		// 个人中心菜单项
		.el-submenu.user {
			/deep/ .el-submenu__title {
				position: relative;
				padding: 0 12px !important;
				color: $gray-text !important;
				font-size: 14px;
				font-weight: 500;
				height: 60px;
				line-height: 60px;
				border: none !important;
				background: transparent !important;
				transition: all 0.3s;
				margin-right: 0 !important;

				&::after {
					content: '';
					position: absolute;
					bottom: 0;
					left: 50%;
					transform: translateX(-50%);
					width: 0;
					height: 3px;
					background: $primary-color;
					transition: width 0.3s;
				}

				&:hover,
				&.is-active {
					color: $primary-color !important;
					background: transparent !important;

					&::after {
						width: 100%;
					}

					i,
					span {
						color: $primary-color !important;
					}
				}

				i {
					font-size: 18px;
					margin-right: 6px;
					transition: transform 0.3s;
				}

				span {
					font-size: 14px;
				}

				&:hover i {
					transform: scale(1.1);
				}

				.el-submenu__icon-arrow {
					color: inherit !important;
					font-size: 12px;
					transition: transform 0.3s;
				}

				&:hover .el-submenu__icon-arrow {
					transform: rotate(180deg);
				}
			}
		}

		// 其他菜单项
		.el-submenu.other {
			position: relative;

			/deep/ .el-submenu__title {
				position: relative;
				padding: 0 12px !important;
				color: $gray-text !important;
				font-size: 14px;
				font-weight: 500;
				height: 60px;
				line-height: 60px;
				border: none !important;
				background: transparent !important;
				transition: all 0.3s;
				margin-right: 0 !important;

				&::after {
					content: '';
					position: absolute;
					bottom: 0;
					left: 50%;
					transform: translateX(-50%);
					width: 0;
					height: 3px;
					background: $primary-color;
					transition: width 0.3s;
				}

				&:hover,
				&.is-active {
					color: $primary-color !important;
					background: transparent !important;

					&::after {
						width: 100%;
					}

					i,
					span {
						color: $primary-color !important;
					}
				}

				i {
					font-size: 18px;
					margin-right: 6px;
					transition: transform 0.3s;
				}

				span {
					font-size: 14px;
				}

				&:hover i {
					transform: scale(1.1);
				}

				.el-submenu__icon-arrow {
					color: inherit !important;
					font-size: 12px;
					transition: transform 0.3s;
				}

				&:hover .el-submenu__icon-arrow {
					transform: rotate(180deg);
				}
			}
		}

		// 下拉菜单样式
		/deep/ .el-menu--popup {
			background: $white !important;
			border: 1px solid $gray-border !important;
			border-radius: $border-radius !important;
			box-shadow: $shadow-hover !important;
			padding: 8px 0 !important;
			margin-top: 5px !important;
			z-index: 3000 !important;
			min-width: 150px !important;
			position: fixed !important;

			.el-menu-item {
				padding: 0 20px !important;
				color: $gray-text !important;
				font-size: 14px;
				height: 40px !important;
				line-height: 40px !important;
				background: $white !important;
				transition: all 0.3s;
				border-radius: 4px;
				margin: 2px 8px;

				&:hover {
					color: $primary-color !important;
					background: rgba(255, 140, 66, 0.1) !important;
				}

				&.is-active {
					color: $primary-color !important;
					background: rgba(255, 140, 66, 0.1) !important;
					font-weight: 500;
				}
			}
		}

		// Element UI Popper 下拉菜单通用样式
		/deep/ .el-popper {
			z-index: 3000 !important;
		}

		// 确保所有下拉菜单都能正确显示
		/deep/ .el-menu-popper {
			background: $white !important;
			border: 1px solid $gray-border !important;
			border-radius: $border-radius !important;
			box-shadow: $shadow-hover !important;
			padding: 8px 0 !important;
			margin-top: 5px !important;
			min-width: 150px !important;
			z-index: 3000 !important;

			.el-menu-item {
				padding: 0 20px !important;
				color: $gray-text !important;
				font-size: 14px;
				height: 40px !important;
				line-height: 40px !important;
				background: $white !important;
				transition: all 0.3s;
				border-radius: 4px;
				margin: 2px 8px;

				&:hover {
					color: $primary-color !important;
					background: rgba(255, 140, 66, 0.1) !important;
				}

				&.is-active {
					color: $primary-color !important;
					background: rgba(255, 140, 66, 0.1) !important;
					font-weight: 500;
				}
			}
		}

		// 单独的菜单项（非下拉）
		> .el-menu-item.other {
			position: relative;
			padding: 0 12px !important;
			color: $gray-text !important;
			font-size: 14px;
			font-weight: 500;
			height: 60px;
			line-height: 60px;
			border: none !important;
			background: transparent !important;
			transition: all 0.3s;
			margin-right: 0 !important;

			&::after {
				content: '';
				position: absolute;
				bottom: 0;
				left: 50%;
				transform: translateX(-50%);
				width: 0;
				height: 3px;
				background: $primary-color;
				transition: width 0.3s;
			}

			&:hover,
			&.is-active {
				color: $primary-color !important;
				background: transparent !important;

				&::after {
					width: 100%;
				}

				.el-tooltip {
					i,
					span {
						color: $primary-color !important;
					}
				}
			}

			.el-tooltip {
				display: flex;
				align-items: center;
				gap: 8px;

				i {
					font-size: 18px;
					transition: transform 0.3s;
				}

				span {
					font-size: 14px;
				}

				&:hover i {
					transform: scale(1.1);
				}
			}
		}
	}

	</style>
