package com.infinite.jsf.insurance.controller;

import java.io.Serializable;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import javax.faces.application.FacesMessage;
import javax.faces.context.FacesContext;

import com.infinite.jsf.insurance.daoImpl.SubscribedMemberDaoImpl;
import com.infinite.jsf.insurance.model.SubscribedMember;

/**
 * JSF Managed Bean for searching subscribed members by Subscription ID
 * or by Recipient HID and Date of Birth.
 */
public class SubscribedMemberController implements Serializable {

	private static final long serialVersionUID = 1L;

    private String subscriptionId;
    private String hId;
    private String dobString;
    private List<SubscribedMember> searchResults = new ArrayList<>();

    private SubscribedMemberDaoImpl subscribedMemberDao = new SubscribedMemberDaoImpl();

    //Pagination support.........
    private int currentPage = 0;
    private int pageSize = 5; 

    public int getCurrentPage() {
        return currentPage;
    }

    public int getPageSize() {
        return pageSize;
    }
    public List<SubscribedMember> getPaginatedSearchResults() {
        if (searchResults == null || searchResults.isEmpty()) {
            return new ArrayList<>();
        }

        int fromIndex = currentPage * pageSize;
        int toIndex = Math.min(fromIndex + pageSize, searchResults.size());

        if (fromIndex > toIndex || fromIndex >= searchResults.size()) {
            return new ArrayList<>();
        }

        return searchResults.subList(fromIndex, toIndex);
    }
    public void nextPage() {
        if ((currentPage + 1) * pageSize < searchResults.size()) {
            currentPage++;
        }
    }

    public void prevPage() {
        if (currentPage > 0) {
            currentPage--;
        }
        
    }
    public int getTotalResults() {
        return searchResults != null ? searchResults.size() : 0;
    }
    private void resetPagination() {
    	currentPage =0;
    }
    public int getTotalpages() {
    	if(pageSize == 0) return 1;
    	return(getTotalResults() + pageSize -1)  / pageSize;
    }
    
    //.....................
    
    private String sortField = "memberId"; // Default sort column
    private boolean ascending = true;     // Default sort order (ascending)
    public String getSortField() {
        return sortField;
    }
    public void setSortField(String sortField) {
        this.sortField = sortField;
    }

    public boolean isAscending() {
        return ascending;
    }
    public void setAscending(boolean ascending) {
        this.ascending = ascending;
    }
    public String sortBy1(String field) {
        if (this.sortField.equals(field)) {
            this.ascending = !this.ascending; // Toggle sort order
        } else {
            this.sortField = field;           // Set new sort field
            this.ascending = true;
        }
        return searchSubscribedMembers();     // Rerun search
    }
    public String sortBy(String field) {
        if (this.sortField.equals(field)) {
            this.ascending = !this.ascending; // Toggle Sort Order
        } else {
            this.sortField = field;           //set new sort field
            this.ascending = true;
        }

        if (searchResults != null && !searchResults.isEmpty()) {
            sortSearchResults();
        }

        resetPagination(); //Reset to 1st page after sorting 
        return null;
    }

    private void sortSearchResults() {
        try {
            java.util.Collections.sort(searchResults, new java.util.Comparator<SubscribedMember>() {
                public int compare(SubscribedMember m1, SubscribedMember m2) {
                    try {
                        Object val1 = getFieldValue(m1, sortField);
                        Object val2 = getFieldValue(m2, sortField);

                        if (val1 == null && val2 == null) return 0;
                        if (val1 == null) return ascending ? -1 : 1;
                        if (val2 == null) return ascending ? 1 : -1;

                        if (val1 instanceof Comparable && val2 instanceof Comparable) {
                            return ascending ? ((Comparable) val1).compareTo(val2)
                                             : ((Comparable) val2).compareTo(val1);
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                    return 0;
                }
            });
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private Object getFieldValue(SubscribedMember member, String fieldName) throws Exception {
        java.lang.reflect.Method method = SubscribedMember.class.getMethod("get" + capitalize(fieldName));
        return method.invoke(member);
    }

    private String capitalize(String str) {
        return str.substring(0, 1).toUpperCase() + str.substring(1);
    }

    public int getTotalPages() {
        if (searchResults == null || searchResults.isEmpty()) return 1;
        return (int) Math.ceil((double) searchResults.size() / pageSize);
    }
    public String getSortArrow(String field) {
        if (field.equals(sortField)) {
            return ascending ? "↑" : "↓";
        }
        return "";
    }

    
    public String searchSubscribedMembers() {
        FacesContext context = FacesContext.getCurrentInstance();
        searchResults.clear();
        resetPagination();
        boolean isSubscriptionIdEmpty = (subscriptionId == null || subscriptionId.trim().isEmpty());
        boolean isHidEmpty = (hId == null || hId.trim().isEmpty());
        boolean isDobEmpty = (dobString == null || dobString.trim().isEmpty());

        if (isSubscriptionIdEmpty && (isHidEmpty || isDobEmpty)) {
            context.addMessage(null, new FacesMessage(FacesMessage.SEVERITY_ERROR,
                    MessagesConstants.ENTER_VALID_SEARCH, null));
            return null;
        }

        try {
            Date dob = null;
            if (!isDobEmpty) {
                dob = new SimpleDateFormat("yyyy-MM-dd").parse(dobString);
            }

            searchResults = subscribedMemberDao.searchBySubscriptionIdOrHidAndDob(subscriptionId, hId, dob);

            if (searchResults == null || searchResults.isEmpty()) {
                context.addMessage(null, new FacesMessage(FacesMessage.SEVERITY_WARN,
                        MessagesConstants.NO_MEMBERS_FOUND, null));
            }

        } catch (ParseException e) {
            context.addMessage(null, new FacesMessage(FacesMessage.SEVERITY_ERROR,
                    MessagesConstants.INVALID_DATE_FORMAT, null));
        } catch (Exception e) {
            e.printStackTrace();
            context.addMessage(null, new FacesMessage(FacesMessage.SEVERITY_ERROR,
                    MessagesConstants.SEARCH_ERROR, null));
        }

        return null;
    }

    // Getters and Setters...

    public String getSubscriptionId() {
      return subscriptionId;
    }
    public void setSubscriptionId(String subscriptionId) {
      this.subscriptionId = subscriptionId;
    }

    public String gethId() { 
      return hId;
    }
    public void sethId(String hId) {
      this.hId = hId;
    }

    public String getDobString() {
      return dobString;
    }
    public void setDobString(String dobString) {
      this.dobString = dobString;
    }

    public List<SubscribedMember> getSearchResults() {
      return searchResults;
    }
    public void setSearchResults(List<SubscribedMember> searchResults) {
      this.searchResults = searchResults;
    }
 // sort ascending explicitly
    public String sortByAsc(String field) {
        this.sortField = field;
        this.ascending = true;
        if (searchResults != null && !searchResults.isEmpty()) {
            sortSearchResults();
        }
        resetPagination();
        return null; // stay on same page
    }

    // sort descending explicitly
    public String sortByDesc(String field) {
        this.sortField = field;
        this.ascending = false;
        if (searchResults != null && !searchResults.isEmpty()) {
            sortSearchResults();
        }
        resetPagination();
        return null;
    }
<<<<<<< HEAD
    public String resetForm() {
        this.subscriptionId = null;
        this.hId = null;
        this.dobString = null;

        if (this.searchResults != null) {
            this.searchResults.clear();
        }

        this.currentPage = 0;
        this.sortField = "memberId";
        this.ascending = true;

        // Reload same page (with redirect)
        return "searchSubscribedMembers?faces-redirect=true";
    }
    
=======
>>>>>>> 1774a071ac447fa447865c293a1357bef0ad6a76
}
