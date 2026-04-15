package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.WodelingyangDao;
import com.entity.WodelingyangEntity;
import com.service.WodelingyangService;
import com.entity.vo.WodelingyangVO;
import com.entity.view.WodelingyangView;

@Service("wodelingyangService")
public class WodelingyangServiceImpl extends ServiceImpl<WodelingyangDao, WodelingyangEntity> implements WodelingyangService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<WodelingyangEntity> page = this.selectPage(
                new Query<WodelingyangEntity>(params).getPage(),
                new EntityWrapper<WodelingyangEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<WodelingyangEntity> wrapper) {
		  Page<WodelingyangView> page =new Query<WodelingyangView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<WodelingyangVO> selectListVO(Wrapper<WodelingyangEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public WodelingyangVO selectVO(Wrapper<WodelingyangEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<WodelingyangView> selectListView(Wrapper<WodelingyangEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public WodelingyangView selectView(Wrapper<WodelingyangEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
