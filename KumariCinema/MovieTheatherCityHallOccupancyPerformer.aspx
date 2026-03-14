<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovieTheatherCityHallOccupancyPerformer.aspx.cs" Inherits="KumariCinema.MovieTheatherCityHallOccupancyPerformer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Top Theater Occupancy - Kumari Cinemas</title>
    <link href="Site.css?v=2" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="wrapper">
            <aside class="sidebar">
                <div class="sidebar-header">
                    <h2>Kumari Cinemas</h2>
                </div>
                <ul class="sidebar-nav">
                    <li><a href="Dashboard.aspx">Dashboard</a></li>
                    <li><a href="User.aspx">User Details</a></li>
                    <li><a href="Theatercityhall.aspx">Theater &amp; Hall</a></li>
                    <li><a href="Movie.aspx">Movie Details</a></li>
                    <li><a href="Showtimes.aspx">Showtime Details</a></li>
                    <li><a href="Ticket.aspx">Ticket Details</a></li>
                    <li>
                        <details class="sidebar-reports active" open="open">
                            <summary>Reports</summary>
                            <ul class="sidebar-submenu">
                                <li><a href="UserTicket.aspx">User Ticket Report</a></li>
                                <li><a href="TheaterCityHallMovie.aspx">Theater Movie Report</a></li>
                                <li class="active"><a href="MovieTheatherCityHallOccupancyPerformer.aspx">Top Theater Occupancy</a></li>
                            </ul>
                        </details>
                    </li>
                </ul>
            </aside>

            <main class="main-content">
                <section class="page-header">
                    <h1>Top Theater Occupancy</h1>
                </section>

                <div class="content-area">
                    <section class="input-form">
                        <h2 class="section-title">Movie Filter</h2>

                        <div class="report-filter">
                            <span class="filter-label">Movie</span>
                            <asp:DropDownList ID="ddlMovie" runat="server" CssClass="filter-ddl" DataSourceID="dsMovies" DataTextField="TITLE" DataValueField="MOVIE_ID" AutoPostBack="true" />
                        </div>
                    </section>

                    <section class="table-card">
                        <div class="table-head">
                            <div>
                                <h2 class="table-title">Top 3 Theaters</h2>
                            </div>
                        </div>

                        <div class="table-shell">
                            <asp:GridView ID="gvOccupancy" runat="server" CssClass="grid-view" AutoGenerateColumns="False"
                                DataSourceID="dsOccupancyTop3" AllowPaging="True" PageSize="8" PagerStyle-CssClass="grid-pager"
                                EmptyDataText="No records found.">
                                <Columns>
                                    <asp:BoundField DataField="THEATER_NAME" HeaderText="Theater" />
                                    <asp:BoundField DataField="LOCATION" HeaderText="Location" />
                                    <asp:BoundField DataField="HALL_NUMBER" HeaderText="Hall Number" />
                                    <asp:BoundField DataField="CAPACITY" HeaderText="Capacity" />
                                    <asp:BoundField DataField="TOTAL_SHOWS" HeaderText="Total Shows" />
                                    <asp:BoundField DataField="PAID_TICKETS" HeaderText="Paid Tickets" />
                                    <asp:BoundField DataField="OCCUPANCY_PERCENTAGE" HeaderText="Occupancy %" DataFormatString="{0:N2}" HtmlEncode="False" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="dsMovies" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT "MOVIE_ID", "TITLE" FROM "MOVIE" ORDER BY "MOVIE_ID"' />

                    <asp:SqlDataSource ID="dsOccupancyTop3" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT * FROM ( SELECT th."NAME" AS THEATER_NAME, th."LOCATION", h."HALL_NUMBER", h."CAPACITY", COUNT(DISTINCT sh."SHOW_ID") AS TOTAL_SHOWS, COUNT(DISTINCT CASE WHEN p."PAYMENT_ID" IS NOT NULL THEN t."TICKET_ID" END) AS PAID_TICKETS, ROUND((COUNT(DISTINCT CASE WHEN p."PAYMENT_ID" IS NOT NULL THEN t."TICKET_ID" END) / NULLIF(h."CAPACITY" * COUNT(DISTINCT sh."SHOW_ID"), 0)) * 100, 2) AS OCCUPANCY_PERCENTAGE FROM "SHOWTIME" sh JOIN "HALL" h ON h."HALL_ID" = sh."HALL_ID" JOIN "THEATER" th ON th."THEATER_ID" = h."THEATER_ID" LEFT JOIN "BOOKING" b ON b."SHOW_ID" = sh."SHOW_ID" LEFT JOIN "TICKET" t ON t."BOOKING_ID" = b."BOOKING_ID" LEFT JOIN "PAYMENT" p ON p."BOOKING_ID" = b."BOOKING_ID" WHERE sh."MOVIE_ID" = :MOVIE_ID GROUP BY th."NAME", th."LOCATION", h."HALL_NUMBER", h."CAPACITY" ORDER BY OCCUPANCY_PERCENTAGE DESC ) WHERE ROWNUM &lt;= 3'>
                        <SelectParameters>
                            <asp:ControlParameter Name="MOVIE_ID" ControlID="ddlMovie" PropertyName="SelectedValue" Type="Decimal" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </div>
            </main>
        </div>
    </form>
</body>
</html>




