<%@ Page Title="Visit Requests" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeFile="VisitRequests.aspx.cs" Inherits="EstateX.VisitRequests" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .card-box { background: #ffffff; border: 1px solid #e5e7eb; border-radius: 12px; padding: 22px; margin-bottom: 24px; }
        .visits-table { width: 100%; border-collapse: collapse; }
        .visits-table th { text-align: left; font-size: 11px; font-weight: 700; color: #6b7280; text-transform: uppercase; padding: 12px; border-bottom: 1px solid #e5e7eb; }
        .visits-table td { padding: 12px; font-size: 13.5px; border-bottom: 1px solid #f3f4f6; vertical-align: middle; }
        
        .visits-table th:last-child,
        .visits-table td:last-child {
            text-align: right;
            min-width: 225px;
            white-space: nowrap;
        }
        .actions-cell-wrapper {
            display: inline-flex;
            align-items: center;
            justify-content: flex-end;
            gap: 6px;
            white-space: nowrap;
        }
        .btn-action-approve {
            background-color: #eff6ff;
            color: #2563eb;
            border: 1px solid #bfdbfe;
            border-radius: 6px;
            padding: 6px 10px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            line-height: 1;
            transition: all 0.15s ease;
        }
        .btn-action-approve:hover { background-color: #2563eb; color: #ffffff; }
        .btn-action-reject {
            background-color: #fef2f2;
            color: #ef4444;
            border: 1px solid #fecaca;
            border-radius: 6px;
            padding: 6px 10px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            line-height: 1;
            transition: all 0.15s ease;
        }
        .btn-action-reject:hover { background-color: #ef4444; color: #ffffff; }
        .btn-action-view {
            background: none;
            border: none;
            cursor: pointer;
            color: #6b7280;
            padding: 6px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 4px;
            transition: all 0.15s ease;
        }
        .btn-action-view:hover { color: #111827; background-color: #f3f4f6; }

        .status-badge { padding: 4px 10px; border-radius: 12px; font-size: 11px; font-weight: 700; }
        .status-pending { background: #fef3c7; color: #92400e; }
        .status-approved { background: #d1fae5; color: #065f46; }
        .status-rejected { background: #fee2e2; color: #991b1b; }

        .action-panel { background: #f8fafc; border: 1px solid #bfdbfe; border-radius: 10px; padding: 18px; margin-bottom: 20px; }
        .form-input { padding: 8px 12px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 13px; width: 260px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminMainContent" runat="server">
    <asp:Literal ID="litAlert" runat="server" />

    <asp:Panel ID="pnlApproveModal" runat="server" Visible="false" CssClass="action-panel">
        <h3 style="font-size:15px; font-weight:800; color:#1e3a8a; margin-bottom:8px;">
            Approve Visit Request #<asp:Literal ID="litApproveVisitId" runat="server" /> &amp; Assign Agent
        </h3>
        <asp:HiddenField ID="hfApproveVisitId" runat="server" />
        <div style="display:flex; align-items:center; gap:12px; flex-wrap:wrap;">
            <div>
                <asp:TextBox ID="txtAssignedAgent" runat="server" CssClass="form-input" placeholder="Enter Assigned Agent Name (e.g. Vikram Desai)" />
                <asp:RequiredFieldValidator ID="rfvAgent" runat="server" ControlToValidate="txtAssignedAgent"
                    ErrorMessage="Agent name is required to approve." ValidationGroup="vgApproveVisit" Display="Dynamic" CssClass="val-error" />
            </div>
            <asp:Button ID="btnConfirmApprove" runat="server" Text="Confirm Approval" CssClass="btn-action-approve"
                style="padding:9px 16px;" ValidationGroup="vgApproveVisit" OnClick="btnConfirmApprove_Click" />
            <asp:Button ID="btnCancelApprove" runat="server" Text="Cancel" CssClass="btn-action-reject"
                style="padding:9px 14px;" CausesValidation="false" OnClick="btnCancelApprove_Click" />
        </div>
    </asp:Panel>

    <asp:Panel ID="pnlViewDetails" runat="server" Visible="false" CssClass="action-panel" style="border-color:#d1d5db;">
        <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:8px;">
            <h3 style="font-size:15px; font-weight:800;">Visit Booking Details</h3>
            <asp:Button ID="btnCloseDetails" runat="server" Text="Close" CssClass="btn-action-reject" CausesValidation="false" OnClick="btnCloseDetails_Click" />
        </div>
        <div style="font-size:13.5px; color:#374151; line-height:1.7;">
            <asp:Literal ID="litVisitDetailBody" runat="server" />
        </div>
    </asp:Panel>

    <div class="card-box">
        <h2 style="font-size:17px; font-weight:800; margin-bottom:16px;">Property Visit Requests</h2>
        <div style="overflow-x:auto;">
            <table class="visits-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>CUSTOMER</th>
                        <th>PROPERTY</th>
                        <th>VISIT DATE &amp; TIME</th>
                        <th>STATUS</th>
                        <th>ASSIGNED AGENT</th>
                        <th>ACTIONS</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptVisits" runat="server" OnItemCommand="rptVisits_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td>#<%# Eval("Id") %></td>
                                <td style="font-weight:600;"><%#: Eval("Customer") %></td>
                                <td><%#: Eval("Property") %></td>
                                <td><%# Eval("VisitDate", "{0:dd MMM yyyy, hh:mm tt}") %></td>
                                <td>
                                    <span class='status-badge status-<%# Eval("Status").ToString().ToLower() %>'><%#: Eval("Status") %></span>
                                </td>
                                <td><%#: string.IsNullOrEmpty(Eval("AssignedAgent") as string) ? "—" : Eval("AssignedAgent") %></td>
                                <td>
                                    <div class="actions-cell-wrapper">
                                        <asp:PlaceHolder ID="phPendingActions" runat="server" Visible='<%# Eval("Status").ToString() == "Pending" %>'>
                                            <asp:LinkButton ID="btnApprove" runat="server" CssClass="btn-action-approve"
                                                CommandName="OpenConfirmModal" CommandArgument='<%# Eval("Id") %>' CausesValidation="false">
                                                Approve
                                            </asp:LinkButton>
                                            <asp:LinkButton ID="btnReject" runat="server" CssClass="btn-action-reject"
                                                CommandName="RejectVisit" CommandArgument='<%# Eval("Id") %>' CausesValidation="false"
                                                OnClientClick="return confirm('Are you sure you want to reject this visit request?');">
                                                Reject
                                            </asp:LinkButton>
                                        </asp:PlaceHolder>

                                        <asp:LinkButton ID="btnViewVisit" runat="server" CssClass="btn-action-view"
                                            CommandName="ViewVisit" CommandArgument='<%# Eval("Id") %>' CausesValidation="false" title="View Details">
                                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                                                <circle cx="12" cy="12" r="3"></circle>
                                            </svg>
                                        </asp:LinkButton>

                                        <asp:LinkButton ID="btnDeleteVisit" runat="server" CssClass="btn-action-reject"
                                            CommandName="DeleteVisit" CommandArgument='<%# Eval("Id") %>' CausesValidation="false" title="Delete Record"
                                            OnClientClick="return confirm('Delete this visit request record permanently?');">
                                            Delete
                                        </asp:LinkButton>
                                    </div>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:PlaceHolder ID="phEmptyVisits" runat="server" Visible="false">
                        <tr>
                            <td colspan="7" style="text-align:center; padding:24px; color:#6b7280;">No property visit requests recorded yet.</td>
                        </tr>
                    </asp:PlaceHolder>
                </tbody>
            </table>
        </div>
    </div>
</asp:Content>
