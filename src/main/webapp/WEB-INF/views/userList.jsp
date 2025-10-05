<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<html>
<body>
<h2>Registered Users</h2>
<p>Users available: ${fn:length(users)}</p>
<p>Logged in: ${loggedUser.name}</p>
<c:forEach var="u" items="${users}">
    <p>${u.email} - ${u.name} - ${u.mobile}</p>
    <c:if test="${loggedUser.admin}">
        <form method="post">
            <input type="hidden" name="email" value="${u.email}"/>
            <button type="submit" name="_eventId_edit">Edit</button>
            <button type="submit" name="_eventId_delete">Delete</button>
        </form>
    </c:if>
</c:forEach>
</body>
</html>
