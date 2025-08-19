package com.infinite.jsf.insurance.controller;
import java.io.Serializable;

import javax.faces.application.FacesMessage;
import javax.faces.context.FacesContext;

import com.infinite.jsf.insurance.dao.RecipientDao;
import com.infinite.jsf.insurance.daoImpl.RecipientDaoImpl;
import com.infinite.jsf.insurance.model.Recipient;

public class LoginController {
	 private String username;
	    private String password;
	    private Recipient loggedInRecipient;

	    private RecipientDao recipientDao = new RecipientDaoImpl();

	    public String login() {
	        loggedInRecipient = recipientDao.validateLogin(username, password);
	        if (loggedInRecipient != null) {
	            FacesContext.getCurrentInstance().getExternalContext().getSessionMap()
	                        .put("recipient", loggedInRecipient);
	            return "Home.jsp?faces-redirect=true";
	        } else {
	            FacesContext.getCurrentInstance().addMessage(null,
	                new FacesMessage(FacesMessage.SEVERITY_ERROR, "Invalid credentials", null));
	            return null;
	        }
	    }
	    public String logout() {
	        FacesContext.getCurrentInstance().getExternalContext().invalidateSession();
	        return "login.jsp?faces-redirect=true";
	    }

	    // Getters & Setters
	    public String getUsername() { 
	    	return username;
	    	}
	    public void setUsername(String username) { 
	    	this.username = username;
	    	}

	    public String getPassword() {
	    	return password;
	    	}
	    public void setPassword(String password) { 
	    	this.password = password;
	    	}

	    public Recipient getLoggedInRecipient() {
	    	return loggedInRecipient; 
	    	}
	}

