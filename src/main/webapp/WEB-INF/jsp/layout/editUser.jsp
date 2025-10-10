<%@ taglib prefix="s" uri="/struts-tags" %>

<h2>Edit User Details</h2>

<s:form action="update">


	<s:hidden name = "originalEmail" value="%{email}"/>
	
    <s:textfield name="name" label="Name" />
    
    <s:textfield name="email" label="Email" />
    
    <s:textfield name="age" label="Age" />
    
    <s:submit value="Update User" />
</s:form>