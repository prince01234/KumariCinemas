<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Sidebar.ascx.cs" Inherits="KumariCinema.Sidebar" %>
<aside class="sidebar">
    <div class="sidebar-header">
        <h2>Kumari Cinemas</h2>
    </div>
    <ul class="sidebar-nav">
        <li class="<%=GetActive("Dashboard.aspx")%>"><a href="Dashboard.aspx">Dashboard</a></li>
        <li class="<%=GetActive("User.aspx")%>"><a href="User.aspx">User Details</a></li>
        <li class="<%=GetActive("Theatercityhall.aspx")%>"><a href="Theatercityhall.aspx">Theater &amp; Hall</a></li>
        <li class="<%=GetActive("Movie.aspx")%>"><a href="Movie.aspx">Movie Details</a></li>
        <li class="<%=GetActive("Showtimes.aspx")%>"><a href="Showtimes.aspx">Showtime Details</a></li>
        <li class="<%=GetActive("Ticket.aspx")%>"><a href="Ticket.aspx">Ticket Details</a></li>
        <li>
            <details class="sidebar-reports <%=GetReportsClass()%>" <%=GetReportsOpen()%>>
                <summary>Reports</summary>
                <ul class="sidebar-submenu">
                    <li class="<%=GetActive("UserTicket.aspx")%>"><a href="UserTicket.aspx">User Ticket Report</a></li>
                    <li class="<%=GetActive("TheaterCityHallMovie.aspx")%>"><a href="TheaterCityHallMovie.aspx">Theater Movie Report</a></li>
                    <li class="<%=GetActive("MovieTheatherCityHallOccupancyPerformer.aspx")%>"><a href="MovieTheatherCityHallOccupancyPerformer.aspx">Top Theater Occupancy</a></li>
                </ul>
            </details>
        </li>
    </ul>
</aside>