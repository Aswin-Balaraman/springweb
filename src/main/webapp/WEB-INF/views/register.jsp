<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<html>
<body>

<h2>Register</h2>

<!-- ✅ Use Spring form tag, not plain HTML form -->
<form:form method="post" modelAttribute="user">

    Email: <form:input path="email"/><br/>
    Name: <form:input path="name"/><br/>
    Mobile: <form:input path="mobile"/><br/>
    Password: <form:password path="password"/><br/>

    <button type="submit" name="_eventId_submit">Register</button>

</form:form>

</body>
</html>
