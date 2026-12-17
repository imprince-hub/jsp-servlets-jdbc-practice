<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<html>
<body>
	<c:forEach var="tempStudent" items="${student_list}">
		${tempStudent} <br/>
	</c:forEach>
</body>
</html>