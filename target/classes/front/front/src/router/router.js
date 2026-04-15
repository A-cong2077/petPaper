import VueRouter from 'vue-router'
//引入组件
import Index from '../pages'
import Home from '../pages/home/home'
import Login from '../pages/login/login'
import Register from '../pages/register/register'
import Center from '../pages/center/center'
import Forum from '../pages/forum/list'
import ForumAdd from '../pages/forum/add'
import ForumDetail from '../pages/forum/detail'
import MyForumList from '../pages/forum/myForumList'
import Storeup from '../pages/storeup/list'
import News from '../pages/news/news-list'
import NewsDetail from '../pages/news/news-detail'
import payList from '../pages/pay'

import yonghuList from '../pages/yonghu/list'
import yonghuDetail from '../pages/yonghu/detail'
import yonghuAdd from '../pages/yonghu/add'
import chongwuxinxiList from '../pages/chongwuxinxi/list'
import chongwuxinxiDetail from '../pages/chongwuxinxi/detail'
import chongwuxinxiAdd from '../pages/chongwuxinxi/add'
import chongwulingyangList from '../pages/chongwulingyang/list'
import chongwulingyangDetail from '../pages/chongwulingyang/detail'
import chongwulingyangAdd from '../pages/chongwulingyang/add'
import wodelingyangList from '../pages/wodelingyang/list'
import wodelingyangDetail from '../pages/wodelingyang/detail'
import wodelingyangAdd from '../pages/wodelingyang/add'
import chongwuleixingList from '../pages/chongwuleixing/list'
import chongwuleixingDetail from '../pages/chongwuleixing/detail'
import chongwuleixingAdd from '../pages/chongwuleixing/add'
import forumtypeList from '../pages/forumtype/list'
import forumtypeDetail from '../pages/forumtype/detail'
import forumtypeAdd from '../pages/forumtype/add'
import forumreportList from '../pages/forumreport/list'
import forumreportDetail from '../pages/forumreport/detail'
import forumreportAdd from '../pages/forumreport/add'
import newstypeList from '../pages/newstype/list'
import newstypeDetail from '../pages/newstype/detail'
import newstypeAdd from '../pages/newstype/add'
import discusschongwuxinxiList from '../pages/discusschongwuxinxi/list'
import discusschongwuxinxiDetail from '../pages/discusschongwuxinxi/detail'
import discusschongwuxinxiAdd from '../pages/discusschongwuxinxi/add'

const originalPush = VueRouter.prototype.push
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}

//配置路由
export default new VueRouter({
	routes:[
		{
      path: '/',
      redirect: '/index/home'
    },
		{
			path: '/index',
			component: Index,
			children:[
				{
					path: 'home',
					component: Home
				},
				{
					path: 'center',
					component: Center,
				},
				{
					path: 'pay',
					component: payList,
				},
				{
					path: 'forum',
					component: Forum
				},
				{
					path: 'forumAdd',
					component: ForumAdd
				},
				{
					path: 'forumDetail',
					component: ForumDetail
				},
				{
					path: 'myForumList',
					component: MyForumList
				},
				{
					path: 'storeup',
					component: Storeup
				},
				{
					path: 'news',
					component: News
				},
				{
					path: 'newsDetail',
					component: NewsDetail
				},
				{
					path: 'yonghu',
					component: yonghuList
				},
				{
					path: 'yonghuDetail',
					component: yonghuDetail
				},
				{
					path: 'yonghuAdd',
					component: yonghuAdd
				},
				{
					path: 'chongwuxinxi',
					component: chongwuxinxiList
				},
				{
					path: 'chongwuxinxiDetail',
					component: chongwuxinxiDetail
				},
				{
					path: 'chongwuxinxiAdd',
					component: chongwuxinxiAdd
				},
				{
					path: 'chongwulingyang',
					component: chongwulingyangList
				},
				{
					path: 'chongwulingyangDetail',
					component: chongwulingyangDetail
				},
				{
					path: 'chongwulingyangAdd',
					component: chongwulingyangAdd
				},
				{
					path: 'wodelingyang',
					component: wodelingyangList
				},
				{
					path: 'wodelingyangDetail',
					component: wodelingyangDetail
				},
				{
					path: 'wodelingyangAdd',
					component: wodelingyangAdd
				},
				{
					path: 'chongwuleixing',
					component: chongwuleixingList
				},
				{
					path: 'chongwuleixingDetail',
					component: chongwuleixingDetail
				},
				{
					path: 'chongwuleixingAdd',
					component: chongwuleixingAdd
				},
				{
					path: 'forumtype',
					component: forumtypeList
				},
				{
					path: 'forumtypeDetail',
					component: forumtypeDetail
				},
				{
					path: 'forumtypeAdd',
					component: forumtypeAdd
				},
				{
					path: 'forumreport',
					component: forumreportList
				},
				{
					path: 'forumreportDetail',
					component: forumreportDetail
				},
				{
					path: 'forumreportAdd',
					component: forumreportAdd
				},
				{
					path: 'newstype',
					component: newstypeList
				},
				{
					path: 'newstypeDetail',
					component: newstypeDetail
				},
				{
					path: 'newstypeAdd',
					component: newstypeAdd
				},
				{
					path: 'discusschongwuxinxi',
					component: discusschongwuxinxiList
				},
				{
					path: 'discusschongwuxinxiDetail',
					component: discusschongwuxinxiDetail
				},
				{
					path: 'discusschongwuxinxiAdd',
					component: discusschongwuxinxiAdd
				},
			]
		},
		{
			path: '/login',
			component: Login
		},
		{
			path: '/register',
			component: Register
		},
	]
})
