package com.example.dao;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URI;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.example.model.User;
import com.example.utils.DBUtil;

import tools.jackson.core.type.TypeReference;
import tools.jackson.databind.ObjectMapper;

public class UserDao {
	
	public static final String BASE_URL = "http://localhost:9090";
	private final ObjectMapper mapper = new ObjectMapper();
	public List<User> getAllUsers(String token){
		List<User> users = new ArrayList<User>();
//		String sql = "select * from user";
		
//		try(Connection conn = DBUtil.getConnection()) {
//			PreparedStatement ps = conn.prepareStatement(sql);
//			ResultSet rs =ps.executeQuery();
//			while(rs.next()) {
//				User user = new User(
//						rs.getString("name"),
//						rs.getString("email"),
//						rs.getInt("age")
//						
//						);
//				
//				users.add(user);
//			}
//		} catch (Exception e) {
//			e.printStackTrace();
//		}
		
		try {
			URI url = new URI(BASE_URL + "/users");
			HttpURLConnection conn = (HttpURLConnection) url.toURL().openConnection();
			conn.setRequestMethod("GET");
			conn.setRequestProperty("Accept", "application/json");
			
			conn.setRequestProperty("Authorization", "Bearer "+token);
			
			System.out.println(conn.getResponseCode()==200);
			if(conn.getResponseCode()==200) {
//				InputStream input = conn.getInputStream();
				BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8));
			    StringBuilder sb = new StringBuilder();
			    String line;
			    while ((line = br.readLine()) != null) {
			        sb.append(line);
			    }
			    String json = sb.toString();
			    System.out.println("Response JSON: " + json);
				users = mapper.readValue(json, new TypeReference<List<User>>() {});
			}
			
			
			conn.disconnect();
			
			users.forEach(user -> System.out.println(user.getName()));
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return users;
	}
	
	public boolean addUser(User user,String token){
//		String sql = "insert into user(name,email,age) values(?,?,?)";
//		
//		try(Connection conn = DBUtil.getConnection()) {
//			PreparedStatement ps = conn.prepareStatement(sql);
//			
//			ps.setString(1, user.getName());
//			ps.setString(2, user.getEmail());
//			ps.setInt(3, user.getAge());
//			
//			ps.executeUpdate();
//			
//		} catch (Exception e) {
//			e.printStackTrace();
//		}
		
		try {
			URI url = new URI(BASE_URL + "/register");
			System.out.println(url);
			HttpURLConnection conn = (HttpURLConnection) url.toURL().openConnection();
			conn.setRequestMethod("POST");
			conn.setRequestProperty("Content-Type", "application/json");
			conn.setRequestProperty("Authorization", "Bearer "+token);
			conn.setDoOutput(true);
			
			String json = mapper.writeValueAsString(user);
			
			try(OutputStream os = conn.getOutputStream()) {
				os.write(json.getBytes());
			}
			System.out.println(conn.getResponseCode() == 200);
			return conn.getResponseCode() == 200;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
		
	}
	
	public User getUser(String email){
		String sql = "select * from user where email = ?";
		User user=null;
		try(Connection conn = DBUtil.getConnection()) {
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, email);
			ResultSet rs = ps.executeQuery();
			
			if(rs.next()) {
				user = new User(rs.getString("name"), rs.getString("email"), rs.getInt("age"),rs.getString("role"));
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return user;
		
	}
	
	public boolean updateUser(User user, String originalEmail,String token) {
//		String sql = "update user set name = ?, email = ?, age = ? where email = ?";
//				
//		try(Connection conn = DBUtil.getConnection()) {
//			PreparedStatement ps = conn.prepareStatement(sql);
//			ps.setString(1, user.getName());
//			ps.setString(2, user.getEmail());
//			ps.setInt(3, user.getAge());
//			ps.setString(4, originalEmail);
//			
//			ps.executeUpdate();
//		} catch (Exception e) {
//			e.printStackTrace();
//		}
		
		try {
			URI url = new URI(BASE_URL + "/update");
			System.out.println(url);
			HttpURLConnection conn = (HttpURLConnection) url.toURL().openConnection();
			conn.setRequestMethod("PUT");
			conn.setRequestProperty("Content-Type", "application/json");
			conn.setRequestProperty("Authorization", "Bearer " + token);
			conn.setDoOutput(true);
			
			
			String json = String.format(
		            "{\"name\":\"%s\", \"email\":\"%s\", \"age\":%d, \"originalEmail\":\"%s\"}",
		            user.getName(), user.getEmail(), user.getAge(), originalEmail
		        );
			
			
			try(OutputStream os = conn.getOutputStream()) {
				os.write(json.getBytes(StandardCharsets.UTF_8));
			}
			return conn.getResponseCode() == 200;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
		
	}
	
	public boolean deleteUser(String email,String token){
//		String sql = "delete from user where email = ?";
//		
//		try(Connection conn = DBUtil.getConnection()) {
//			PreparedStatement ps = conn.prepareStatement(sql);
//			
//			ps.setString(1, email);
//			ps.executeUpdate();
//			
//		} catch (Exception e) {
//			e.printStackTrace();
//		}
		
		
		try {
			URI url = new URI(BASE_URL + "/delete");
			System.out.println(url);
			HttpURLConnection conn = (HttpURLConnection) url.toURL().openConnection();
			conn.setRequestMethod("DELETE");
			conn.setRequestProperty("Content-Type", "application/json");
			conn.setRequestProperty("Authorization", "Bearer " + token);
			conn.setDoOutput(true);
			
			
			
			String json = "{\"email\":\""+email +"\"}";
			
			
			try(OutputStream os = conn.getOutputStream()) {
				os.write(json.getBytes(StandardCharsets.UTF_8));
			}
			return conn.getResponseCode() == 200;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	
	public String login(String email, String password) {
	    try {
	        URI url = new URI(BASE_URL + "/login");
	        HttpURLConnection conn = (HttpURLConnection) url.toURL().openConnection();
	        conn.setRequestMethod("POST");
	        conn.setRequestProperty("Content-Type", "application/json");
	        conn.setDoOutput(true);

	        // Build login JSON
	        String json = String.format("{\"email\":\"%s\", \"password\":\"%s\"}", email, password);

	        try (OutputStream os = conn.getOutputStream()) {
	            os.write(json.getBytes());
	        }

	        if (conn.getResponseCode() == 200) {
	            InputStream input = conn.getInputStream();
	            String token = new String(input.readAllBytes());
	            System.out.println("Login successful. Response: " + token);
	            conn.disconnect();
	            return token;
	        } else {
	            System.out.println("Login failed with status: " + conn.getResponseCode());
	            return null;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	        return null;
	    }
	}


}
