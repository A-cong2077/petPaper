<template>
	<div style="height: 100%;">
		<el-main :style='"horizontal" == "vertical" ? (2 == 1 ? {"minHeight":"100%","padding":"0","margin":"0 0 0 210px","position":"relative","display":"block"} : (2 == 2 ? (isCollapse ? {"minHeight":"100%","padding":"0","margin":"0 0 0 64px","position":"relative","display":"block"} : {"minHeight":"100%","padding":"0","margin":"0","position":"relative","background":"#F5F7FA","display":"block"}) : "")) : {"minHeight":"100%","margin":"0","overflow":"hidden","position":"relative","background":"#F5F7FA"}'>
			<!-- top -->
			<index-header :style='{"boxShadow":"0 2px 12px rgba(255, 140, 66, 0.15)","padding":"0 20px","alignItems":"center","color":"#fff","display":"flex","justifyContent":"space-between","gap":"20px","width":"100%","fontSize":"16px","position":"inherit","zIndex":"1001","height":"70px"}'></index-header>

			<!-- menu -->
			<template v-if="'horizontal' == 'vertical'">
			  <template v-if="2 == 1">
				<index-aside :style='{"boxShadow":"1px 0 6px  rgba(255, 140, 66, 0.2)","overflow":"hidden","top":"0","left":"0","background":"#304156","bottom":"0","width":"210px","fontSize":"0px","position":"fixed","height":"100%","zIndex":"1001"}'></index-aside>
			  </template>
			  <template v-if="2 == 2">
				<index-aside :is-collapse="isCollapse" @oncollapsechange="collapseChange" :style='isCollapse ? {"boxShadow":"1px 0 6px  rgba(255, 140, 66, 0.2)","overflow":"hidden","top":"0","left":"0","background":"#304156","bottom":"0","width":"64px","fontSize":"0px","position":"fixed","transition":"width 0.3s","height":"100%","zIndex":"1001"} : {"boxShadow":"0px 0 9px  rgba(255, 140, 66, 0.2)","padding":"53px 0 0","bottom":"0","transition":"width 0.3s","overflow":"hidden","top":"0px","borderRadius":"0 16px 16px 0","left":"0","background":"linear-gradient(180deg, rgba(255, 140, 66, 1) 0%, rgba(230, 126, 34, 1) 100%)","width":"210px","fontSize":"15px","position":"fixed","height":"100%","zIndex":"1001"}'></index-aside>
			  </template>
			</template>
			<template v-if="'horizontal' == 'horizontal'">
			  <template v-if="2 == 1">
				<index-aside :style='{"width":"100%","borderColor":"#FF8C42","borderStyle":"solid","background":"#304156","borderWidth":"0 0 1px 0","height":"auto"}'></index-aside>
			  </template>
			  <template v-if="2 == 2">
				<index-aside :style='{"padding":"0","borderColor":"rgba(255, 140, 66, 0.2)","background":"#FFFFFF","borderWidth":"0 0 1px 0","display":"flex","width":"100%","borderStyle":"solid","height":"auto","boxShadow":"0 2px 8px rgba(255, 140, 66, 0.1)"}'></index-aside>
			  </template>
			</template>

			<!-- main content -->
			<div class="main-content">
				<!-- breadcrumb -->
				<bread-crumbs :title="title" class="bread-crumbs"></bread-crumbs>

				<!-- TagsView -->
				<tags-view />
				<router-view class="router-view"></router-view>
			</div>
		</el-main>
	</div>
</template>

<script>
	import IndexAside from '@/components/index/IndexAsideStatic'
	import IndexHeader from '@/components/index/IndexHeader'
	import TagsView from '@/components/index/TagsView'
	import menu from "@/utils/menu";
	export default {
		components: {
			IndexAside,
			IndexHeader,
			TagsView
		},
		data() {
			return {
				menuList: [],
				role: "",
				currentIndex: -2,
				itemMenu: [],
				title: '',
				isCollapse: false,
			};
		},
		mounted() {
			let menus = menu.list();
			this.menuList = menus;
			this.role = this.$storage.get("role");
		},
		created() {
			this.init();
		},
		methods: {
			init(){
				this.$nextTick(()=>{
					
				})
			},
			collapseChange(collapse) {
				this.isCollapse = collapse
			},
			menuHandler(menu) {
				this.$router.push({
					name: menu.tableName
				});
				this.title = menu.menu;
			},
			titleChange(index, menus) {
				this.currentIndex = index
				this.itemMenu = menus;
			},
			homeChange(index) {
				this.itemMenu = [];
				this.title = ""
				this.currentIndex = index
				this.$router.push({
					name: 'home'
				});
			},
			centerChange(index) {
				this.itemMenu = [{
					"buttons": ["新增", "查看", "修改", "删除"],
					"menu": "修改密码",
					"tableName": "updatePassword"
				}, {
					"buttons": ["新增", "查看", "修改", "删除"],
					"menu": "个人信息",
					"tableName": "center"
				}];
				this.title = ""
				this.currentIndex = index
				this.$router.push({
					name: 'home'
				});
				
			}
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
	$gray-bg: #FAFAFA;
	$gray-text: #666666;
	$gray-border: #E0E0E0;
	$shadow: 0 2px 12px rgba(0,0,0,0.08);
	$shadow-hover: 0 8px 24px rgba(255, 140, 66, 0.15);
	$border-radius: 8px;

	a {
		text-decoration: none;
		color: $gray-text;
		transition: color 0.3s;

		&:hover {
			color: $primary-color;
		}
	}

	.el-main {
		padding: 0;
		display: block;
		background: $gray-bg;
	}

	// 主内容区域
	.main-content {
		padding: 20px;
		min-height: calc(100vh - 70px);

		// 面包屑导航样式
		.bread-crumbs {
			background: $white;
			border-radius: $border-radius;
			box-shadow: $shadow;
			padding: 16px 24px;
			margin-bottom: 20px;
			border-left: 4px solid $primary-color;
			position: relative;

			&::before {
				content: '';
				position: absolute;
				top: 0;
				left: 0;
				right: 0;
				bottom: 0;
				background: linear-gradient(90deg, rgba(255, 140, 66, 0.05) 0%, transparent 100%);
				opacity: 0;
				transition: opacity 0.3s;
			}

			&:hover::before {
				opacity: 1;
			}
		}

		// Router view 容器
		.router-view {
			background: $white;
			border-radius: $border-radius;
			box-shadow: $shadow;
			padding: 24px;
			min-height: calc(100vh - 200px);
			transition: all 0.3s;

			&:hover {
				box-shadow: $shadow-hover;
			}
		}
	}

	// TagsView 样式优化
	:deep(.tags-view-container) {
		background: $white;
		border-radius: $border-radius;
		box-shadow: $shadow;
		padding: 8px 16px;
		margin-bottom: 20px;

		.tags-view-wrapper {
			.tags-view-item {
				background: $gray-light;
				color: $gray-text;
				border: 1px solid $gray-border;
				border-radius: 4px;
				padding: 6px 12px;
				margin-right: 8px;
				font-size: 13px;
				transition: all 0.3s;

				&:hover {
					background: rgba(255, 140, 66, 0.1);
					color: $primary-color;
					border-color: rgba(255, 140, 66, 0.3);
				}

				&.active {
					background: $primary-color;
					color: $white;
					border-color: $primary-color;
					box-shadow: 0 2px 4px rgba(255, 140, 66, 0.3);
				}
			}
		}
	}

	// 导航列表样式（如果存在）
	.nav-list {
		width: 100%;
		margin: 0 auto;
		text-align: left;
		margin-top: 20px;
		background: $white;
		border-radius: $border-radius;
		box-shadow: $shadow;
		overflow: hidden;

		.nav-title {
			display: inline-block;
			font-size: 15px;
			color: $gray-text;
			padding: 15px 25px;
			border: none;
			transition: all 0.3s;
			cursor: pointer;
			position: relative;

			&::after {
				content: '';
				position: absolute;
				bottom: 0;
				left: 25px;
				right: 25px;
				height: 2px;
				background: $primary-color;
				transform: scaleX(0);
				transition: transform 0.3s;
			}

			&:hover,
			&.active {
				color: $primary-color;
				background: rgba(255, 140, 66, 0.05);

				&::after {
					transform: scaleX(1);
				}
			}
		}

		.nav-item {
			margin-top: 20px;
			background: $white;
			padding: 15px 0;
			border-top: 1px solid $gray-light;

			.menu {
				padding: 15px 25px;
				transition: background 0.3s;

				&:hover {
					background: rgba(255, 140, 66, 0.05);
				}
			}
		}
	}

	// 表单内容样式（如果存在）
	.detail-form-content {
		background: transparent;
	}

	// 滚动条样式
	::-webkit-scrollbar {
		width: 8px;
		height: 8px;
	}

	::-webkit-scrollbar-track {
		background: $gray-light;
		border-radius: 4px;
	}

	::-webkit-scrollbar-thumb {
		background: $gray-text;
		border-radius: 4px;
		transition: background 0.3s;

		&:hover {
			background: $primary-color;
		}
	}

	// 页面过渡动画
	.router-view {
		animation: fadeIn 0.3s ease-in-out;
	}

	@keyframes fadeIn {
		from {
			opacity: 0;
			transform: translateY(10px);
		}
		to {
			opacity: 1;
			transform: translateY(0);
		}
	}

	// 响应式设计
	@media (max-width: 768px) {
		.main-content {
			padding: 15px;

			.bread-crumbs {
				padding: 12px 16px;
				margin-bottom: 15px;
			}

			.router-view {
				padding: 16px;
			}
		}
	}
</style>
