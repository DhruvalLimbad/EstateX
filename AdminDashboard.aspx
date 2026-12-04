<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeFile="AdminDashboard.aspx.cs" Inherits="EstateX.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .kpi-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 28px; }
        @media (max-width: 1000px) { .kpi-grid { grid-template-columns: repeat(2, 1fr); } }
        @media (max-width: 550px) { .kpi-grid { grid-template-columns: 1fr; } }
        .kpi-card { background: #ffffff; border: 1px solid #e5e7eb; border-radius: 12px; padding: 20px; }
        .kpi-label { font-size: 12.5px; font-weight: 600; color: #6b7280; margin-bottom: 8px; }
        .kpi-value { font-size: 28px; font-weight: 800; color: #111827; }
        .panel-card { background: #ffffff; border: 1px solid #e5e7eb; border-radius: 12px; padding: 22px; }
        .data-table { width: 100%; border-collapse: collapse; margin-top: 14px; }
        .data-table th { text-align: left; font-size: 11px; font-weight: 700; color: #6b7280; text-transform: uppercase; padding: 10px 12px; border-bottom: 1px solid #e5e7eb; }
        .data-table td { padding: 12px; font-size: 13.5px; border-bottom: 1px solid #f3f4f6; }
        .badge { padding: 3px 8px; border-radius: 12px; font-size: 11px; font-weight: 700; }
        .badge-pending { background: #fef3c7; color: #92400e; }
        .badge-approved { background: #d1fae5; color: #065f46; }
        .badge-rejected { background: #fee2e2; color: #991b1b; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminMainContent" runat="server">
    <div class="kpi-grid">
        <div class="kpi-card">
            <div class="kpi-label">Total Properties</div>
            <div class="kpi-value"><asp:Literal ID="litTotalProperties" runat="server" Text="0" /></div>
        </div>
        <div class="kpi-card">
            <div class="kpi-label">Active Users</div>
            <div class="kpi-value"><asp:Literal ID="litActiveUsers" runat="server" Text="0" /></div>
        </div>
        <div class="kpi-card">
            <div class="kpi-label">Pending Visits</div>
            <div class="kpi-value"><asp:Literal ID="litPendingVisits" runat="server" Text="0" /></div>
        </div>
        <div class="kpi-card">
            <div class="kpi-label">Property Categories</div>
            <div class="kpi-value"><asp:Literal ID="litTotalCategories" runat="server" Text="0" /></div>
        </div>
    </div>

    <div class="panel-card">
        <div style="display:flex; justify-content:space-between; align-items:center;">
            <h2 style="font-size:16px; font-weight:700;">Recent Visit Booking Requests</h2>
            <a href="VisitRequests.aspx" style="font-size:12.5px; color:#2563eb; font-weight:600; text-decoration:none;">Manage All &rarr;</a>
        </div>

        <div style="overflow-x:auto;">
            <table class="data-table">
                <thead>
                    <tr>
                        <th>Customer</th>
                        <th>Property</th>
                        <th>Visit Date</th>
                        <th>Status</th>
                        <th>Assigned Agent</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptRecentVisits" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td style="font-weight:600;"><%#: Eval("Customer") %></td>
                                <td><%#: Eval("Property") %></td>
                                <td><%# Eval("VisitDate", "{0:dd MMM yyyy, hh:mm tt}") %></td>
                                <td>
                                    <span class='badge badge-<%# Eval("Status").ToString().ToLower() %>'><%#: Eval("Status") %></span>
                                </td>
                                <td><%#: string.IsNullOrEmpty(Eval("AssignedAgent") as string) ? "—" : Eval("AssignedAgent") %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:PlaceHolder ID="phEmptyRecent" runat="server" Visible="false">
                        <tr>
                            <td colspan="5" style="text-align:center; padding:20px; color:#6b7280;">No visit requests found.</td>
                        </tr>
                    </asp:PlaceHolder>
                </tbody>
            </table>
        </div>
    </div>
</asp:Content>
