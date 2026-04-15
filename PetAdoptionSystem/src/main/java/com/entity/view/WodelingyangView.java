package com.entity.view;

import com.entity.WodelingyangEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 我的领养
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2026-05-27 19:12:53
 */
@TableName("wodelingyang")
public class WodelingyangView  extends WodelingyangEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public WodelingyangView(){
	}
 
 	public WodelingyangView(WodelingyangEntity wodelingyangEntity){
 	try {
			BeanUtils.copyProperties(this, wodelingyangEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
