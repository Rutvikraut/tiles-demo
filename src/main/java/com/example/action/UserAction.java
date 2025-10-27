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
	private String password;
	private String role;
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
		String token = (String) session.get("token");
		System.out.println(token);
		if(token==null) {
			System.out.println("Session Expired");
			addActionError("Session expired. Please login again.");
			return LOGIN;
		}
		
		userDetails=dao.getAllUsers(token);
		
		if(userDetails !=null && !userDetails.isEmpty()) {
			return SUCCESS;
		}else {
			return ERROR;
		}
		
	}
	
	public String showForm() {
		System.out.println("Getting called from showForm()------------------------");
		String token = (String) session.get("token");
		if(token==null) {
			System.out.println("Session Expired");
			addActionError("Session expired. Please login again.");
			return LOGIN;
		}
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
		String token = (String) session.get("token");
		if(token==null) {
			System.out.println("Session Expired");
			addActionError("Session expired. Please login again.");
			return LOGIN;
		}
		User existingUser = dao.getUser(email);
		if(existingUser!=null) {
			addActionError("User Already Exist. Try adding new user");
			return INPUT;
		}
		User user = new User(name,email,age,"USER",password);
		dao.addUser(user,token);
		System.out.println("Adding user to DB ----------------------------------");
		
		
		return SUCCESS;
	}
	
	public String getMyDetails() {
		String email = (String) session.get("loggedInUser");
	    User user = dao.getUser(email); // fetch user from DAO
	    String token = (String) session.get("token");
		if(token==null) {
			System.out.println("Session Expired");
			addActionError("Session expired. Please login again.");
			return LOGIN;
		}

	    if (user != null) {
	        this.originalEmail = user.getEmail();
	        this.name = user.getName();
	        this.email = user.getEmail();
	        this.age = user.getAge();
	        return SUCCESS;
	    } else {
	        addActionError("User not found for email: " + email);
	        return ERROR;
	    }
	}
	
	
	
	public String getUser() {
//		String email = (String) session.get("loggedInUser");
		String token = (String) session.get("token");
		if(token==null) {
			System.out.println("Session Expired");
			addActionError("Session expired. Please login again.");
			return LOGIN;
		}
	    User user = dao.getUser(this.email); // fetch user from DAO

	    if (user != null) {
	        this.originalEmail = user.getEmail();
	        this.name = user.getName();
	        this.email = user.getEmail();
	        this.age = user.getAge();
	        return SUCCESS;
	    } else {
	        addActionError("User not found for email: " + email);
	        return ERROR;
	    }
	}

	
	public String updateUser() {
		System.out.println("Updating user. Old Email: " + this.originalEmail + 
                ", New Email: " + this.email);

		String token = (String) session.get("token");
		if(token==null) {
			System.out.println("Session Expired");
			addActionError("Session expired. Please login again.");
			return LOGIN;
		}
		User user = new User(this.name,this.email,this.age);
		System.out.println("User : "+user);
		dao.updateUser(user,this.originalEmail,token);
		return SUCCESS;
	}
	
	public String deleteUser() {
		System.out.println("Deleting user "+this.email+" -------------------------------");
		String token = (String) session.get("token");
		
		if(token==null) {
			System.out.println("Session Expired");
			addActionError("Session expired. Please login again.");
			return LOGIN;
		}
		dao.deleteUser(this.email,token);
		
		return SUCCESS;
	}
	
	public List<User> getUserDetails() {
		return userDetails;
	}
	
	public String showLogin() {
	    return SUCCESS;
	}
	
	public String loginUser() {
	    System.out.println("Attempting login for: " + email);
	    String token = dao.login(email, password);
	    if (token!=null) {
	    	session.put("token", token);
	        session.put("loggedInUser", email);
	        
	        User user = dao.getUser(email);
	        System.out.println(user.getRole());
	        if (user != null && user.getRole() != null) {
	        	
	            session.put("role", user.getRole());
	            System.out.println("User role set in session: " + user.getRole());
	        } else {
	            System.out.println("No role found for user.");
	        }
	        return SUCCESS;
	    } else {
	        addActionError("Invalid credentials!");
	        return ERROR;
	    }
	}
	
	public String logOut() {
		session.clear();
		return LOGIN;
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
	
	public String getRole() {
	    return role;
	}
	
	public void setRole(String role) {
	    this.role = role;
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
	
	public String getPassword() {
	    return password;
	}

	public void setPassword(String password) {
	    this.password = password;
	}
	
	
}
