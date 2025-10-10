package com.example.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.example.model.User;
import com.example.utils.DBUtil;

public class UserDao {
	public List<User> getAllUsers(){
		List<User> users = new ArrayList<User>();
		String sql = "select * from users";
		
		try(Connection conn = DBUtil.getConnection()) {
			PreparedStatement ps = conn.prepareStatement(sql);
			ResultSet rs =ps.executeQuery();
			while(rs.next()) {
				User user = new User(
						rs.getString("name"),
						rs.getString("email"),
						rs.getInt("age")
						
						);
				
				users.add(user);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return users;
	}
	
	public void addUser(User user){
		String sql = "insert into users(name,email,age) values(?,?,?)";
		
		try(Connection conn = DBUtil.getConnection()) {
			PreparedStatement ps = conn.prepareStatement(sql);
			
			ps.setString(1, user.getName());
			ps.setString(2, user.getEmail());
			ps.setInt(3, user.getAge());
			
			ps.executeUpdate();
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}
	
	public User getUser(String email){
		String sql = "select * from users where email = ?";
		User user=null;
		try(Connection conn = DBUtil.getConnection()) {
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, email);
			ResultSet rs = ps.executeQuery();
			
			if(rs.next()) {
				user = new User(rs.getString("name"), rs.getString("email"), rs.getInt("age"));
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return user;
		
	}
	
	public void updateUser(User user, String originalEmail) {
		String sql = "update users set name = ?, email = ?, age = ? where email = ?";
				
		try(Connection conn = DBUtil.getConnection()) {
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, user.getName());
			ps.setString(2, user.getEmail());
			ps.setInt(3, user.getAge());
			ps.setString(4, originalEmail);
			
			ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}
	
	public void deleteUser(String email){
		String sql = "delete from users where email = ?";
		
		try(Connection conn = DBUtil.getConnection()) {
			PreparedStatement ps = conn.prepareStatement(sql);
			
			ps.setString(1, email);
			ps.executeUpdate();
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
	}

}
