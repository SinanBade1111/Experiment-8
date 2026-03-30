<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">

<html>
<head>
<title>Product Catalog</title>

<style>
body{
    font-family: Arial;
    background: linear-gradient(to right,#ff9a9e,#fad0c4);
    padding:20px;
}

h2{
    text-align:center;
}

table{
    margin:auto;
    border-collapse:collapse;
    width:80%;
    background:white;
    box-shadow:0 5px 15px rgba(0,0,0,0.2);
}

th{
    background:#333;
    color:white;
    padding:10px;
}

td{
    padding:10px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:hover{
    background:#f1f1f1;
}
</style>

</head>

<body>

<h2>📱 Electronic Product Catalog</h2>

<table>

<tr>
<th>Product</th>
<th>Brand</th>
<th>Category</th>
<th>Price</th>
</tr>

<xsl:for-each select="products/product">
<tr>
<td><xsl:value-of select="name"/></td>
<td><xsl:value-of select="brand"/></td>
<td><xsl:value-of select="@category"/></td>
<td>
<xsl:value-of select="price"/>
(<xsl:value-of select="price/@currency"/>)
</td>
</tr>
</xsl:for-each>

</table>

</body>
</html>

</xsl:template>

</xsl:stylesheet>