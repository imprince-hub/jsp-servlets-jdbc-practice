<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<html>
<body>
	<c:set var="data" value="Singapore,Tokyo,Mumbai,London" />
	
	<h3>Split Demo</h3>
	
	<c:set var="citiesArray" value="${fn:split(data,',')}" />
	
	<c:forEach var="tempCity" items="${citiesArray}">
		${tempCity} <br/>
	</c:forEach>
	
	<h3>Join Demo</h3>
	
	<c:set var="fun" value="${fn:join(citiesArray,'*')}" />
	Result of joining: ${fun}
</body>
</html>