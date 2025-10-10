package com.example.action;

import java.util.ArrayList;
import java.util.List;

import com.example.model.User;
import com.opensymphony.xwork2.ActionSupport;
import java.util.Map;

import org.apache.struts2.action.SessionAware;

public class UserAction extends ActionSupport implements SessionAware {

	private List<User> userDetails;
	private Map<String, Object> session;
	
	private String name;
	private String email;
	private int age;
	
	@Override
	public String execute() throws Exception {
		
		userDetails = (List<User>) session.get("userDetails");
		
		if(userDetails == null) {
			userDetails= new ArrayList<User>();
			userDetails.add(new User("Rutvik", "rutvik@gmail.com", 23));
			userDetails.add(new User("Tejas", "Tejas@gmail.com", 23));
			userDetails.add(new User("Ajinkya", "Ajinkya@gmail.com", 23));
			userDetails.add(new User("Rushi", "Rushi@gmail.com", 23));
			session.put("userDetails", userDetails);
		}
		
		
		return SUCCESS;
	}
	
	public List<User> getUserDetails() {
		return userDetails;
	}
	
	

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public int getAge() {
		return age;
	}

	public void setAge(int age) {
		this.age = age;
	}
	
	public String addUser() {
		userDetails = (List<User>) session.get("userDetails");
		if (userDetails == null) {
	        userDetails = new ArrayList<>();
	    }
        userDetails.add(new User(name, email, age));
        session.put("userDetails", userDetails);
        return SUCCESS;
	}

	@Override
	public void withSession(Map<String, Object> session) {
		this.session = session;
		
	}
	
	
}
