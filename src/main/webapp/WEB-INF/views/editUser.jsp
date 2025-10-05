<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<html>
<body>
<h2>Edit User</h2>

<form:form modelAttribute="editUser" method="post">
    Email: <form:input path="email" readonly="true"/><br/>
    Name: <form:input path="name"/><br/>
    Mobile: <form:input path="mobile"/><br/>
    Password: <form:password path="password"/><br/>
    <button type="submit" name="_eventId_save">Save</button>
</form:form>
</body>
</html>
