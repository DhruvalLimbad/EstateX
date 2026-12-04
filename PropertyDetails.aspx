<%@ Page Title="Property Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="PropertyDetails.aspx.cs" Inherits="EstateX.PropertyDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .details-grid { display: grid; grid-template-columns: 1.5fr 1fr; gap: 28px; }
        @media (max-width: 850px) { .details-grid { grid-template-columns: 1fr; } }
        .prop-banner { width: 100%; height: 380px; object-fit: cover; border-radius: 12px; border: 1px solid #e5e7eb; margin-bottom: 20px; }
        .booking-card { background: #f8fafc; border: 1px solid #e5e7eb; border-radius: 12px; padding: 24px; }
        .form-field { margin-bottom: 14px; }
        .form-field label { display: block; font-size: 12px; font-weight: 700; color: #374151; margin-bottom: 5px; }
        .form-input { width: 100%; padding: 9px 12px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 13.5px; background: #fff; }
        .btn-book { width: 100%; background: #0052cc; color: #fff; border: none; padding: 11px; border-radius: 6px; font-size: 14px; font-weight: 700; cursor: pointer; }
        .btn-book:hover { background: #0043a8; }
        .val-error { color: #dc2626; font-size: 11.5px; display: block; margin-top: 3px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="details-grid">
        <div>
            <asp:Image ID="imgProperty" runat="server" CssClass="prop-banner" />
            <span style="display:inline-block; background:#eff6ff; color:#2563eb; padding:4px 10px; border-radius:4px; font-size:12px; font-weight:700; margin-bottom:8px;">
                <asp:Literal ID="litCategory" runat="server" /> &bull; <asp:Literal ID="litListingType" runat="server" />
            </span>
            <h1 style="font-size:28px; font-weight:800; color:#111827; margin-bottom:6px;"><asp:Literal ID="litTitle" runat="server" /></h1>
            <p style="font-size:14px; color:#6b7280; margin-bottom:16px;"><asp:Literal ID="litLocation" runat="server" /></p>
            <div style="font-size:24px; font-weight:800; color:#0052cc; margin-bottom:20px;" <asp:Literal ID="litPrice" runat="server" /></div>
        </div>

        <div class="booking-card">
            <h3 style="font-size:18px; font-weight:800; margin-bottom:6px;">Schedule a Property Visit</h3>
            <p style="font-size:12.5px; color:#6b7280; margin-bottom:18px;">Select your preferred date and time slot.</p>

            <asp:Literal ID="litBookingMsg" runat="server" />

            <asp:PlaceHolder ID="phUnavailableNotice" runat="server" Visible="false">
                <div style="background:#fef2f2; border:1px solid #fecaca; color:#991b1b; padding:12px; border-radius:8px; font-size:13px; margin-bottom:12px;">
                    This property is currently not available for new visit bookings.
                </div>
            </asp:PlaceHolder>

            <asp:PlaceHolder ID="phLoginPrompt" runat="server" Visible="false">
                <div style="background:#fffbeb; border:1px solid #fde68a; color:#92400e; padding:12px; border-radius:8px; font-size:13px; margin-bottom:12px;">
                    Please <a href="Login.aspx" style="font-weight:700; color:#0052cc;">Sign In</a> or <a href="Register.aspx" style="font-weight:700; color:#0052cc;">Register</a> as a client to book a property visit.
                </div>
            </asp:PlaceHolder>

            <asp:PlaceHolder ID="phBookingForm" runat="server">
                <div class="form-field">
                    <label>Preferred Visit Date &amp; Time <span style="color:#dc2626;">*</span></label>
                    <asp:TextBox ID="txtVisitDateTime" runat="server" TextMode="DateTimeLocal" CssClass="form-input" />
                    <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtVisitDateTime"
                        ErrorMessage="Please select a visit date and time." ValidationGroup="vgBookVisit" Display="Dynamic" CssClass="val-error" />
                </div>

                <div class="form-field">
                    <label>Notes / Special Instructions</label>
                    <asp:TextBox ID="txtNotes" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-input" placeholder="Any specific time preference or questions..." />
                </div>

                <asp:Button ID="btnBookVisit" runat="server" Text="Submit Visit Request" CssClass="btn-book"
                    ValidationGroup="vgBookVisit" OnClick="btnBookVisit_Click" />
            </asp:PlaceHolder>
        </div>
    </div>
</asp:Content>
