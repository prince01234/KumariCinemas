<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="User.aspx.cs" Inherits="KumariCinema.User" %>
<%@ Register Src="~/Sidebar.ascx" TagPrefix="uc" TagName="Sidebar" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Details - Kumari Cinemas</title>
    <link href="Site.css?v=2" rel="stylesheet" type="text/css" />
    <style>
        .modal-overlay {
            position: fixed;
            inset: 0;
            background: rgba(8, 25, 53, 0.50);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 9999;
        }

        .modal-box {
            background: #fff;
            border-radius: 18px;
            padding: 32px 28px 24px;
            max-width: 460px;
            width: 92%;
            box-shadow: 0 24px 64px rgba(8, 25, 53, 0.22);
            animation: modalIn .18s ease;
        }

        @keyframes modalIn {
            from { transform: scale(.94); opacity: 0; }
            to   { transform: scale(1);  opacity: 1; }
        }

        .modal-icon {
            font-size: 36px;
            margin-bottom: 10px;
        }

        .modal-title {
            font-size: 18px;
            font-weight: 700;
            color: #0f2040;
            margin-bottom: 8px;
        }

        .modal-body {
            font-size: 14px;
            color: #4a5568;
            line-height: 1.65;
            margin-bottom: 26px;
        }

        .modal-actions {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
        }

        .modal-cancel {
            background: #eef3fa;
            color: #10213f;
            border: none;
            border-radius: 9px;
            padding: 9px 20px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }

        .modal-cancel:hover { background: #dce8f8; }

        .modal-confirm-delete {
            background: #e53e3e;
            color: #fff;
            border: none;
            border-radius: 9px;
            padding: 9px 20px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }

        .modal-confirm-delete:hover { background: #c53030; }

        .modal-confirm-force {
            background: #dd6b20;
            color: #fff;
            border: none;
            border-radius: 9px;
            padding: 9px 20px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }

        .modal-confirm-force:hover { background: #b7521a; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="wrapper">
            <uc:Sidebar ID="Sidebar1" runat="server" />

            <main class="main-content">
                <section class="page-header">
                    <div>
                        <h1>User Details</h1>
                    </div>
                </section>

                <div class="content-area">
                    <section class="input-form user-input-form">
                        <h2 class="section-title">Add New User</h2>

                        <div class="form-grid user-form-grid">
                            <div class="field user-field">
                                <span class="field-label">User ID <span class="required-mark">*</span></span>
                                <asp:TextBox ID="txtUserId" runat="server" CssClass="form-input user-input" TextMode="Number" placeholder="Enter User ID"></asp:TextBox>
                            </div>
                            <div class="field user-field">
                                <span class="field-label">Full Name <span class="required-mark">*</span></span>
                                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-input user-input" placeholder="Enter full name"></asp:TextBox>
                            </div>
                            <div class="field user-field">
                                <span class="field-label">Email <span class="required-mark">*</span></span>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input user-input" TextMode="Email" placeholder="Enter email"></asp:TextBox>
                            </div>
                            <div class="field user-field">
                                <span class="field-label">Phone</span>
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-input user-input" TextMode="Phone" placeholder="Enter phone number"></asp:TextBox>
                            </div>
                            <div class="field user-field">
                                <span class="field-label">Password Hash</span>
                                <asp:TextBox ID="txtPasswordHash" runat="server" CssClass="form-input user-input" TextMode="Password" placeholder="Enter password"></asp:TextBox>
                            </div>
                        </div>

                        <div class="form-actions">
                            <asp:LinkButton ID="btnInsert" runat="server" CssClass="btn-insert" OnClick="btnInsert_Click">Insert</asp:LinkButton>
                            <asp:LinkButton ID="btnCancel" runat="server" CssClass="btn-cancel" OnClick="btnCancel_Click" CausesValidation="false">Cancel</asp:LinkButton>
                        </div>

                        <asp:Label ID="lblMessage" runat="server" CssClass="message-label" />
                    </section>

                    <section class="table-card">
                        <div class="table-head">
                            <div>
                                <h2 class="table-title">User Directory</h2>
                            </div>
                        </div>

                        <div class="table-shell">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                                DataKeyNames="USER_ID" DataSourceID="SqlDataSource1" CssClass="grid-view"
                                AllowPaging="True" PageSize="8" PagerStyle-CssClass="grid-pager"
                                OnRowDataBound="GridView1_RowDataBound" OnRowCommand="GridView1_RowCommand"
                                EmptyDataText="No user records are available yet.">
                                <Columns>
                                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" EditText="✎" DeleteText="🗑" />
                                    <asp:TemplateField HeaderText="Force Delete">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="btnForceDelete" runat="server" CommandName="ForceDelete" CommandArgument='<%# Eval("USER_ID") %>' Text="⚠" ToolTip="Force delete user with related bookings/tickets" CausesValidation="false" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="USER_ID" HeaderText="User ID" ReadOnly="True" SortExpression="USER_ID" />
                                    <asp:BoundField DataField="FULL_NAME" HeaderText="Full Name" SortExpression="FULL_NAME" />
                                    <asp:BoundField DataField="EMAIL" HeaderText="Email" SortExpression="EMAIL" />
                                    <asp:BoundField DataField="PHONE" HeaderText="Phone" SortExpression="PHONE" />
                                    <asp:BoundField DataField="PASSWORD_HASH" HeaderText="Password Hash" SortExpression="PASSWORD_HASH" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                        SelectCommand='SELECT * FROM "USERS"'
                        InsertCommand='INSERT INTO "USERS" ("USER_ID", "FULL_NAME", "EMAIL", "PHONE", "PASSWORD_HASH") VALUES (:USER_ID, :FULL_NAME, :EMAIL, :PHONE, :PASSWORD_HASH)'
                        UpdateCommand='UPDATE "USERS" SET "FULL_NAME" = :FULL_NAME, "EMAIL" = :EMAIL, "PHONE" = :PHONE, "PASSWORD_HASH" = :PASSWORD_HASH WHERE "USER_ID" = :USER_ID'
                        DeleteCommand='DELETE FROM "USERS" WHERE "USER_ID" = :USER_ID'
                        OnDeleted="SqlDataSource1_Deleted">
                        <InsertParameters>
                            <asp:Parameter Name="USER_ID" Type="Decimal" />
                            <asp:Parameter Name="FULL_NAME" Type="String" />
                            <asp:Parameter Name="EMAIL" Type="String" />
                            <asp:Parameter Name="PHONE" Type="String" />
                            <asp:Parameter Name="PASSWORD_HASH" Type="String" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="FULL_NAME" Type="String" />
                            <asp:Parameter Name="EMAIL" Type="String" />
                            <asp:Parameter Name="PHONE" Type="String" />
                            <asp:Parameter Name="PASSWORD_HASH" Type="String" />
                            <asp:Parameter Name="USER_ID" Type="Decimal" />
                        </UpdateParameters>
                        <DeleteParameters>
                            <asp:Parameter Name="USER_ID" Type="Decimal" />
                        </DeleteParameters>
                    </asp:SqlDataSource>
                </div>
            </main>
        </div>

        <%-- Confirm Delete Modal --%>
        <div id="confirmModal" class="modal-overlay" style="display:none;">
            <div class="modal-box">
                <div id="modalIcon" class="modal-icon">🗑️</div>
                <h3 id="modalTitle" class="modal-title">Confirm Delete</h3>
                <p id="modalMessage" class="modal-body"></p>
                <div class="modal-actions">
                    <button type="button" class="modal-cancel" onclick="hideDeleteModal()">Cancel</button>
                    <button type="button" id="modalConfirmBtn" class="modal-confirm-delete" onclick="confirmDeleteAction()">Delete</button>
                </div>
            </div>
        </div>

    </form>

    <script type="text/javascript">
        var _pendingDeleteBtn = null;

        function showDeleteModal(btn, isForce) {
            _pendingDeleteBtn = btn;

            if (isForce) {
                document.getElementById('modalIcon').innerText = '⚠️';
                document.getElementById('modalTitle').innerText = 'Force Delete User';
                document.getElementById('modalMessage').innerText =
                    'This will permanently delete this user AND all their related bookings and tickets. This action cannot be undone.';
                document.getElementById('modalConfirmBtn').className = 'modal-confirm-force';
                document.getElementById('modalConfirmBtn').innerText = 'Force Delete';
            } else {
                document.getElementById('modalIcon').innerText = '🗑️';
                document.getElementById('modalTitle').innerText = 'Delete User';
                document.getElementById('modalMessage').innerText =
                    'Are you sure you want to delete this user? This will fail if they have related bookings or tickets.';
                document.getElementById('modalConfirmBtn').className = 'modal-confirm-delete';
                document.getElementById('modalConfirmBtn').innerText = 'Delete';
            }

            document.getElementById('confirmModal').style.display = 'flex';
            return false;
        }

        function hideDeleteModal() {
            document.getElementById('confirmModal').style.display = 'none';
            _pendingDeleteBtn = null;
        }

        function confirmDeleteAction() {
            document.getElementById('confirmModal').style.display = 'none';
            if (_pendingDeleteBtn) {
                var btn = _pendingDeleteBtn;
                _pendingDeleteBtn = null;
                btn.onclick = null;
                btn.click();
            }
        }

        // Close modal on overlay click
        document.getElementById('confirmModal').addEventListener('click', function (e) {
            if (e.target === this) hideDeleteModal();
        });
    </script>
</body>
</html>


































































































