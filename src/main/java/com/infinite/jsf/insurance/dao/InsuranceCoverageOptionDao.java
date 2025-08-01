
package com.infinite.jsf.insurance.dao;
 
import java.util.List;
import com.infinite.jsf.insurance.model.InsuranceCoverageOption;
 
public interface InsuranceCoverageOptionDao {
 
    String addInsuranceCoverageOption(InsuranceCoverageOption coverageOption);
 
    String deleteInsuranceCoverageOption(String coverageId);
 
    List<InsuranceCoverageOption> findAllCoverageOption();
 
    String updateInsuranceCoverageOption(InsuranceCoverageOption coverageOption);
 
    InsuranceCoverageOption findByCoverageId(String coverageId);
 
    List<InsuranceCoverageOption> searchByPlanType(String planType);
    List<InsuranceCoverageOption> getOptionsByPlanId(String planId);

}