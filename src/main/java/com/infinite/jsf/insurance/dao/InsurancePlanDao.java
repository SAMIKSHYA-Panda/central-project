
package com.infinite.jsf.insurance.dao;
 
import java.util.List;

import com.infinite.jsf.insurance.model.InsurancePlan;
 
public interface InsurancePlanDao {
 
    String addInsurancePlan(InsurancePlan plan);
 
    InsurancePlan searchInsurancePlanById(String planId);
 
    List<InsurancePlan> showAllPlans();//fetches all plans from db
 
    String updateInsurancePlan(InsurancePlan plan);
 
    String deleteInsurancePlan(String planId);
 
    List<InsurancePlan> searchByPlanType(String planType);
 
    List<InsurancePlan> searchByPolicyIdOrRecipient(String policyId, String hid, String dob);

    public List<InsurancePlan> getPlansByType(String planType);
    
}

 