<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Ticket.aspx.cs" Inherits="KumariCinema.Ticket" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Ticket Details - Kumari Cinemas</title>
    <link href="Site.css?v=2" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="wrapper">
            <aside class="sidebar">
                <div class="sidebar-header">
                    <h2>Kumari Cinemas</h2>
                    <p>Admin Panel</p>
                </div>
                <ul class="sidebar-nav">
                    <li><a href="Dashboard.aspx">Dashboard</a></li>
                    <li><a href="User.aspx">User Details</a></li>
                    <li><a href="Theatercityhall.aspx">Theater & Hall</a></li>
                    <li><a href="Movie.aspx">Movie Details</a></li>
                    <li><a href="Showtimes.aspx">Showtime Details</a></li>
                    <li class="active"><a href="Ticket.aspx">Ticket Details</a></li>
                    <li>
                        <details class="sidebar-reports">
                            <summary>Reports</summary>
                            <ul class="sidebar-submenu">
                                <li><a href="UserTicket.aspx">User Ticket Report</a></li>
                                <li><a href="TheaterCityHallMovie.aspx">Theater Movie Report</a></li>
                                <li><a href="MovieTheatherCityHallOccupancyPerformer.aspx">Top Theater Occupancy</a></li>
                            </ul>
                        </details>
                    </li>
                </ul>
                <div class="sidebar-footer"></div>
            </aside>

            <main class="main-content">
                <section class="page-header">
                    <div>
                        <h1>Ticket Details</h1>
                    </div>
                </section>

                <div class="content-area">
                    <section class="intro-banner">
                        <div>
                            <h2 class="section-title">Basic Webform</h2>
                            
                        </div>
                        <div class="intro-badge">Ticket Details</div>
                    </section>

                    <section class="input-form">
                        <h2 class="section-title">Add New Ticket</h2>

                        <div class="form-grid">
                            <div class="field">
                                <span class="field-label">Ticket ID</span>
                                <asp:TextBox ID="txtTicketId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Enter Ticket ID" />
                            </div>
                            <div class="field">
                                <span class="field-label">Booking ID</span>
                                <asp:TextBox ID="txtBookingId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Select booking" />
                            </div>
                            <div class="field">
                                <span class="field-label">Seat ID</span>
                                <asp:TextBox ID="txtSeatId" runat="server" CssClass="form-input" TextMode="Number" placeholder="e.g. A15" />
                            </div>
                            <div class="field">
                                <span class="field-label">Calculated Price</span>
                                <asp:TextBox ID="txtCalculatedPrice" runat="server" CssClass="form-input" TextMode="Number" step="0.01" placeholder="Enter price" />
                            </div>
                        </div>

                        <div class="form-actions">
                            <asp:LinkButton ID="btnInsert" runat="server" CssClass="btn-insert" OnClick="btnInsert_Click">Insert Ticket</asp:LinkButton>
                            <asp:LinkButton ID="btnCancel" runat="server" CssClass="btn-cancel" OnClick="btnCancel_Click" CausesValidation="false">Cancel</asp:LinkButton>
                        </div>

                        <asp:Label ID="lblMessage" runat="server" />
                    </section>

                    <section class="table-card">
                        <div class="table-head">
                            <div>
                                <h2 class="table-title">Ticket Records</h2>
                            </div>
                            <div class="intro-badge">Update and Delete</div>
                        </div>

                        <div class="table-shell">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                                DataKeyNames="TICKET_ID" DataSourceID="SqlDataSource1" CssClass="grid-view"
                                AllowPaging="True" PageSize="8" PagerStyle-CssClass="grid-pager"
                                EmptyDataText="No ticket records are available yet.">
                                <Columns>
                                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                                    <asp:BoundField DataField="TICKET_ID" HeaderText="Ticket ID" ReadOnly="True" SortExpression="TICKET_ID" />
                                    <asp:BoundField DataField="BOOKING_ID" HeaderText="Booking ID" SortExpression="BOOKING_ID" />
                                    <asp:BoundField DataField="SEAT_ID" HeaderText="Seat ID" SortExpression="SEAT_ID" />
                                    <asp:BoundField DataField="CALCULATED_PRICE" HeaderText="Calculated Price" SortExpression="CALCULATED_PRICE" DataFormatString="{0:N2}" HtmlEncode="False" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT * FROM "TICKET"'
                        InsertCommand='INSERT INTO "TICKET" ("TICKET_ID", "BOOKING_ID", "SEAT_ID", "CALCULATED_PRICE") VALUES (:TICKET_ID, :BOOKING_ID, :SEAT_ID, :CALCULATED_PRICE)'
                        UpdateCommand='UPDATE "TICKET" SET "BOOKING_ID" = :BOOKING_ID, "SEAT_ID" = :SEAT_ID, "CALCULATED_PRICE" = :CALCULATED_PRICE WHERE "TICKET_ID" = :TICKET_ID'
                        DeleteCommand='DELETE FROM "TICKET" WHERE "TICKET_ID" = :TICKET_ID'
                        OnDeleted="SqlDataSource1_Deleted">
                        <InsertParameters>
                            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
                            <asp:Parameter Name="BOOKING_ID" Type="Decimal" />
                            <asp:Parameter Name="SEAT_ID" Type="Decimal" />
                            <asp:Parameter Name="CALCULATED_PRICE" Type="Decimal" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="BOOKING_ID" Type="Decimal" />
                            <asp:Parameter Name="SEAT_ID" Type="Decimal" />
                            <asp:Parameter Name="CALCULATED_PRICE" Type="Decimal" />
                            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
                        </UpdateParameters>
                        <DeleteParameters>
                            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
                        </DeleteParameters>
                    </asp:SqlDataSource>
                </div>
            </main>
        </div>
    </form>
</body>
</html>




