<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserTicket.aspx.cs" Inherits="KumariCinema.UserTicket" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Ticket Report - Kumari Cinemas</title>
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
                                <li class="active"><a href="UserTicket.aspx">User Ticket Report</a></li>
                                <li><a href="TheaterCityHallMovie.aspx">Theater Movie Report</a></li>
                                <li><a href="MovieTheatherCityHallOccupancyPerformer.aspx">Top Theater Occupancy</a></li>
                            </ul>
                        </details>
                    </li>
                </ul>
            </aside>

            <main class="main-content">
                <section class="page-header">
                    <h1>User Ticket Report</h1>
                </section>

                <div class="content-area">
                    <section class="input-form">
                        <h2 class="section-title">User Filter</h2>

                        <div class="report-filter">
                            <span class="filter-label">User</span>
                            <asp:DropDownList ID="ddlUser" runat="server" CssClass="filter-ddl" DataSourceID="dsUsers" DataTextField="FULL_NAME" DataValueField="USER_ID" AutoPostBack="true" />
                        </div>
                    </section>

                    <section class="table-card">
                        <div class="table-head">
                            <div>
                                <h2 class="table-title">Tickets</h2>
                            </div>
                        </div>

                        <div class="table-shell">
                            <asp:GridView ID="gvUserTicket" runat="server" CssClass="grid-view" AutoGenerateColumns="False"
                                DataSourceID="dsUserTicket" AllowPaging="True" PageSize="8" PagerStyle-CssClass="grid-pager"
                                EmptyDataText="No records found.">
                                <Columns>
                                    <asp:BoundField DataField="TICKET_ID" HeaderText="Ticket ID" />
                                    <asp:BoundField DataField="MOVIE_TITLE" HeaderText="Movie" />
                                    <asp:BoundField DataField="BOOKING_DATE" HeaderText="Booking Date" DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
                                    <asp:BoundField DataField="START_TIME" HeaderText="Show Time" DataFormatString="{0:dd MMM yyyy hh:mm tt}" HtmlEncode="False" />
                                    <asp:BoundField DataField="THEATER_NAME" HeaderText="Theater" />
                                    <asp:BoundField DataField="HALL_NUMBER" HeaderText="Hall" />
                                    <asp:BoundField DataField="SEAT_LABEL" HeaderText="Seat" />
                                    <asp:BoundField DataField="CALCULATED_PRICE" HeaderText="Ticket Price" DataFormatString="{0:N2}" HtmlEncode="False" />
                                    <asp:BoundField DataField="STATUS" HeaderText="Status" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="dsUsers" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT "USER_ID", "FULL_NAME" FROM "USERS" ORDER BY "USER_ID"' />

                    <asp:SqlDataSource ID="dsUserTicket" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT t."TICKET_ID", m."TITLE" AS MOVIE_TITLE, b."BOOKING_DATE", sh."START_TIME", th."NAME" AS THEATER_NAME, h."HALL_NUMBER", (s."SEAT_ROW" || s."SEAT_NUMBER") AS SEAT_LABEL, t."CALCULATED_PRICE", b."STATUS" FROM "USERS" u JOIN "BOOKING" b ON b."USER_ID" = u."USER_ID" JOIN "TICKET" t ON t."BOOKING_ID" = b."BOOKING_ID" LEFT JOIN "SHOWTIME" sh ON sh."SHOW_ID" = b."SHOW_ID" LEFT JOIN "MOVIE" m ON m."MOVIE_ID" = sh."MOVIE_ID" LEFT JOIN "SEAT" s ON s."SEAT_ID" = t."SEAT_ID" LEFT JOIN "HALL" h ON h."HALL_ID" = sh."HALL_ID" LEFT JOIN "THEATER" th ON th."THEATER_ID" = h."THEATER_ID" WHERE u."USER_ID" = :USER_ID AND b."BOOKING_DATE" &gt;= ADD_MONTHS(TRUNC(SYSDATE), -6) ORDER BY b."BOOKING_DATE" DESC'>
                        <SelectParameters>
                            <asp:ControlParameter Name="USER_ID" ControlID="ddlUser" PropertyName="SelectedValue" Type="Decimal" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </div>
            </main>
        </div>
    </form>
</body>
</html>






