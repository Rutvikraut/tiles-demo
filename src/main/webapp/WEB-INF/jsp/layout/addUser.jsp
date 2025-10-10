<%@ taglib prefix="s" uri="/struts-tags" %>

<h2>Add New User</h2>

<s:form action="addUser" method="post">
    <s:textfield name="name" label="Name"/>
    <s:textfield name="email" label="Email"/>
    <s:textfield name="age" label="Age"/>
    <s:submit value="Add User"/>
</s:form>

<a href="user.action">Get User Details</a>