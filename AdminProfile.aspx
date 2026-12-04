<%@ Page Title="Admin Profile" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeFile="AdminProfile.aspx.cs" Inherits="EstateX.AdminProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .profile-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 24px; }
        @media (max-width: 850px) { .profile-grid { grid-template-columns: 1fr; } }
        .card-box { background: #ffffff; border: 1px solid #e5e7eb; border-radius: 12px; padding: 24px; }
        .form-field { margin-bottom: 14px; }
        .form-field label { display: block; font-size: 12px; font-weight: 700; color: #374151; margin-bottom: 5px; }
        .form-input { width: 100%; padding: 9px 12px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 13.5px; }
        .btn-primary { background: #2563eb; color: #fff; border: none; padding: 10px 18px; border-radius: 6px; font-size: 13.5px; font-weight: 600; cursor: pointer; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminMainContent" runat="server">
    <asp:Literal ID="litAlert" runat="server" />

    <div class="profile-grid">
        <div class="card-box">
            <h2 style="font-size:16px; font-weight:800; margin-bottom:16px;">Personal Information</h2>

            <div class="form-field">
                <label>Full Name <span style="color:#dc2626;">*</span></label>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-input" />
                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtFullName"
                    ErrorMessage="Full name is required." ValidationGroup="vgProfile" Display="Dynamic" CssClass="val-error" />
            </div>

            <div class="form-field">
                <label>Email Address <span style="color:#dc2626;">*</span></label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" />
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                    ErrorMessage="Email is required." ValidationGroup="vgProfile" Display="Dynamic" CssClass="val-error" />
                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                    ValidationExpression="^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$"
                    ErrorMessage="Invalid email format." ValidationGroup="vgProfile" Display="Dynamic" CssClass="val-error" />
            </div>

            <div class="form-field">
                <label>Phone Number <span style="color:#dc2626;">*</span></label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-input" />
                <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone"
                    ErrorMessage="Phone number is required." ValidationGroup="vgProfile" Display="Dynamic" CssClass="val-error" />
                <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone"
                    ValidationExpression="^(\+91[\-\s]?)?[6-9]\d{9}$"
                    ErrorMessage="Enter a valid 10-digit Indian mobile number." ValidationGroup="vgProfile" Display="Dynamic" CssClass="val-error" />
            </div>

            <asp:Button ID="btnUpdateProfile" runat="server" Text="Save Profile" CssClass="btn-primary"
                ValidationGroup="vgProfile" OnClick="btnUpdateProfile_Click" />
        </div>

        <div class="card-box">
            <h2 style="font-size:16px; font-weight:800; margin-bottom:16px;">Security &amp; Password</h2>

            <div class="form-field">
                <label>New Password (min. 6 characters) <span style="color:#dc2626;">*</span></label>
                <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-input" />
                <asp:RequiredFieldValidator ID="rfvNewPass" runat="server" ControlToValidate="txtNewPassword"
                    ErrorMessage="New password is required." ValidationGroup="vgPassword" Display="Dynamic" CssClass="val-error" />
                <asp:RegularExpressionValidator ID="revNewPass" runat="server" ControlToValidate="txtNewPassword"
                    ValidationExpression="^.{6,50}$"
                    ErrorMessage="Password must be between 6 and 50 characters." ValidationGroup="vgPassword" Display="Dynamic" CssClass="val-error" />
            </div>

            <div class="form-field">
                <label>Confirm New Password <span style="color:#dc2626;">*</span></label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-input" />
                <asp:RequiredFieldValidator ID="rfvConfPass" runat="server" ControlToValidate="txtConfirmPassword"
                    ErrorMessage="Please confirm your new password." ValidationGroup="vgPassword" Display="Dynamic" CssClass="val-error" />
                <asp:CompareValidator ID="cvPasswords" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtNewPassword"
                    ErrorMessage="Passwords do not match." ValidationGroup="vgPassword" Display="Dynamic" CssClass="val-error" />
            </div>

            <asp:Button ID="btnChangePassword" runat="server" Text="Update Password" CssClass="btn-primary"
                ValidationGroup="vgPassword" OnClick="btnChangePassword_Click" />
        </div>
    </div>
</asp:Content>
