<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Security check: Ensure user is logged in
    String userPhone = (String) session.getAttribute("userPhone");
    if (userPhone == null) {
        response.sendRedirect("login.html");
        return;
    }

    // Fetch current user details from session for the forms
    String fullName = (String) session.getAttribute("userName");
    String email = (String) session.getAttribute("userEmail");
%>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Account Settings | MergeMatrixPro</title>
    
    <link rel="stylesheet" href="assets/css/style-liberty.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    
    <style>
        body { background-color: #f8f9fa; }
        .settings-wrapper { margin-top: 100px; margin-bottom: 50px; }
        
        /* Sidebar Styling */
        .settings-sidebar { background: #fff; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); overflow: hidden; }
        .settings-nav .nav-link { 
            color: #555; 
            padding: 15px 20px; 
            border-left: 4px solid transparent; 
            transition: 0.3s; 
            cursor: pointer;
            display: flex;
            align-items: center;
            font-weight: 500;
        }
        .settings-nav .nav-link:hover { background: #fdfdfd; color: var(--primary); }
        .settings-nav .nav-link.active { 
            background: #fff5f5; 
            color: var(--primary); 
            border-left-color: var(--primary); 
            font-weight: 700; 
        }

        /* Content Area Styling */
        .settings-content { background: #fff; border-radius: 12px; padding: 40px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); min-height: 550px; }
        .section-pane { display: none; }
        .section-pane.active { display: block; animation: fadeIn 0.4s ease-in-out; }
        .section-title { font-weight: 700; color: #333; margin-bottom: 25px; border-bottom: 2px solid #f1f1f1; padding-bottom: 10px; }
        
        /* Danger Zone for Deletion */
        .danger-zone { border: 1px solid #ffcfcf; background: #fff8f8; padding: 25px; border-radius: 10px; }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .section-pane { display: none; }
        .section-pane.active { display: block; animation: fadeIn 0.4s ease; }
    </style>
</head>
<body>

    <header id="site-header" class="fixed-top">
        <div class="container">
            <nav class="navbar navbar-expand-lg stroke">
                <h1><a class="navbar-brand" href="Dashboard.jsp">MergeMatrix<span>Pro</span></a></h1>
                <div class="collapse navbar-collapse" id="navbarExporter">
                    <ul class="navbar-nav ml-auto">
                        <li class="nav-item"><a class="nav-link" href="Dashboard.jsp">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="Profile.jsp">My Profile</a></li>
                        <li class="nav-item active"><a class="nav-link" href="Settings.jsp">Settings</a></li>
                        <li class="nav-item"><a class="nav-link text-danger" href="Logout.jsp">Logout</a></li>
                    </ul>
                </div>
            </nav>
        </div>
    </header>

    <div class="container settings-wrapper">
        <div class="row">
            <div class="col-lg-3">
                <div class="settings-sidebar mb-4">
                    <div class="nav flex-column settings-nav">
                        <div class="nav-link active" onclick="switchSection('profile', this)"><i class="fas fa-user-cog mr-3"></i> Profile Settings</div>
                        <div class="nav-link" onclick="switchSection('security', this)"><i class="fas fa-shield-alt mr-3"></i> Account & Security</div>
                        <div class="nav-link" onclick="switchSection('notifications', this)"><i class="fas fa-bell mr-3"></i> Notifications</div>
                        <div class="nav-link" onclick="switchSection('payments', this)"><i class="fas fa-credit-card mr-3"></i> Payment Settings</div>
                        <div class="nav-link" onclick="switchSection('privacy', this)"><i class="fas fa-user-shield mr-3"></i> Privacy Controls</div>
                        <div class="nav-link" onclick="switchSection('roles', this)"><i class="fas fa-exchange-alt mr-3"></i> Role Options</div>
                        <div class="nav-link text-danger" onclick="switchSection('delete', this)"><i class="fas fa-user-times mr-3"></i> Delete Account</div>
                    </div>
                </div>
            </div>

            <div class="col-lg-9">
                <div class="settings-content">
                    
                    <div id="profile" class="section-pane active">
                        <h4 class="section-title">Profile Settings</h4>
                        <form action="UpdateSettingsAction.jsp" method="POST">
                            <input type="hidden" name="action" value="updateProfile">
                            <div class="row">
                                <div class="col-md-6 form-group">
                                    <label>Full Name</label>
                                    <input type="text" name="fullname" class="form-control" value="<%= fullName %>" required>
                                </div>
                                <div class="col-md-6 form-group">
                                    <label>Email Address</label>
                                    <input type="email" name="email" class="form-control" value="<%= email %>" required>
                                </div>
                                <div class="col-md-12 form-group">
                                    <label>Phone (Read-only)</label>
                                    <input type="text" class="form-control bg-light" value="<%= userPhone %>" readonly>
                                </div>
                            </div>
                            <button type="submit" class="btn btn-primary mt-3">Save Profile Changes</button>
                        </form>
                    </div>

                    <div id="security" class="section-pane">
                        <h4 class="section-title">Account & Security</h4>
                       <form action="UpdateSettingsAction.jsp" method="POST">
                            <input type="hidden" name="action" value="updatePassword">

                            <div class="form-group mb-3">
                                <label class="font-weight-bold">Current Password</label>
                                <input type="password" name="oldPassword" class="form-control" placeholder="Enter old password" required>
                            </div>

                            <hr> <div class="form-group mb-3">
                                <label class="font-weight-bold">New Password</label>
                                <input type="password" name="newPassword" class="form-control" placeholder="Enter new password" required>
                            </div>

                            <div class="form-group mb-4">
                                <label class="font-weight-bold">Confirm New Password</label>
                                <input type="password" name="confirmPassword" class="form-control" placeholder="Repeat new password" required>
                            </div>

                            <button type="submit" class="btn btn-primary">Change Password</button>
                        </form>
                    </div>

                    <div id="notifications" class="section-pane"> <h4 class="section-title">Notification Preferences</h4>
                        <form action="UpdateSettingsAction.jsp" method="POST">
                            <input type="hidden" name="action" value="updateNotifications">

                            <div class="settings-card p-4">
                                <h6 class="mb-3 font-weight-bold text-muted">Communication Channels</h6>
                                <div class="custom-control custom-checkbox mb-2">
                                    <input type="checkbox" class="custom-control-input" id="emailNote" name="emailNote" checked>
                                    <label class="custom-control-label" for="emailNote">Email Notifications</label>
                                </div>
                                <div class="custom-control custom-checkbox mb-2">
                                    <input type="checkbox" class="custom-control-input" id="smsNote" name="smsNote">
                                    <label class="custom-control-label" for="smsNote">SMS Notifications</label>
                                </div>
                                <div class="custom-control custom-checkbox mb-4">
                                    <input type="checkbox" class="custom-control-input" id="pushNote" name="pushNote" checked>
                                    <label class="custom-control-label" for="pushNote">Push Notifications</label>
                                </div>

                                <hr>

                                <h6 class="mb-3 font-weight-bold text-muted">Project Updates</h6>
                                <div class="custom-control custom-checkbox mb-2">
                                    <input type="checkbox" class="custom-control-input" id="newProject" name="newProject" checked>
                                    <label class="custom-control-label" for="newProject">New Project Alerts</label>
                                </div>
                                <div class="custom-control custom-checkbox mb-2">
                                    <input type="checkbox" class="custom-control-input" id="bidUpdate" name="bidUpdate" checked>
                                    <label class="custom-control-label" for="bidUpdate">Bid Updates</label>
                                </div>
                                <div class="custom-control custom-checkbox mb-4">
                                    <input type="checkbox" class="custom-control-input" id="milestoneUpdate" name="milestoneUpdate">
                                    <label class="custom-control-label" for="milestoneUpdate">Milestone Updates</label>
                                </div>

                                <hr>

                                <h6 class="mb-3 font-weight-bold text-muted">Payment Alerts</h6>
                                <div class="custom-control custom-checkbox mb-2">
                                    <input type="checkbox" class="custom-control-input" id="payReceived" name="payReceived" checked>
                                    <label class="custom-control-label" for="payReceived">Payment Received</label>
                                </div>
                                <div class="custom-control custom-checkbox mb-4">
                                    <input type="checkbox" class="custom-control-input" id="withdrawStatus" name="withdrawStatus" checked>
                                    <label class="custom-control-label" for="withdrawStatus">Withdrawal Status</label>
                                </div>

                                <hr>

                                <h6 class="mb-3 font-weight-bold text-muted">Security Alerts</h6>
                                <div class="custom-control custom-checkbox mb-4">
                                    <input type="checkbox" class="custom-control-input" id="loginAlert" name="loginAlert" checked>
                                    <label class="custom-control-label" for="loginAlert">New Login Alert</label>
                                </div>

                                <button type="submit" class="btn btn-primary">Save Notification Preferences</button>
                            </div>
                        </form>
                    </div>

                    <div id="payments" class="section-pane">
                        <h4 class="section-title">Payment Settings</h4>
                        <div class="text-center py-5 border rounded">
                            <i class="fas fa-wallet fa-3x text-muted mb-3"></i>
                            <p>No payment methods linked yet.</p>
                            <button class="btn btn-outline-primary btn-sm">Add UPI or Bank Account</button>
                        </div>
                    </div>

                    <div id="privacy" class="section-pane">
                        <h4 class="section-title">Privacy Controls</h4>
                        <div class="form-group">
                            <label>Profile Visibility</label>
                            <select class="form-control">
                                <option>Public (Show profile to everyone)</option>
                                <option>Members Only (Show only to logged-in users)</option>
                                <option>Private (Hide my profile)</option>
                            </select>
                        </div>
                    </div>

                    <div id="roles" class="section-pane">
                        <h4 class="section-title">Freelancer & Client Options</h4>
                        <p>Switch your primary view:</p>
                        <div class="btn-group w-100">
                            <button class="btn btn-outline-primary active">Freelancer View</button>
                            <button class="btn btn-outline-primary">Client View</button>
                        </div>
                    </div>

                    <div id="delete" class="section-pane">
                        <h4 class="section-title text-danger">Account Deletion</h4>
                        <div class="danger-zone">
                            <h5 class="text-danger"><i class="fas fa-exclamation-triangle mr-2"></i> This is Permanent!</h5>
                            <p>Deleting your account will remove all your listings, history, and active chats. This action cannot be undone.</p>
                            <form action="DeleteAccountAction.jsp" method="POST" onsubmit="return confirm('Final Warning: Are you sure you want to delete your account?')">
                                <div class="form-group">
                                    <label>Type your Phone Number (<b><%= userPhone %></b>) to confirm:</label>
                                    <input type="text" name="confirmPhone" class="form-control" required>
                                </div>
                                <button type="submit" class="btn btn-danger mt-2 w-100">Permanently Delete My Account</button>
                            </form>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <footer class="w3l-footer-29-main py-4 text-center">
        <p class="copy-footer-29">© 2026 MergeMatrixPro. All Rights Reserved.</p>
    </footer>

    <script>
function switchSection(sectionId, element) {
    // Hide all sections by removing the active class from all section panes
    document.querySelectorAll('.section-pane').forEach(s => s.classList.remove('active'));
    
    // Remove active style from all sidebar links
    document.querySelectorAll('.nav-link').forEach(l => l.classList.remove('active'));
    
    // Show the specific clicked section
    document.getElementById(sectionId).classList.add('active');
    element.classList.add('active');
}
    </script>
</body>
</html>