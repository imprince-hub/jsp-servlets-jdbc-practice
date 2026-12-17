<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<html>
<body>
	<c:set var="data" value="luv2code" />
	Length of the string <b>${data}</b>: ${fn:length(data)}
	
	<br/> <br/>
	
	
	Uppercase version of the string <b>${data}</b>: ${fn:length(data)}
	
	<br/> <br/>
	
	Does the string <b>${data}</b> start with <b>luv</b>?: ${fn:startsWith(data,"luv")}
</body>
</html>