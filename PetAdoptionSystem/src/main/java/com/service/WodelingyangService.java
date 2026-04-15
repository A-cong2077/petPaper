package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.WodelingyangEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.WodelingyangVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.WodelingyangView;


/**
 * 我的领养
 *
 * @author 
 * @email 
 * @date 2026-05-27 19:12:53
 */
public interface WodelingyangService extends IService<WodelingyangEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<WodelingyangVO> selectListVO(Wrapper<WodelingyangEntity> wrapper);
   	
   	WodelingyangVO selectVO(@Param("ew") Wrapper<WodelingyangEntity> wrapper);
   	
   	List<WodelingyangView> selectListView(Wrapper<WodelingyangEntity> wrapper);
   	
   	WodelingyangView selectView(@Param("ew") Wrapper<WodelingyangEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<WodelingyangEntity> wrapper);

   	

}

