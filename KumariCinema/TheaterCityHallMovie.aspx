<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TheaterCityHallMovie.aspx.cs" Inherits="KumariCinema.TheaterCityHallMovie" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Theater Movie Report - Kumari Cinemas</title>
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
                                <li class="active"><a href="TheaterCityHallMovie.aspx">Theater Movie Report</a></li>
                                <li><a href="MovieTheatherCityHallOccupancyPerformer.aspx">Top Theater Occupancy</a></li>
                            </ul>
                        </details>
                    </li>
                </ul>
            </aside>

            <main class="main-content">
                <section class="page-header">
                    <h1>Theater Movie Report</h1>
                </section>

                <div class="content-area">
                    <section class="input-form">
                        <h2 class="section-title">Hall Filter</h2>

                        <div class="report-filter">
                            <span class="filter-label">Theater &amp; Hall</span>
                            <asp:DropDownList ID="ddlHall" runat="server" CssClass="filter-ddl" DataSourceID="dsHalls" DataTextField="DISPLAY_NAME" DataValueField="HALL_ID" AutoPostBack="true" />
                        </div>
                    </section>

                    <section class="table-card">
                        <div class="table-head">
                            <div>
                                <h2 class="table-title">Movies &amp; Showtimes</h2>
                            </div>
                        </div>

                        <div class="table-shell">
                            <asp:GridView ID="gvTheaterCityHallMovie" runat="server" CssClass="grid-view" AutoGenerateColumns="False"
                                DataSourceID="dsTheaterCityHallMovie" AllowPaging="True" PageSize="8" PagerStyle-CssClass="grid-pager"
                                EmptyDataText="No records found.">
                                <Columns>
                                    <asp:BoundField DataField="SHOW_ID" HeaderText="Showtime ID" />
                                    <asp:BoundField DataField="MOVIE_TITLE" HeaderText="Movie Name" />
                                    <asp:BoundField DataField="THEATER_NAME" HeaderText="Theater" />
                                    <asp:BoundField DataField="SHOW_DATE" HeaderText="Show Date" DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
                                    <asp:BoundField DataField="SHOW_TIME" HeaderText="Show Time" DataFormatString="{0:hh:mm tt}" HtmlEncode="False" />
                                    <asp:BoundField DataField="BASE_PRICE" HeaderText="Ticket Price (Rs)" DataFormatString="{0:N2}" HtmlEncode="False" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="dsHalls" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT h."HALL_ID", (th."LOCATION" || &apos; - &apos;|| th."NAME" || &apos; - Hall &apos; || h."HALL_NUMBER") AS DISPLAY_NAME FROM "HALL" h JOIN "THEATER" th ON th."THEATER_ID" = h."THEATER_ID" ORDER BY th."LOCATION", th."NAME", h."HALL_NUMBER"' />

                    <asp:SqlDataSource ID="dsTheaterCityHallMovie" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT sh."SHOW_ID", m."TITLE" AS MOVIE_TITLE, th."NAME" AS THEATER_NAME, TRUNC(sh."START_TIME") AS SHOW_DATE, sh."START_TIME" AS SHOW_TIME, sh."BASE_PRICE" FROM "SHOWTIME" sh JOIN "MOVIE" m ON m."MOVIE_ID" = sh."MOVIE_ID" JOIN "HALL" h ON h."HALL_ID" = sh."HALL_ID" JOIN "THEATER" th ON th."THEATER_ID" = h."THEATER_ID" WHERE sh."HALL_ID" = :HALL_ID ORDER BY sh."START_TIME" DESC'>
                        <SelectParameters>
                            <asp:ControlParameter Name="HALL_ID" ControlID="ddlHall" PropertyName="SelectedValue" Type="Decimal" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </div>
            </main>
        </div>
    </form>
</body>
</html>




