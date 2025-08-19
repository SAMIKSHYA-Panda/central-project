package com.infinite.jsf.test;

import com.infinite.jsf.insurance.dao.InsurancePlanDao;
import com.infinite.jsf.insurance.daoImpl.InsurancePlanDaoImpl;

public class PlanTest {

	public static void main(String[] args) {

		InsurancePlanDao dao = new InsurancePlanDaoImpl();
		dao.showAllPlans().forEach(System.out::println);
	}

}
