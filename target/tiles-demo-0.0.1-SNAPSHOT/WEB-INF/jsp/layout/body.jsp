<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles" %>


<header>
<tiles:insertAttribute name="header"/>
</header>
<div style="padding:15px; height:100vh">
    <tiles:insertAttribute name="body"/>
</div>
<footer>
<tiles:insertAttribute name="footer"/>
</footer>