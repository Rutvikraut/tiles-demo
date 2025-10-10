<%@ taglib prefix="s" uri="/struts-tags" %>

<h2>Add New User</h2>

<s:form action="addUser" method="post">
    <s:textfield name="name" label="Name"/>
    <s:textfield name="email" label="Email"/>
    <s:textfield name="age" label="Age" value=""/>
    <s:submit value="Add User"/>
</s:form>

<s:a href="user.action">Get User Details</s:a>
<br/>
<br/>
<s:a href="home.action">Go to Home</s:a>