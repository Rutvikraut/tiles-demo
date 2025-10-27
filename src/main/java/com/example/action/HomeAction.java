package com.example.action;

import java.util.Map;

import org.apache.struts2.action.SessionAware;

import com.opensymphony.xwork2.ActionSupport;

public class HomeAction extends ActionSupport implements SessionAware {
	private Map<String, Object> session;
	
	@Override
	public String execute() {
		String token = (String) session.get("token");
		if(token == null) {
			addActionError("Session expired. Please login again.");
			return LOGIN;
		}
		return SUCCESS;
	}

	@Override
	public void withSession(Map<String, Object> session) {
		this.session = session;
		
	}
}
