package com.example.action;

import java.util.ArrayList;
import java.util.List;

import com.example.dao.UserDao;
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
	private String originalEmail;
	private UserDao dao = new UserDao();
	
	@Override
	public String execute() throws Exception {
		
//		userDetails = (List<User>) session.get("userDetails");
//		
//		if(userDetails == null) {
//			userDetails= new ArrayList<User>();
//			userDetails.add(new User("Rutvik", "rutvik@gmail.com", 23));
//			userDetails.add(new User("Tejas", "Tejas@gmail.com", 23));
//			userDetails.add(new User("Ajinkya", "Ajinkya@gmail.com", 23));
//			userDetails.add(new User("Rushi", "Rushi@gmail.com", 23));
//			session.put("userDetails", userDetails);
//		}
		System.out.println("Getting Called from execute ----------------------------------");
		
		userDetails=dao.getAllUsers();
		
		if(userDetails !=null && userDetails.size() >0) {
			return SUCCESS;
		}else {
			return ERROR;
		}
		
	}
	
	public String showForm() {
		System.out.println("Getting called from showForm()------------------------");
		return SUCCESS;
	}
	
	public String addUser() {
//		userDetails = (List<User>) session.get("userDetails");
//		if (userDetails == null) {
//	        userDetails = new ArrayList<>();
//	    }
		
//        userDetails.add(new User(name, email, age));
//        session.put("userDetails", userDetails);
//        System.out.println("Getting Called from addUser() ----------------------------------");
		
		User existingUser = dao.getUser(email);
		if(existingUser!=null) {
			return ERROR;
		}
		User user = new User(name,email,age);
		dao.addUser(user);
		System.out.println("Adding user to DB ----------------------------------");
		
		
		return SUCCESS;
	}
	
	public String getUser() {
		User user = dao.getUser(email);
		
		this.originalEmail = user.getEmail();
		if(user !=null) {
			this.name = user.getName();
			this.email = user.getEmail();
			this.age = user.getAge();
		}
		return SUCCESS;
	}
	
	public String updateUser() {
		System.out.println("Updating user. Old Email: " + this.originalEmail + 
                ", New Email: " + this.email);

		
		User user = new User(this.name,this.email,this.age);
		dao.updateUser(user,this.originalEmail);
		return SUCCESS;
	}
	
	public String deleteUser() {
		System.out.println("Deleting user "+this.email+" -------------------------------");
		
		dao.deleteUser(this.email);
		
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
	

	public String getOriginalEmail() {
		return originalEmail;
	}

	public void setOriginalEmail(String originalEmail) {
		this.originalEmail = originalEmail;
	}

	@Override
	public void withSession(Map<String, Object> session) {
		this.session = session;
		
	}
	
	
}
