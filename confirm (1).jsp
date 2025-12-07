<%@ page import="moviefan.FavoritesManager"%>

<html>
<body>

<%
    // create the manager once so it's in scope for the whole page
    FavoritesManager fav = new FavoritesManager();
%>

<a href="register.jsp">back to Registration page</a>
<br><br>

<table>
  <tr>
    <td>
      Welcome,
      <%= request.getParameter("firstname") + " " + request.getParameter("lastname") %>
    </td>
  </tr>

  <tr>
    <td>
      Your favorite movie (<%= request.getParameter("movie") %>)
      <%
        String movie = request.getParameter("movie");
        if (fav.checkFavoriteMovie(movie)) {
      %>
          <b>is</b> my favorite movie!
      <%
        } else {
      %>
          is <b>not</b> my favorite movie.
      <%
        }
      %>
    </td>
  </tr>

  <tr>
    <td>
      Your favorite actor (<%= request.getParameter("actor") %>)
      <%
        String actor = request.getParameter("actor");
        if (fav.checkFavoriteActor(actor)) {
      %>
          <b>is</b> my favorite actor!
      <%
        } else {
      %>
          is <b>not</b> my favorite actor.
      <%
        }
      %>
    </td>
  </tr>
</table>

</body>
</html>