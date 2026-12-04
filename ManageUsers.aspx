<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeFile="ManageUsers.aspx.cs" Inherits="EstateX.ManageUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .split-layout { display: grid; grid-template-columns: 340px 1fr; gap: 24px; align-items: start; }
        @media (max-width: 1000px) { .split-layout { grid-template-columns: 1fr; } }
        .card-box { background: #ffffff; border: 1px solid #e5e7eb; border-radius: 12px; padding: 22px; }
        .form-field { margin-bottom: 13px; }
        .form-field label { display: block; font-size: 12px; font-weight: 700; color: #374151; margin-bottom: 5px; }
        .form-input { width: 100%; padding: 8px 11px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 13px; }
        .btn-primary { background: #2563eb; color: #fff; border: none; padding: 9px 16px; border-radius: 6px; font-size: 13px; font-weight: 600; cursor: pointer; }
        .btn-secondary { background: #f3f4f6; color: #374151; border: 1px solid #d1d5db; padding: 9px 14px; border-radius: 6px; font-size: 13px; font-weight: 600; cursor: pointer; }
        .users-table { width: 100%; border-collapse: collapse; margin-top: 14px; }
        .users-table th { text-align: left; font-size: 11px; font-weight: 700; color: #6b7280; text-transform: uppercase; padding: 10px 12px; border-bottom: 1px solid #e5e7eb; }
        .users-table td { padding: 12px; font-size: 13.5px; border-bottom: 1px solid #f3f4f6; vertical-align: middle; }
        .badge-active { background: #d1fae5; color: #065f46; padding: 3px 9px; border-radius: 12px; font-size: 11px; font-weight: 700; }
        .badge-blocked { background: #fee2e2; color: #991b1b; padding: 3px 9px; border-radius: 12px; font-size: 11px; font-weight: 700; }
        .btn-toggle { background: #eff6ff; color: #2563eb; border: 1px solid #bfdbfe; padding: 4px 10px; border-radius: 5px; font-size: 12px; font-weight: 600; text-decoration: none; }
        .btn-del { background: #fef2f2; color: #dc2626; border: 1px solid #fecaca; padding: 4px 10px; border-radius: 5px; font-size: 12px; font-weight: 600; text-decoration: none; margin-left: 4px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminMainContent" runat="server">
    <asp:Literal ID="litAlert" runat="server" />

    <div class="split-layout">
        <div class="card-box">
            <h2 style="font-size:16px; font-weight:800; margin-bottom:14px;">
                <asp:Literal ID="litUserFormTitle" runat="server" Text="Add Client User" />
            </h2>
            <asp:HiddenField ID="hfEditUserId" runat="server" />

            <div class="form-field">
                <label>Full Name <span style="color:#dc2626;">*</span></label>
                <asp:TextBox ID="txtUserName" runat="server" CssClass="form-input" placeholder="Rohan Mehta" />
                <asp:RequiredFieldValidator ID="rfvUName" runat="server" ControlToValidate="txtUserName"
                    ErrorMessage="Full name is required." ValidationGroup="vgUser" Display="Dynamic" CssClass="val-error" />
            </div>

            <div class="form-field">
                <label>Email Address <span style="color:#dc2626;">*</span></label>
                <asp:TextBox ID="txtUserEmail" runat="server" CssClass="form-input" placeholder="rohan@example.com" />
                <asp:RequiredFieldValidator ID="rfvUEmail" runat="server" ControlToValidate="txtUserEmail"
                    ErrorMessage="Email is required." ValidationGroup="vgUser" Display="Dynamic" CssClass="val-error" />
                <asp:RegularExpressionValidator ID="revUEmail" runat="server" ControlToValidate="txtUserEmail"
                    ValidationExpression="^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$"
                    ErrorMessage="Invalid email format." ValidationGroup="vgUser" Display="Dynamic" CssClass="val-error" />
            </div>

            <div class="form-field">
                <label>Phone Number <span style="color:#dc2626;">*</span></label>
                <asp:TextBox ID="txtUserPhone" runat="server" CssClass="form-input" placeholder="+91 9876543210" />
                <asp:RequiredFieldValidator ID="rfvUPhone" runat="server" ControlToValidate="txtUserPhone"
                    ErrorMessage="Phone number is required." ValidationGroup="vgUser" Display="Dynamic" CssClass="val-error" />
                <asp:RegularExpressionValidator ID="revUPhone" runat="server" ControlToValidate="txtUserPhone"
                    ValidationExpression="^(\+91[\-\s]?)?[6-9]\d{9}$"
                    ErrorMessage="Enter a valid 10-digit Indian phone number." ValidationGroup="vgUser" Display="Dynamic" CssClass="val-error" />
            </div>

            <div class="form-field">
                <label>Password <span style="color:#6b7280; font-weight:400;">(min. 6 chars; defaults to user123)</span></label>
                <asp:TextBox ID="txtUserPassword" runat="server" CssClass="form-input" placeholder="user123" />
                <asp:RegularExpressionValidator ID="revUPass" runat="server" ControlToValidate="txtUserPassword"
                    ValidationExpression="^.{6,50}$"
                    ErrorMessage="Password must be between 6 and 50 characters." ValidationGroup="vgUser" Display="Dynamic" CssClass="val-error" />
            </div>

            <div class="form-field">
                <label>Account Status</label>
                <asp:DropDownList ID="ddlUserStatus" runat="server" CssClass="form-input">
                    <asp:ListItem Value="Active" Text="Active" />
                    <asp:ListItem Value="Blocked" Text="Blocked" />
                </asp:DropDownList>
            </div>

            <div style="display:flex; gap:8px; margin-top:14px;">
                <asp:Button ID="btnSaveUser" runat="server" Text="Save User" CssClass="btn-primary"
                    ValidationGroup="vgUser" OnClick="btnSaveUser_Click" />
                <asp:Button ID="btnCancelUserEdit" runat="server" Text="Reset" CssClass="btn-secondary"
                    CausesValidation="false" OnClick="btnCancelUserEdit_Click" />
            </div>
        </div>

        <div class="card-box">
            <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:12px;">
                <h2 style="font-size:17px; font-weight:800;">Registered Clients</h2>
                <div style="display:flex; gap:8px;">
                    <asp:TextBox ID="txtSearchUser" runat="server" placeholder="Search name or email..." style="padding:7px 12px; border:1px solid #d1d5db; border-radius:6px; font-size:13px;" />
                    <asp:Button ID="btnSearchUser" runat="server" Text="Search" CssClass="btn-toggle" CausesValidation="false" OnClick="btnSearchUser_Click" />
                </div>
            </div>

            <div style="overflow-x:auto;">
                <table class="users-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Full Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Status</th>
                            <th style="text-align:right; white-space:nowrap;">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand">
                            <ItemTemplate>
                                <tr>
                                    <td>#<%# Eval("UserId") %></td>
                                    <td style="font-weight:700;"><%#: Eval("FullName") %></td>
                                    <td><%#: Eval("Email") %></td>
                                    <td><%#: Eval("Phone") %></td>
                                    <td>
                                        <span class='badge-<%# Eval("Status").ToString().ToLower() %>'><%#: Eval("Status") %></span>
                                    </td>
                                    <td style="text-align:right; white-space:nowrap;">
                                        <asp:LinkButton ID="btnEditUser" runat="server" CssClass="btn-toggle"
                                            CommandName="EditUser" CommandArgument='<%# Eval("UserId") %>' CausesValidation="false">Edit</asp:LinkButton>
                                        <asp:LinkButton ID="btnToggleStatus" runat="server" CssClass="btn-toggle" style="margin-left:4px;"
                                            CommandName="ToggleStatus" CommandArgument='<%# Eval("UserId") + "|" + Eval("Status") %>' CausesValidation="false">
                                            <%# Eval("Status").ToString() == "Active" ? "Block" : "Activate" %>
                                        </asp:LinkButton>
                                        <asp:LinkButton ID="btnDeleteUser" runat="server" CssClass="btn-del"
                                            CommandName="DeleteUser" CommandArgument='<%# Eval("UserId") %>' CausesValidation="false"
                                            OnClientClick="return confirm('Delete this user and all their visit requests?');">Delete</asp:LinkButton>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                        <asp:PlaceHolder ID="phEmptyUsers" runat="server" Visible="false">
                            <tr>
                                <td colspan="6" style="text-align:center; padding:24px; color:#6b7280;">No matching users found.</td>
                            </tr>
                        </asp:PlaceHolder>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</asp:Content>
