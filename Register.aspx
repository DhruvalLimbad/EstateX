<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="EstateX.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .auth-box { max-width: 440px; margin: 36px auto; background: #ffffff; border: 1px solid #e5e7eb; border-radius: 12px; padding: 32px; }
        .auth-title { font-size: 22px; font-weight: 800; margin-bottom: 6px; color: #111827; }
        .form-group { margin-bottom: 14px; }
        .form-group label { display: block; font-size: 12px; font-weight: 700; color: #374151; margin-bottom: 5px; }
        .form-control { width: 100%; height: 40px; border: 1px solid #d1d5db; border-radius: 6px; padding: 0 12px; font-size: 13.5px; }
        .btn-submit { width: 100%; height: 42px; background: #0052cc; color: #fff; border: none; border-radius: 6px; font-size: 14px; font-weight: 700; cursor: pointer; }
        .val-error { color: #dc2626; font-size: 11.5px; display: block; margin-top: 3px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="auth-box">
        <h1 class="auth-title">Create Client Account</h1>
        <p style="font-size:13px; color:#6b7280; margin-bottom:20px;">Register to schedule property visits.</p>

        <asp:Literal ID="litRegMsg" runat="server" />

        <div class="form-group">
            <label>Full Name</label>
            <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Rohan Mehta" />
            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtFullName"
                ErrorMessage="Full Name is required." ValidationGroup="vgReg" Display="Dynamic" CssClass="val-error" />
        </div>

        <div class="form-group">
            <label>Email Address</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="rohan@example.com" />
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                ErrorMessage="Email is required." ValidationGroup="vgReg" Display="Dynamic" CssClass="val-error" />
            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                ValidationExpression="^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$"
                ErrorMessage="Invalid email format." ValidationGroup="vgReg" Display="Dynamic" CssClass="val-error" />
        </div>

        <div class="form-group">
            <label>Phone Number (10-digit Indian Mobile)</label>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="+91 9876543210" />
            <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone"
                ErrorMessage="Phone number is required." ValidationGroup="vgReg" Display="Dynamic" CssClass="val-error" />
            <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone"
                ValidationExpression="^(\+91[\-\s]?)?[6-9]\d{9}$"
                ErrorMessage="Enter a valid 10-digit Indian phone number." ValidationGroup="vgReg" Display="Dynamic" CssClass="val-error" />
        </div>

        <div class="form-group">
            <label>Password (min. 6 characters)</label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" />
            <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPassword"
                ErrorMessage="Password is required." ValidationGroup="vgReg" Display="Dynamic" CssClass="val-error" />
            <asp:RegularExpressionValidator ID="revPass" runat="server" ControlToValidate="txtPassword"
                ValidationExpression="^.{6,50}$"
                ErrorMessage="Password must be between 6 and 50 characters." ValidationGroup="vgReg" Display="Dynamic" CssClass="val-error" />
        </div>

        <div class="form-group">
            <label>Confirm Password</label>
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" />
            <asp:CompareValidator ID="cvPass" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword"
                ErrorMessage="Passwords do not match." ValidationGroup="vgReg" Display="Dynamic" CssClass="val-error" />
        </div>

        <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn-submit" ValidationGroup="vgReg" OnClick="btnRegister_Click" />
    </div>
</asp:Content>
