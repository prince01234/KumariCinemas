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
                        <div class="intro-badge">Ticket + Booking + Payment + Cancellation</div>
                    </section>

                    <section class="input-form">
                        <h2 class="section-title">Add New Ticket</h2>

                        <div class="form-grid">
                            <div class="field">
                                <span class="field-label">Booking Date</span>
                                <asp:TextBox ID="txtBookingDate" runat="server" CssClass="form-input" TextMode="Date" />
                            </div>
                            <div class="field">
                                <span class="field-label">User</span>
                                <asp:DropDownList ID="ddlUserId" runat="server" CssClass="form-input" DataSourceID="dsUsers" DataTextField="FULL_NAME" DataValueField="USER_ID" AppendDataBoundItems="true">
                                    <asp:ListItem Text="Select User" Value="" />
                                </asp:DropDownList>
                            </div>
                            <div class="field">
                                <span class="field-label">Showtime</span>
                                <asp:DropDownList ID="ddlShowId" runat="server" CssClass="form-input" DataSourceID="dsShowtimes" DataTextField="SHOW_LABEL" DataValueField="SHOW_ID" AppendDataBoundItems="true">
                                    <asp:ListItem Text="Select Showtime" Value="" />
                                </asp:DropDownList>
                            </div>
                            <div class="field">
                                <span class="field-label">Seat</span>
                                <asp:DropDownList ID="ddlSeatId" runat="server" CssClass="form-input" DataSourceID="dsSeats" DataTextField="SEAT_LABEL" DataValueField="SEAT_ID" AppendDataBoundItems="true">
                                    <asp:ListItem Text="Select Seat" Value="" />
                                </asp:DropDownList>
                            </div>
                            <div class="field">
                                <span class="field-label">Calculated Price</span>
                                <asp:TextBox ID="txtCalculatedPrice" runat="server" CssClass="form-input" TextMode="Number" step="0.01" placeholder="Enter price" />
                            </div>
                            <div class="field">
                                <span class="field-label">Payment Method</span>
                                <asp:DropDownList ID="ddlPaymentMethod" runat="server" CssClass="form-input">
                                    <asp:ListItem Text="Select Method" Value="" />
                                    <asp:ListItem Text="Cash" Value="Cash" />
                                    <asp:ListItem Text="eSewa" Value="eSewa" />
                                    <asp:ListItem Text="Khalti" Value="Khalti" />
                                    <asp:ListItem Text="FonePay" Value="FonePay" />
                                    <asp:ListItem Text="ConnectIPS" Value="ConnectIPS" />
                                </asp:DropDownList>
                            </div>
                            <div class="field">
                                <span class="field-label">Booking Status</span>
                                <asp:DropDownList ID="ddlBookingStatus" runat="server" CssClass="form-input">
                                    <asp:ListItem Text="Select Status" Value="" />
                                    <asp:ListItem Text="Confirmed" Value="Confirmed" />
                                    <asp:ListItem Text="Cancelled" Value="Cancelled" />
                                </asp:DropDownList>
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

                    <section class="table-card">
                        <div class="table-head">
                            <div>
                                <h2 class="table-title">Payment Records</h2>
                            </div>
                            <div class="intro-badge">Confirm and Update</div>
                        </div>

                        <div class="table-shell">
                            <asp:GridView ID="GridViewPayment" runat="server" AutoGenerateColumns="False"
                                DataKeyNames="PAYMENT_ID" DataSourceID="SqlDataSourcePayment" CssClass="grid-view"
                                AllowPaging="True" PageSize="8" PagerStyle-CssClass="grid-pager"
                                EmptyDataText="No payment records are available yet.">
                                <Columns>
                                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                                    <asp:BoundField DataField="PAYMENT_ID" HeaderText="Payment ID" ReadOnly="True" SortExpression="PAYMENT_ID" />
                                    <asp:BoundField DataField="BOOKING_ID" HeaderText="Booking ID" SortExpression="BOOKING_ID" />
                                    <asp:BoundField DataField="AMOUNT" HeaderText="Amount" SortExpression="AMOUNT" DataFormatString="{0:N2}" HtmlEncode="False" />
                                    <asp:BoundField DataField="METHOD" HeaderText="Method" SortExpression="METHOD" />
                                    <asp:BoundField DataField="PAYMENT_DATE" HeaderText="Payment Date" SortExpression="PAYMENT_DATE" DataFormatString="{0:dd MMM yyyy hh:mm tt}" HtmlEncode="False" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <hr class="section-divider" />

                    <section class="input-form">
                        <h2 class="section-title">Add Ticket Cancellation</h2>

                        <div class="form-grid">
                            <div class="field">
                                <span class="field-label">Ticket ID</span>
                                <asp:TextBox ID="txtCancelTicketId" runat="server" CssClass="form-input" TextMode="Number" placeholder="Enter Ticket ID" />
                            </div>
                            <div class="field">
                                <span class="field-label">Cancellation Time</span>
                                <asp:TextBox ID="txtCancellationTime" runat="server" CssClass="form-input" TextMode="DateTimeLocal" />
                            </div>
                            <div class="field">
                                <span class="field-label">Reason</span>
                                <asp:TextBox ID="txtCancellationReason" runat="server" CssClass="form-input" placeholder="Reason for cancellation" />
                            </div>
                            <div class="field">
                                <span class="field-label">Refund Amount</span>
                                <asp:TextBox ID="txtRefundAmount" runat="server" CssClass="form-input" TextMode="Number" step="0.01" placeholder="Enter refund amount" />
                            </div>
                        </div>

                        <div class="form-actions">
                            <asp:LinkButton ID="btnCancellationInsert" runat="server" CssClass="btn-insert" OnClick="btnCancellationInsert_Click">Insert Cancellation</asp:LinkButton>
                            <asp:LinkButton ID="btnCancellationCancel" runat="server" CssClass="btn-cancel" OnClick="btnCancellationCancel_Click" CausesValidation="false">Cancel</asp:LinkButton>
                        </div>

                        <asp:Label ID="lblCancellationMessage" runat="server" />
                    </section>

                    <section class="table-card">
                        <div class="table-head">
                            <div>
                                <h2 class="table-title">Cancellation Records</h2>
                            </div>
                            <div class="intro-badge">Update and Delete</div>
                        </div>

                        <div class="table-shell">
                            <asp:GridView ID="GridViewCancellation" runat="server" AutoGenerateColumns="False"
                                DataKeyNames="CANCELLATION_ID" DataSourceID="SqlDataSourceCancellation" CssClass="grid-view"
                                AllowPaging="True" PageSize="8" PagerStyle-CssClass="grid-pager"
                                EmptyDataText="No cancellation records are available yet.">
                                <Columns>
                                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                                    <asp:BoundField DataField="CANCELLATION_ID" HeaderText="Cancellation ID" ReadOnly="True" SortExpression="CANCELLATION_ID" />
                                    <asp:BoundField DataField="TICKET_ID" HeaderText="Ticket ID" SortExpression="TICKET_ID" />
                                    <asp:BoundField DataField="CANCELLATION_TIME" HeaderText="Cancellation Time" SortExpression="CANCELLATION_TIME" DataFormatString="{0:dd MMM yyyy hh:mm tt}" HtmlEncode="False" />
                                    <asp:BoundField DataField="CANCELLATION_REASON" HeaderText="Reason" SortExpression="CANCELLATION_REASON" />
                                    <asp:BoundField DataField="REFUND_AMOUNT" HeaderText="Refund Amount" SortExpression="REFUND_AMOUNT" DataFormatString="{0:N2}" HtmlEncode="False" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT * FROM "TICKET"'
                        UpdateCommand='UPDATE "TICKET" SET "BOOKING_ID" = :BOOKING_ID, "SEAT_ID" = :SEAT_ID, "CALCULATED_PRICE" = :CALCULATED_PRICE WHERE "TICKET_ID" = :TICKET_ID'
                        DeleteCommand='DELETE FROM "TICKET" WHERE "TICKET_ID" = :TICKET_ID'
                        OnDeleted="SqlDataSource1_Deleted">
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

                    <asp:SqlDataSource ID="SqlDataSourcePayment" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT * FROM "PAYMENT" ORDER BY "PAYMENT_ID" DESC'
                        UpdateCommand='UPDATE "PAYMENT" SET "BOOKING_ID" = :BOOKING_ID, "AMOUNT" = :AMOUNT, "METHOD" = :METHOD, "PAYMENT_DATE" = :PAYMENT_DATE WHERE "PAYMENT_ID" = :PAYMENT_ID'
                        DeleteCommand='DELETE FROM "PAYMENT" WHERE "PAYMENT_ID" = :PAYMENT_ID'
                        OnDeleted="SqlDataSourcePayment_Deleted"
                        OnUpdated="SqlDataSourcePayment_Updated">
                        <UpdateParameters>
                            <asp:Parameter Name="BOOKING_ID" Type="Decimal" />
                            <asp:Parameter Name="AMOUNT" Type="Decimal" />
                            <asp:Parameter Name="METHOD" Type="String" />
                            <asp:Parameter Name="PAYMENT_DATE" Type="DateTime" />
                            <asp:Parameter Name="PAYMENT_ID" Type="Decimal" />
                        </UpdateParameters>
                        <DeleteParameters>
                            <asp:Parameter Name="PAYMENT_ID" Type="Decimal" />
                        </DeleteParameters>
                    </asp:SqlDataSource>

                    <asp:SqlDataSource ID="SqlDataSourceCancellation" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT * FROM "CANCELLATION" ORDER BY "CANCELLATION_ID" DESC'
                        UpdateCommand='UPDATE "CANCELLATION" SET "TICKET_ID" = :TICKET_ID, "CANCELLATION_TIME" = :CANCELLATION_TIME, "CANCELLATION_REASON" = :CANCELLATION_REASON, "REFUND_AMOUNT" = :REFUND_AMOUNT WHERE "CANCELLATION_ID" = :CANCELLATION_ID'
                        DeleteCommand='DELETE FROM "CANCELLATION" WHERE "CANCELLATION_ID" = :CANCELLATION_ID'
                        OnDeleted="SqlDataSourceCancellation_Deleted">
                        <UpdateParameters>
                            <asp:Parameter Name="TICKET_ID" Type="Decimal" />
                            <asp:Parameter Name="CANCELLATION_TIME" Type="DateTime" />
                            <asp:Parameter Name="CANCELLATION_REASON" Type="String" />
                            <asp:Parameter Name="REFUND_AMOUNT" Type="Decimal" />
                            <asp:Parameter Name="CANCELLATION_ID" Type="Decimal" />
                        </UpdateParameters>
                        <DeleteParameters>
                            <asp:Parameter Name="CANCELLATION_ID" Type="Decimal" />
                        </DeleteParameters>
                    </asp:SqlDataSource>

                    <asp:SqlDataSource ID="dsUsers" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT "USER_ID", "FULL_NAME" FROM "USERS" ORDER BY "USER_ID"' />

                    <asp:SqlDataSource ID="dsShowtimes" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand="SELECT sh.&quot;SHOW_ID&quot;, (sh.&quot;SHOW_ID&quot; || ' - ' || m.&quot;TITLE&quot; || ' @ ' || TO_CHAR(sh.&quot;START_TIME&quot;, 'DD Mon YYYY HH:MI AM')) AS SHOW_LABEL FROM &quot;SHOWTIME&quot; sh LEFT JOIN &quot;MOVIE&quot; m ON m.&quot;MOVIE_ID&quot; = sh.&quot;MOVIE_ID&quot; ORDER BY sh.&quot;START_TIME&quot; DESC" />

                    <asp:SqlDataSource ID="dsSeats" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand="SELECT s.&quot;SEAT_ID&quot;, (s.&quot;SEAT_ID&quot; || ' - Hall ' || h.&quot;HALL_NUMBER&quot; || ' - ' || s.&quot;SEAT_ROW&quot; || s.&quot;SEAT_NUMBER&quot;) AS SEAT_LABEL FROM &quot;SEAT&quot; s LEFT JOIN &quot;HALL&quot; h ON h.&quot;HALL_ID&quot; = s.&quot;HALL_ID&quot; ORDER BY s.&quot;SEAT_ID&quot;" />
                </div>
            </main>
        </div>
    </form>
</body>
</html>




