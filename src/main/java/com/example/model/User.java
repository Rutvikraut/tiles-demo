package com.example.model;

import java.io.Serializable;

public class User implements Serializable {
	private String name;
	private String email;
	private int age;
	private String password;
	private String role;
	
	public User() {
    }
	
	public User(String name, String email, int age,String role) {
		this.name = name;
		this.email = email;
		this.age = age;
		this.role = role;
	}
	public User(String name, String email, int age,String role,String password) {
		this.name = name;
		this.email = email;
		this.age = age;
		this.password = password;
		this.role = role;
		
	}
	
	public User(String name, String email, int age) {
		this.name = name;
		this.email = email;
		this.age = age;
		this.role = role;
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
	
	public String getPassword() {
	    return password;
	}

	public void setPassword(String password) {
	    this.password = password;
	}
	
	
}
