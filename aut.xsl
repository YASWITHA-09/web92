<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:template match="/">

<html>
<head>
    <title>Book Information</title>
    <style>
        table {
            border-collapse: collapse;
            width: 80%;
        }
        th, td {
            border: 1px solid black;
            padding: 8px;
            text-align: center;
        }
        th {
            background-color: lightblue;
        }
    </style>
</head>

<body>
    <h2 align="center">Book Information</h2>

    <table align="center">
        <tr>
            <th>Title</th>
            <th>Author</th>
            <th>ISBN</th>
            <th>Publisher</th>
            <th>Edition</th>
            <th>Price</th>
        </tr>

        <xsl:for-each select="BookStore/Book">
            <tr>
                <td><xsl:value-of select="Title"/></td>
                <td><xsl:value-of select="Author"/></td>
                <td><xsl:value-of select="ISBN"/></td>
                <td><xsl:value-of select="Publisher"/></td>
                <td><xsl:value-of select="Edition"/></td>
                <td><xsl:value-of select="Price"/></td>
            </tr>
        </xsl:for-each>

    </table>

</body>
</html>

</xsl:template>
</xsl:stylesheet>