<%@ Page Title="Sign In" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="EstateX.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .auth-box { max-width: 420px; margin: 40px auto; background: #ffffff; border: 1px solid #e5e7eb; border-radius: 12px; padding: 32px; }
        .auth-title { font-size: 22px; font-weight: 800; margin-bottom: 6px; color: #111827; }
        .auth-sub { font-size: 13px; color: #6b7280; margin-bottom: 22px; }
        .form-group { margin-bottom: 16px; }
        .form-group label { display: block; font-size: 12px; font-weight: 700; color: #374151; margin-bottom: 5px; }
        .form-control { width: 100%; height: 40px; border: 1px solid #d1d5db; border-radius: 6px; padding: 0 12px; font-size: 13.5px; }
        .btn-submit { width: 100%; height: 42px; background: #0052cc; color: #fff; border: none; border-radius: 6px; font-size: 14px; font-weight: 700; cursor: pointer; }
        .val-error { color: #dc2626; font-size: 11.5px; display: block; margin-top: 3px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="auth-box">
        <h1 class="auth-title">Sign In to EstateX</h1>
        <p class="auth-sub">Enter your email and password to access your account.</p>

        <asp:Literal ID="litLoginError" runat="server" />

        <div class="form-group">
            <label>Account Role</label>
            <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control">
                <asp:ListItem Value="Client" Text="Client / Property Buyer" />
                <asp:ListItem Value="Admin" Text="Administrator" />
            </asp:DropDownList>
        </div>

        <div class="form-group">
            <label>Email Address</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="name@example.com" />
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                ErrorMessage="Email is required." ValidationGroup="vgLogin" Display="Dynamic" CssClass="val-error" />
            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                ValidationExpression="^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$"
                ErrorMessage="Enter a valid email address." ValidationGroup="vgLogin" Display="Dynamic" CssClass="val-error" />
        </div>

        <div class="form-group">
            <label>Password</label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="••••••••" />
            <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPassword"
                ErrorMessage="Password is required." ValidationGroup="vgLogin" Display="Dynamic" CssClass="val-error" />
        </div>

        <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn-submit" ValidationGroup="vgLogin" OnClick="btnLogin_Click" />

        <div style="margin-top:16px; text-align:center; font-size:12.5px; color:#6b7280;">
            Don't have a client account? <a href="Register.aspx" style="color:#0052cc; font-weight:600;">Register here</a>
        </div>
    </div>
</asp:Content>
