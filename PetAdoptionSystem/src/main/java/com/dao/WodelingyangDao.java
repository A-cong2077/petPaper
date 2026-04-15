package com.dao;

import com.entity.WodelingyangEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.WodelingyangVO;
import com.entity.view.WodelingyangView;


/**
 * 我的领养
 * 
 * @author 
 * @email 
 * @date 2026-05-27 19:12:53
 */
public interface WodelingyangDao extends BaseMapper<WodelingyangEntity> {
	
	List<WodelingyangVO> selectListVO(@Param("ew") Wrapper<WodelingyangEntity> wrapper);
	
	WodelingyangVO selectVO(@Param("ew") Wrapper<WodelingyangEntity> wrapper);
	
	List<WodelingyangView> selectListView(@Param("ew") Wrapper<WodelingyangEntity> wrapper);

	List<WodelingyangView> selectListView(Pagination page,@Param("ew") Wrapper<WodelingyangEntity> wrapper);

	
	WodelingyangView selectView(@Param("ew") Wrapper<WodelingyangEntity> wrapper);
	

}
