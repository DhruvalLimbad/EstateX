<%@ Page Title="My Visits" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="MyBookings.aspx.cs" Inherits="EstateX.MyBookings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .bookings-card { background: #ffffff; border: 1px solid #e5e7eb; border-radius: 12px; padding: 24px; }
        .bookings-table { width: 100%; border-collapse: collapse; margin-top: 16px; }
        .bookings-table th { text-align: left; font-size: 11px; font-weight: 700; color: #6b7280; text-transform: uppercase; padding: 12px; border-bottom: 1px solid #e5e7eb; }
        .bookings-table td { padding: 12px; font-size: 13.5px; border-bottom: 1px solid #f3f4f6; vertical-align: middle; }
        .badge { padding: 4px 10px; border-radius: 12px; font-size: 11px; font-weight: 700; }
        .badge-pending { background: #fef3c7; color: #92400e; }
        .badge-approved { background: #d1fae5; color: #065f46; }
        .badge-rejected { background: #fee2e2; color: #991b1b; }
        .btn-cancel { background: #fef2f2; color: #dc2626; border: 1px solid #fecaca; padding: 5px 12px; border-radius: 6px; font-size: 12px; font-weight: 600; text-decoration: none; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Literal ID="litAlert" runat="server" />
    <div class="bookings-card">
        <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:12px;">
            <div>
                <h1 style="font-size:22px; font-weight:800;">My Scheduled Property Visits</h1>
                <p style="font-size:13px; color:#6b7280;">View your booking approval status and assigned property agent.</p>
            </div>
            <a href="PropertyList.aspx" style="background:#0052cc; color:#fff; padding:8px 16px; border-radius:6px; font-size:13px; font-weight:600; text-decoration:none;">+ Book Another Visit</a>
        </div>

        <div style="overflow-x:auto;">
            <table class="bookings-table">
                <thead>
                    <tr>
                        <th>Booking ID</th>
                        <th>Property</th>
                        <th>Location</th>
                        <th>Date &amp; Time</th>
                        <th>Status</th>
                        <th>Assigned Agent</th>
                        <th style="text-align:right;">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptMyVisits" runat="server" OnItemCommand="rptMyVisits_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td>#<%# Eval("VisitId") %></td>
                                <td style="font-weight:700;"><a href='PropertyDetails.aspx?id=<%# Eval("PropertyId") %>' style="color:#0052cc; text-decoration:none;"><%#: Eval("Title") %></a></td>
                                <td><%#: Eval("Location") %></td>
                                <td><%# Eval("VisitDateTime", "{0:dd MMM yyyy, hh:mm tt}") %></td>
                                <td><span class='badge badge-<%# Eval("Status").ToString().ToLower() %>'><%#: Eval("Status") %></span></td>
                                <td><%#: string.IsNullOrEmpty(Eval("AssignedAgent") as string) ? "Awaiting assignment" : Eval("AssignedAgent") %></td>
                                <td style="text-align:right;">
                                    <asp:LinkButton ID="btnCancelVisit" runat="server" CssClass="btn-cancel"
                                        Visible='<%# Eval("Status").ToString() == "Pending" %>'
                                        CommandName="CancelBooking" CommandArgument='<%# Eval("VisitId") %>' CausesValidation="false"
                                        OnClientClick="return confirm('Cancel this visit request?');">Cancel</asp:LinkButton>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:PlaceHolder ID="phEmptyMyVisits" runat="server" Visible="false">
                        <tr>
                            <td colspan="7" style="text-align:center; padding:24px; color:#6b7280;">You have not scheduled any property visits yet.</td>
                        </tr>
                    </asp:PlaceHolder>
                </tbody>
            </table>
        </div>
    </div>
</asp:Content>
