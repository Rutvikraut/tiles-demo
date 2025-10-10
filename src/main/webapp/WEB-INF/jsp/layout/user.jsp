<%@ taglib prefix="s" uri="/struts-tags" %>

<h2>User Details</h2>

<table border="1" cellpadding="5">
    <tr>
        <th>Name</th>
        <th>Email</th>
        <th>Age</th>
    </tr>
    <s:iterator value="userDetails">
        <tr>
            <td><s:property value="name" /></td>
            <td><s:property value="email" /></td>
            <td><s:property value="age" /></td>
        </tr>
    </s:iterator>
</table>

