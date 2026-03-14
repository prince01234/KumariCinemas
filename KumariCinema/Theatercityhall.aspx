<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Theatercityhall.aspx.cs" Inherits="KumariCinema.Theatercityhall" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Theater & Hall Details - Kumari Cinemas</title>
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
                    <li class="active"><a href="Theatercityhall.aspx">Theater & Hall</a></li>
                    <li><a href="Movie.aspx">Movie Details</a></li>
                    <li><a href="Showtimes.aspx">Showtime Details</a></li>
                    <li><a href="Ticket.aspx">Ticket Details</a></li>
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
                        <h1>Theater &amp; Hall</h1>
                    </div>
                </section>

                <div class="content-area">
                    <section class="intro-banner">
                        <div>
                            <h2 class="section-title">Basic Webform</h2>
                        </div>
                        <div class="intro-badge">Theater + Hall + Seat</div>
                    </section>

                    <section class="input-form">
                        <h2 class="section-title">Add New Theater</h2>

                        <div class="form-grid">
                            <div class="field">
                                <span class="field-label">Theater ID</span>
                                <asp:TextBox ID="txtTheaterId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Enter Theater ID" />
                            </div>
                            <div class="field">
                                <span class="field-label">Theater Name</span>
                                <asp:TextBox ID="txtTheaterName" runat="server" CssClass="form-input" placeholder="Enter theater name" />
                            </div>
                            <div class="field">
                                <span class="field-label">Location</span>
                                <asp:TextBox ID="txtLocation" runat="server" CssClass="form-input" placeholder="Enter city" />
                            </div>
                            <div class="field">
                                <span class="field-label">Contact Information</span>
                                <asp:TextBox ID="txtContactInfo" runat="server" CssClass="form-input" placeholder="Enter contact" />
                            </div>
                        </div>

                        <div class="form-actions">
                            <asp:LinkButton ID="btnTheaterInsert" runat="server" CssClass="btn-insert" OnClick="btnTheaterInsert_Click">Insert Theater</asp:LinkButton>
                            <asp:LinkButton ID="btnTheaterCancel" runat="server" CssClass="btn-cancel" OnClick="btnTheaterCancel_Click" CausesValidation="false">Cancel</asp:LinkButton>
                        </div>

                        <asp:Label ID="lblTheaterMessage" runat="server" />
                    </section>

                    <section class="table-card">
                        <div class="table-head">
                            <div>
                                <h2 class="table-title">Theater Directory</h2>
                            </div>
                            <div class="intro-badge">Update and Delete</div>
                        </div>

                        <div class="table-shell">
                            <asp:GridView ID="GridViewTheater" runat="server" AutoGenerateColumns="False"
                                DataKeyNames="THEATER_ID" DataSourceID="SqlDataSourceTheater" CssClass="grid-view"
                                AllowPaging="True" PageSize="8" PagerStyle-CssClass="grid-pager"
                                EmptyDataText="No theater records are available yet.">
                                <Columns>
                                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                                    <asp:BoundField DataField="THEATER_ID" HeaderText="Theater ID" ReadOnly="True" SortExpression="THEATER_ID" />
                                    <asp:BoundField DataField="NAME" HeaderText="Name" SortExpression="NAME" />
                                    <asp:BoundField DataField="LOCATION" HeaderText="Location" SortExpression="LOCATION" />
                                    <asp:BoundField DataField="CONTACT_INFO" HeaderText="Contact Info" SortExpression="CONTACT_INFO" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="SqlDataSourceTheater" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT * FROM "THEATER"'
                        InsertCommand='INSERT INTO "THEATER" ("THEATER_ID", "NAME", "LOCATION", "CONTACT_INFO") VALUES (:THEATER_ID, :NAME, :LOCATION, :CONTACT_INFO)'
                        UpdateCommand='UPDATE "THEATER" SET "NAME" = :NAME, "LOCATION" = :LOCATION, "CONTACT_INFO" = :CONTACT_INFO WHERE "THEATER_ID" = :THEATER_ID'
                        DeleteCommand='DELETE FROM "THEATER" WHERE "THEATER_ID" = :THEATER_ID'
                        OnDeleted="SqlDataSourceTheater_Deleted">
                        <InsertParameters>
                            <asp:Parameter Name="THEATER_ID" Type="Decimal" />
                            <asp:Parameter Name="NAME" Type="String" />
                            <asp:Parameter Name="LOCATION" Type="String" />
                            <asp:Parameter Name="CONTACT_INFO" Type="String" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="NAME" Type="String" />
                            <asp:Parameter Name="LOCATION" Type="String" />
                            <asp:Parameter Name="CONTACT_INFO" Type="String" />
                            <asp:Parameter Name="THEATER_ID" Type="Decimal" />
                        </UpdateParameters>
                        <DeleteParameters>
                            <asp:Parameter Name="THEATER_ID" Type="Decimal" />
                        </DeleteParameters>
                    </asp:SqlDataSource>

                    <hr class="section-divider" />

                    <section class="input-form">
                        <h2 class="section-title">Add New Hall</h2>

                        <div class="form-grid">
                            <div class="field">
                                <span class="field-label">Hall ID</span>
                                <asp:TextBox ID="txtHallId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Enter Hall ID" />
                            </div>
                            <div class="field">
                                <span class="field-label">Theater ID</span>
                                <asp:TextBox ID="txtHallTheaterId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Select theater" />
                            </div>
                            <div class="field">
                                <span class="field-label">Hall Number</span>
                                <asp:TextBox ID="txtHallNumber" runat="server" CssClass="form-input" placeholder="Hall number" />
                            </div>
                            <div class="field">
                                <span class="field-label">Capacity</span>
                                <asp:TextBox ID="txtCapacity" runat="server" CssClass="form-input" TextMode="Number" placeholder="Enter capacity" />
                            </div>
                        </div>

                        <div class="form-actions">
                            <asp:LinkButton ID="btnHallInsert" runat="server" CssClass="btn-insert" OnClick="btnHallInsert_Click">Insert Hall</asp:LinkButton>
                            <asp:LinkButton ID="btnHallCancel" runat="server" CssClass="btn-cancel" OnClick="btnHallCancel_Click" CausesValidation="false">Cancel</asp:LinkButton>
                        </div>

                        <asp:Label ID="lblHallMessage" runat="server" />
                    </section>

                    <section class="table-card">
                        <div class="table-head">
                            <div>
                                <h2 class="table-title">Hall Directory</h2>
                            </div>
                            <div class="intro-badge">Update and Delete</div>
                        </div>

                        <div class="table-shell">
                            <asp:GridView ID="GridViewHall" runat="server" AutoGenerateColumns="False"
                                DataKeyNames="HALL_ID" DataSourceID="SqlDataSourceHall" CssClass="grid-view"
                                AllowPaging="True" PageSize="8" PagerStyle-CssClass="grid-pager"
                                EmptyDataText="No hall records are available yet.">
                                <Columns>
                                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                                    <asp:BoundField DataField="HALL_ID" HeaderText="Hall ID" ReadOnly="True" SortExpression="HALL_ID" />
                                    <asp:BoundField DataField="THEATER_ID" HeaderText="Theater ID" SortExpression="THEATER_ID" />
                                    <asp:BoundField DataField="HALL_NUMBER" HeaderText="Hall Number" SortExpression="HALL_NUMBER" />
                                    <asp:BoundField DataField="CAPACITY" HeaderText="Capacity" SortExpression="CAPACITY" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="SqlDataSourceHall" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT * FROM "HALL"'
                        InsertCommand='INSERT INTO "HALL" ("HALL_ID", "THEATER_ID", "HALL_NUMBER", "CAPACITY") VALUES (:HALL_ID, :THEATER_ID, :HALL_NUMBER, :CAPACITY)'
                        UpdateCommand='UPDATE "HALL" SET "THEATER_ID" = :THEATER_ID, "HALL_NUMBER" = :HALL_NUMBER, "CAPACITY" = :CAPACITY WHERE "HALL_ID" = :HALL_ID'
                        DeleteCommand='DELETE FROM "HALL" WHERE "HALL_ID" = :HALL_ID'
                        OnDeleted="SqlDataSourceHall_Deleted">
                        <InsertParameters>
                            <asp:Parameter Name="HALL_ID" Type="Decimal" />
                            <asp:Parameter Name="THEATER_ID" Type="Decimal" />
                            <asp:Parameter Name="HALL_NUMBER" Type="String" />
                            <asp:Parameter Name="CAPACITY" Type="Decimal" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="THEATER_ID" Type="Decimal" />
                            <asp:Parameter Name="HALL_NUMBER" Type="String" />
                            <asp:Parameter Name="CAPACITY" Type="Decimal" />
                            <asp:Parameter Name="HALL_ID" Type="Decimal" />
                        </UpdateParameters>
                        <DeleteParameters>
                            <asp:Parameter Name="HALL_ID" Type="Decimal" />
                        </DeleteParameters>
                    </asp:SqlDataSource>

                    <hr class="section-divider" />

                    <section class="input-form">
                        <h2 class="section-title">Add New Seat</h2>

                        <div class="form-grid">
                            <div class="field">
                                <span class="field-label">Seat ID</span>
                                <asp:TextBox ID="txtSeatId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Enter Seat ID" />
                            </div>
                            <div class="field">
                                <span class="field-label">Hall ID</span>
                                <asp:TextBox ID="txtSeatHallId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Select hall" />
                            </div>
                            <div class="field">
                                <span class="field-label">Seat Row</span>
                                <asp:TextBox ID="txtSeatRow" runat="server" CssClass="form-input" placeholder="A / B / VIP" />
                            </div>
                            <div class="field">
                                <span class="field-label">Seat Number</span>
                                <asp:TextBox ID="txtSeatNumber" runat="server" CssClass="form-input" TextMode="Number" placeholder="Enter seat number" />
                            </div>
                            <div class="field">
                                <span class="field-label">Seat Type</span>
                                <asp:TextBox ID="txtSeatType" runat="server" CssClass="form-input" placeholder="Standard / Premium / Luxury" />
                            </div>
                        </div>

                        <div class="form-actions">
                            <asp:LinkButton ID="btnSeatInsert" runat="server" CssClass="btn-insert" OnClick="btnSeatInsert_Click">Insert Seat</asp:LinkButton>
                            <asp:LinkButton ID="btnSeatCancel" runat="server" CssClass="btn-cancel" OnClick="btnSeatCancel_Click" CausesValidation="false">Cancel</asp:LinkButton>
                        </div>

                        <asp:Label ID="lblSeatMessage" runat="server" />
                    </section>

                    <section class="table-card">
                        <div class="table-head">
                            <div>
                                <h2 class="table-title">Seat Directory</h2>
                            </div>
                            <div class="intro-badge">Update and Delete</div>
                        </div>

                        <div class="table-shell">
                            <asp:GridView ID="GridViewSeat" runat="server" AutoGenerateColumns="False"
                                DataKeyNames="SEAT_ID" DataSourceID="SqlDataSourceSeat" CssClass="grid-view"
                                AllowPaging="True" PageSize="8" PagerStyle-CssClass="grid-pager"
                                EmptyDataText="No seat records are available yet.">
                                <Columns>
                                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                                    <asp:BoundField DataField="SEAT_ID" HeaderText="Seat ID" ReadOnly="True" SortExpression="SEAT_ID" />
                                    <asp:BoundField DataField="HALL_ID" HeaderText="Hall ID" SortExpression="HALL_ID" />
                                    <asp:BoundField DataField="SEAT_ROW" HeaderText="Seat Row" SortExpression="SEAT_ROW" />
                                    <asp:BoundField DataField="SEAT_NUMBER" HeaderText="Seat Number" SortExpression="SEAT_NUMBER" />
                                    <asp:BoundField DataField="SEAT_TYPE" HeaderText="Seat Type" SortExpression="SEAT_TYPE" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="SqlDataSourceSeat" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT * FROM "SEAT" ORDER BY "SEAT_ID"'
                        InsertCommand='INSERT INTO "SEAT" ("SEAT_ID", "HALL_ID", "SEAT_ROW", "SEAT_NUMBER", "SEAT_TYPE") VALUES (:SEAT_ID, :HALL_ID, :SEAT_ROW, :SEAT_NUMBER, :SEAT_TYPE)'
                        UpdateCommand='UPDATE "SEAT" SET "HALL_ID" = :HALL_ID, "SEAT_ROW" = :SEAT_ROW, "SEAT_NUMBER" = :SEAT_NUMBER, "SEAT_TYPE" = :SEAT_TYPE WHERE "SEAT_ID" = :SEAT_ID'
                        DeleteCommand='DELETE FROM "SEAT" WHERE "SEAT_ID" = :SEAT_ID'
                        OnDeleted="SqlDataSourceSeat_Deleted">
                        <InsertParameters>
                            <asp:Parameter Name="SEAT_ID" Type="Decimal" />
                            <asp:Parameter Name="HALL_ID" Type="Decimal" />
                            <asp:Parameter Name="SEAT_ROW" Type="String" />
                            <asp:Parameter Name="SEAT_NUMBER" Type="Decimal" />
                            <asp:Parameter Name="SEAT_TYPE" Type="String" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="HALL_ID" Type="Decimal" />
                            <asp:Parameter Name="SEAT_ROW" Type="String" />
                            <asp:Parameter Name="SEAT_NUMBER" Type="Decimal" />
                            <asp:Parameter Name="SEAT_TYPE" Type="String" />
                            <asp:Parameter Name="SEAT_ID" Type="Decimal" />
                        </UpdateParameters>
                        <DeleteParameters>
                            <asp:Parameter Name="SEAT_ID" Type="Decimal" />
                        </DeleteParameters>
                    </asp:SqlDataSource>
                </div>
            </main>
        </div>
    </form>
</body>
</html>




