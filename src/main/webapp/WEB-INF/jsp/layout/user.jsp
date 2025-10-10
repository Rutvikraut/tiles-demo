<%@ taglib prefix="s" uri="/struts-tags" %>

<h2>User Details</h2>

<table border="1" cellpadding="5">
    <tr>
        <th>Name</th>
        <th>Email</th>
        <th>Age</th>
        <th>Action</th>
    </tr>
    <s:iterator value="userDetails">
        <tr>
            <td><s:property value="name" /></td>
            <td><s:property value="email" /></td>
            <td><s:property value="age" /></td>
        	<td>
        		<s:url var="deleteLink" action="delete">
        		<s:param name="email" value="email"/>
        	</s:url>
        	
        	<s:a href="%{deleteLink}">Delete</s:a>
        	
        	<s:url var="editLink" action="edit">
        		<s:param name="email" value="email"/>
        	</s:url>
        	
        	<s:a href="%{editLink}">Edit</s:a>
        	
        	
        	</td>
        </tr>
        
    </s:iterator>
</table>

<br/>
<br/>
<s:a href="showForm.action">Add user</s:a>
<br/>
<br/>
<s:a href="home.action">Go to Home</s:a>
