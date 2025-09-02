<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>OralVis Healthcare Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        :root {
            --primary: #2a5bd7;
            --primary-light: #e0e9fa;
            --secondary: #4fb0ae;
            --dark: #2c3e50;
            --light: #f8f9fa;
            --gray: #6c757d;
            --success: #28a745;
            --warning: #ffc107;
            --danger: #dc3545;
            --border-radius: 10px;
            --box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #f5f7fb;
            color: var(--dark);
            line-height: 1.6;
            transition: all 0.3s;
        }
        
        .container {
            display: grid;
            grid-template-columns: 250px 1fr;
            min-height: 100vh;
        }
        
        /* Login Screen */
        .login-container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
        }
        
        .login-form {
            background: white;
            padding: 30px;
            border-radius: var(--border-radius);
            box-shadow: var(--box-shadow);
            width: 400px;
            max-width: 90%;
        }
        
        .login-form h2 {
            text-align: center;
            margin-bottom: 20px;
            color: var(--dark);
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
        }
        
        .form-group input, .form-group select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: var(--border-radius);
            font-size: 16px;
        }
        
        .btn {
            display: block;
            width: 100%;
            padding: 12px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: var(--border-radius);
            font-size: 16px;
            cursor: pointer;
            transition: background 0.3s;
        }
        
        .btn:hover {
            background: #1e4bb6;
        }
        
        .user-type-selector {
            display: flex;
            margin-bottom: 20px;
            background: var(--primary-light);
            border-radius: var(--border-radius);
            overflow: hidden;
        }
        
        .user-type {
            flex: 1;
            text-align: center;
            padding: 10px;
            cursor: pointer;
            transition: background 0.3s;
        }
        
        .user-type.active {
            background: var(--primary);
            color: white;
        }
        
        /* Sidebar Styles */
        .sidebar {
            background: var(--primary);
            color: white;
            padding: 20px 0;
            position: fixed;
            width: 250px;
            height: 100vh;
            overflow-y: auto;
            transition: transform 0.3s;
        }
        
        .logo {
            padding: 0 20px 20px;
            display: flex;
            align-items: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 20px;
        }
        
        .logo i {
            font-size: 28px;
            margin-right: 10px;
        }
        
        .logo h1 {
            font-size: 22px;
            font-weight: 600;
        }
        
        .menu {
            list-style: none;
            padding: 0 15px;
        }
        
        .menu-item {
            margin-bottom: 5px;
            border-radius: var(--border-radius);
            transition: all 0.3s;
        }
        
        .menu-item:hover {
            background: rgba(255, 255, 255, 0.1);
        }
        
        .menu-item.active {
            background: rgba(255, 255, 255, 0.2);
        }
        
        .menu-link {
            display: flex;
            align-items: center;
            padding: 12px 15px;
            color: white;
            text-decoration: none;
            font-weight: 500;
        }
        
        .menu-link i {
            margin-right: 10px;
            font-size: 18px;
        }
        
        /* Main Content Styles */
        .main-content {
            grid-column: 2;
            padding: 20px 30px;
        }
        
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .page-title {
            font-size: 24px;
            font-weight: 600;
        }
        
        .user-info {
            display: flex;
            align-items: center;
        }
        
        .user-info img {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            margin-right: 10px;
            object-fit: cover;
        }
        
        /* Dashboard Cards */
        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .card {
            background: white;
            border-radius: var(--border-radius);
            padding: 20px;
            box-shadow: var(--box-shadow);
        }
        
        .stat-card {
            display: flex;
            align-items: center;
        }
        
        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            margin-right: 15px;
            background: var(--primary-light);
            color: var(--primary);
        }
        
        .stat-info h3 {
            font-size: 24px;
            margin-bottom: 5px;
        }
        
        .stat-info p {
            color: var(--gray);
            font-size: 14px;
        }
        
        /* Main Dashboard Grid */
        .dashboard-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 20px;
        }
        
        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }
        
        .card-title {
            font-size: 18px;
            font-weight: 600;
        }
        
        .view-all {
            color: var(--primary);
            text-decoration: none;
            font-size: 14px;
        }
        
        /* Patient List */
        .patient-list {
            list-style: none;
        }
        
        .patient-item {
            display: flex;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .patient-item:last-child {
            border-bottom: none;
        }
        
        .patient-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            margin-right: 15px;
            object-fit: cover;
        }
        
        .patient-info h4 {
            font-size: 16px;
            margin-bottom: 4px;
        }
        
        .patient-info p {
            font-size: 14px;
            color: var(--gray);
        }
        
        .patient-time {
            margin-left: auto;
            color: var(--primary);
            font-weight: 500;
        }
        
        /* Appointment List */
        .appointment-item {
            display: flex;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .appointment-item:last-child {
            border-bottom: none;
        }
        
        .appointment-time {
            background: var(--primary-light);
            color: var(--primary);
            padding: 8px 12px;
            border-radius: 6px;
            font-weight: 500;
            margin-right: 15px;
            min-width: 80px;
            text-align: center;
        }
        
        .appointment-info h4 {
            font-size: 16px;
            margin-bottom: 4px;
        }
        
        .appointment-info p {
            font-size: 14px;
            color: var(--gray);
        }
        
        /* Treatment Progress */
        .progress-item {
            margin-bottom: 20px;
        }
        
        .progress-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
        }
        
        .progress-title {
            font-weight: 500;
        }
        
        .progress-percent {
            color: var(--primary);
            font-weight: 600;
        }
        
        .progress-bar {
            height: 8px;
            background: #e9ecef;
            border-radius: 4px;
            overflow: hidden;
        }
        
        .progress-value {
            height: 100%;
            background: var(--primary);
            border-radius: 4px;
        }
        
        /* Charts */
        .chart-container {
            height: 250px;
            margin-top: 15px;
            position: relative;
        }
        
        /* Upload Section */
        .upload-area {
            border: 2px dashed #ccc;
            border-radius: var(--border-radius);
            padding: 30px;
            text-align: center;
            margin-bottom: 20px;
            cursor: pointer;
            transition: border-color 0.3s;
        }
        
        .upload-area:hover {
            border-color: var(--primary);
        }
        
        .upload-icon {
            font-size: 48px;
            color: var(--primary);
            margin-bottom: 15px;
        }
        
        /* Image Gallery */
        .image-gallery {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 15px;
            margin-top: 20px;
        }
        
        .gallery-item {
            border-radius: var(--border-radius);
            overflow: hidden;
            position: relative;
            height: 150px;
            box-shadow: var(--box-shadow);
        }
        
        .gallery-item img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        
        .gallery-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: rgba(0, 0, 0, 0.7);
            color: white;
            padding: 10px;
            transform: translateY(100%);
            transition: transform 0.3s;
        }
        
        .gallery-item:hover .gallery-overlay {
            transform: translateY(0);
        }
        
        /* Viewer Tools */
        .viewer-tools {
            display: flex;
            gap: 10px;
            margin: 20px 0;
        }
        
        .tool-btn {
            padding: 10px 15px;
            background: var(--primary-light);
            border: none;
            border-radius: var(--border-radius);
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
        .tool-btn:hover {
            background: var(--primary);
            color: white;
        }
        
        /* Image Viewer */
        .image-viewer {
            background: #2c3e50;
            border-radius: var(--border-radius);
            height: 400px;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
            margin-bottom: 20px;
        }
        
        .viewer-image {
            max-width: 100%;
            max-height: 100%;
            object-fit: contain;
        }
        
        /* Responsive Adjustments */
        @media (max-width: 992px) {
            .dashboard-grid {
                grid-template-columns: 1fr;
            }
        }
        
        @media (max-width: 768px) {
            .container {
                grid-template-columns: 1fr;
            }
            
            .sidebar {
                display: none;
                transform: translateX(-100%);
                z-index: 1000;
            }
            
            .sidebar.active {
                display: block;
                transform: translateX(0);
            }
            
            .main-content {
                grid-column: 1;
            }
            
            .dashboard-cards {
                grid-template-columns: 1fr;
            }
            
            .menu-toggle {
                display: block;
                position: fixed;
                top: 20px;
                left: 20px;
                z-index: 1100;
                background: var(--primary);
                color: white;
                width: 40px;
                height: 40px;
                border-radius: 50%;
                display: flex;
                justify-content: center;
                align-items: center;
                cursor: pointer;
                box-shadow: var(--box-shadow);
            }
        }
        
        /* Hidden class for toggling */
        .hidden {
            display: none;
        }
        
        /* Menu toggle button */
        .menu-toggle {
            display: none;
        }
    </style>
</head>
<body>
    <!-- Login Screen -->
    <div id="loginScreen" class="login-container">
        <div class="login-form">
            <h2>OralVis Healthcare Login</h2>
            
            <div class="user-type-selector">
                <div class="user-type active" data-type="technician">Technician</div>
                <div class="user-type" data-type="dentist">Dentist</div>
            </div>
            
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" placeholder="Enter your username">
            </div>
            
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" placeholder="Enter your password">
            </div>
            
            <button id="loginBtn" class="btn">Login</button>
            
            <div style="margin-top: 20px; padding: 15px; background: #f8f9fa; border-radius: 8px;">
                <p style="font-size: 14px; margin-bottom: 10px;"><strong>Demo Credentials:</strong></p>
                <p style="font-size: 12px; margin-bottom: 5px;"><strong>Technician:</strong> tech / tech123</p>
                <p style="font-size: 12px;"><strong>Dentist:</strong> dentist / dentist123</p>
            </div>
        </div>
    </div>
    
    <!-- Main Application -->
    <div id="appContainer" class="container hidden">
        <div class="menu-toggle">
            <i class="fas fa-bars"></i>
        </div>
        
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="logo">
                <i class="fas fa-tooth"></i>
                <h1>OralVis Healthcare</h1>
            </div>
            
            <ul class="menu">
                <li class="menu-item active" data-page="dashboard">
                    <a href="#" class="menu-link">
                        <i class="fas fa-home"></i>
                        <span>Dashboard</span>
                    </a>
                </li>
                <li class="menu-item" data-page="patients">
                    <a href="#" class="menu-link">
                        <i class="fas fa-user-injured"></i>
                        <span>Patients</span>
                    </a>
                </li>
                <li class="menu-item" data-page="appointments">
                    <a href="#" class="menu-link">
                        <i class="fas fa-calendar-check"></i>
                        <span>Appointments</span>
                    </a>
                </li>
                <li class="menu-item" data-page="upload" id="uploadMenuItem">
                    <a href="#" class="menu-link">
                        <i class="fas fa-upload"></i>
                        <span>Upload Scans</span>
                    </a>
                </li>
                <li class="menu-item" data-page="viewer" id="viewerMenuItem">
                    <a href="#" class="menu-link">
                        <i class="fas fa-eye"></i>
                        <span>Scan Viewer</span>
                    </a>
                </li>
                <li class="menu-item" data-page="analytics">
                    <a href="#" class="menu-link">
                        <i class="fas fa-chart-bar"></i>
                        <span>Analytics</span>
                    </a>
                </li>
                <li class="menu-item">
                    <a href="#" class="menu-link" id="logoutBtn">
                        <i class="fas fa-sign-out-alt"></i>
                        <span>Logout</span>
                    </a>
                </li>
            </ul>
        </aside>
        
        <!-- Main Content -->
        <main class="main-content">
            <div class="header">
                <h2 class="page-title" id="pageTitle">Dashboard</h2>
                <div class="user-info">
                    <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="User" id="userAvatar">
                    <span id="userName">Dr. Jonathan Smith</span>
                </div>
            </div>
            
            <!-- Dashboard Page -->
            <div id="dashboardPage" class="page-content">
                <!-- Stats Cards -->
                <div class="dashboard-cards">
                    <div class="card stat-card">
                        <div class="stat-icon">
                            <i class="fas fa-user-injured"></i>
                        </div>
                        <div class="stat-info">
                            <h3>142</h3>
                            <p>Total Patients</p>
                        </div>
                    </div>
                    
                    <div class="card stat-card">
                        <div class="stat-icon" style="background: #e0f7fa; color: #00bcd4;">
                            <i class="fas fa-calendar-check"></i>
                        </div>
                        <div class="stat-info">
                            <h3>28</h3>
                            <p>Appointments This Week</p>
                        </div>
                    </div>
                    
                    <div class="card stat-card">
                        <div class="stat-icon" style="background: #e8f5e9; color: #4caf50;">
                            <i class="fas fa-teeth"></i>
                        </div>
                        <div class="stat-info">
                            <h3>86</h3>
                            <p>Completed Treatments</p>
                        </div>
                    </div>
                    
                    <div class="card stat-card">
                        <div class="stat-icon" style="background: #fff3e0; color: #ff9800;">
                            <i class="fas fa-money-bill-wave"></i>
                        </div>
                        <div class="stat-info">
                            <h3>$12,540</h3>
                            <p>Revenue This Month</p>
                        </div>
                    </div>
                </div>
                
                <!-- Main Dashboard Grid -->
                <div class="dashboard-grid">
                    <!-- Left Column -->
                    <div class="left-column">
                        <!-- Upcoming Appointments -->
                        <div class="card">
                            <div class="card-header">
                                <h3 class="card-title">Upcoming Appointments</h3>
                                <a href="#" class="view-all">View All</a>
                            </div>
                            
                            <div class="appointment-list">
                                <div class="appointment-item">
                                    <div class="appointment-time">10:00 AM</div>
                                    <div class="appointment-info">
                                        <h4>Robert Johnson</h4>
                                        <p>Dental Checkup</p>
                                    </div>
                                </div>
                                
                                <div class="appointment-item">
                                    <div class="appointment-time">11:30 AM</div>
                                    <div class="appointment-info">
                                        <h4>Sarah Williams</h4>
                                        <p>Teeth Cleaning</p>
                                    </div>
                                </div>
                                
                                <div class="appointment-item">
                                    <div class="appointment-time">1:45 PM</div>
                                    <div class="appointment-info">
                                        <h4>Michael Brown</h4>
                                        <p>Root Canal Treatment</p>
                                    </div>
                                </div>
                                
                                <div class="appointment-item">
                                    <div class="appointment-time">3:15 PM</div>
                                    <div class="appointment-info">
                                        <h4>Jennifer Davis</h4>
                                        <p>Cosmetic Consultation</p>
                                    </div>
                                </div>
                                
                                <div class="appointment-item">
                                    <div class="appointment-time">4:30 PM</div>
                                    <div class="appointment-info">
                                        <h4>David Miller</h4>
                                        <p>Tooth Extraction</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <!-- Treatment Progress -->
                        <div class="card">
                            <div class="card-header">
                                <h3 class="card-title">Treatment Progress</h3>
                                <a href="#" class="view-all">View Details</a>
                            </div>
                            
                            <div class="progress-list">
                                <div class="progress-item">
                                    <div class="progress-header">
                                        <span class="progress-title">Orthodontic Treatment</span>
                                        <span class="progress-percent">65%</span>
                                    </div>
                                    <div class="progress-bar">
                                        <div class="progress-value" style="width: 65%;"></div>
                                    </div>
                                </div>
                                
                                <div class="progress-item">
                                    <div class="progress-header">
                                        <span class="progress-title">Dental Implants</span>
                                        <span class="progress-percent">40%</span>
                                    </div>
                                    <div class="progress-bar">
                                        <div class="progress-value" style="width: 40%;"></div>
                                    </div>
                                </div>
                                
                                <div class="progress-item">
                                    <div class="progress-header">
                                        <span class="progress-title">Teeth Whitening</span>
                                        <span class="progress-percent">80%</span>
                                    </div>
                                    <div class="progress-bar">
                                        <div class="progress-value" style="width: 80%;"></div>
                                    </div>
                                </div>
                                
                                <div class="progress-item">
                                    <div class="progress-header">
                                        <span class="progress-title">Periodontal Therapy</span>
                                        <span class="progress-percent">30%</span>
                                    </div>
                                    <div class="progress-bar">
                                        <div class="progress-value" style="width: 30%;"></div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Right Column -->
                    <div class="right-column">
                        <!-- Recent Patients -->
                        <div class="card">
                            <div class="card-header">
                                <h3 class="card-title">Recent Patients</h3>
                                <a href="#" class="view-all">View All</a>
                            </div>
                            
                            <div class="patient-list">
                                <div class="patient-item">
                                    <img src="https://randomuser.me/api/portraits/women/44.jpg" alt="Patient" class="patient-avatar">
                                    <div class="patient-info">
                                        <h4>Emily Johnson</h4>
                                        <p>Initial Consultation</p>
                                    </div>
                                    <span class="patient-time">Today</span>
                                </div>
                                
                                <div class="patient-item">
                                    <img src="https://randomuser.me/api/portraits/men/22.jpg" alt="Patient" class="patient-avatar">
                                    <div class="patient-info">
                                        <h4>James Wilson</h4>
                                        <p>Follow-up Visit</p>
                                    </div>
                                    <span class="patient-time">Yesterday</span>
                                </div>
                                
                                <div class="patient-item">
                                    <img src="https://randomuser.me/api/portraits/women/68.jpg" alt="Patient" class="patient-avatar">
                                    <div class="patient-info">
                                        <h4>Sophia Martinez</h4>
                                        <p>Routine Checkup</p>
                                    </div>
                                    <span class="patient-time">2 days ago</span>
                                </div>
                                
                                <div class="patient-item">
                                    <img src="https://randomuser.me/api/portraits/men/75.jpg" alt="Patient" class="patient-avatar">
                                    <div class="patient-info">
                                        <h4>William Taylor</h4>
                                        <p>Emergency Visit</p>
                                    </div>
                                    <span class="patient-time">3 days ago</span>
                                </div>
                            </div>
                        </div>
                        
                        <!-- Statistics Chart -->
                        <div class="card">
                            <div class="card-header">
                                <h3 class="card-title">Monthly Visits</h3>
                                <a href="#" class="view-all">View Report</a>
                            </div>
                            
                            <div class="chart-container">
                                <canvas id="visitsChart"></canvas>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Upload Page -->
            <div id="uploadPage" class="page-content hidden">
                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">Upload Dental Scans</h3>
                    </div>
                    
                    <div class="upload-area" id="uploadArea">
                        <div class="upload-icon">
                            <i class="fas fa-cloud-upload-alt"></i>
                        </div>
                        <h3>Drag & Drop Files Here</h3>
                        <p>or</p>
                        <button class="btn" style="width: auto; margin: 15px auto;">Browse Files</button>
                        <p class="text-muted">Supported formats: JPG, PNG, DICOM</p>
                    </div>
                    
                    <div class="form-group">
                        <label for="patientSelect">Select Patient</label>
                        <select id="patientSelect">
                            <option value="">-- Select Patient --</option>
                            <option value="1">Robert Johnson</option>
                            <option value="2">Sarah Williams</option>
                            <option value="3">Michael Brown</option>
                            <option value="4">Jennifer Davis</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="scanType">Scan Type</label>
                        <select id="scanType">
                            <option value="">-- Select Scan Type --</option>
                            <option value="panoramic">Panoramic X-ray</option>
                            <option value="cephalometric">Cephalometric X-ray</option>
                            <option value="cbct">CBCT Scan</option>
                            <option value="intraoral">Intraoral Scan</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="scanNotes">Notes</label>
                        <textarea id="scanNotes" rows="3" style="width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: var(--border-radius);"></textarea>
                    </div>
                    
                    <button class="btn">Upload Scans</button>
                </div>
                
                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">Recently Uploaded Scans</h3>
                    </div>
                    
                    <div class="image-gallery">
                        <div class="gallery-item">
                            <img src="https://via.placeholder.com/300x200/4fb0ae/ffffff?text=Panoramic+X-ray" alt="Scan">
                            <div class="gallery-overlay">
                                <p>Robert Johnson</p>
                                <small>Today, 10:30 AM</small>
                            </div>
                        </div>
                        
                        <div class="gallery-item">
                            <img src="https://via.placeholder.com/300x200/2a5bd7/ffffff?text=CBCT+Scan" alt="Scan">
                            <div class="gallery-overlay">
                                <p>Sarah Williams</p>
                                <small>Yesterday, 2:15 PM</small>
                            </div>
                        </div>
                        
                        <div class="gallery-item">
                            <img src="https://via.placeholder.com/300x200/4fb0ae/ffffff?text=Intraoral+Scan" alt="Scan">
                            <div class="gallery-overlay">
                                <p>Michael Brown</p>
                                <small>Oct 12, 9:45 AM</small>
                            </div>
                        </div>
                        
                        <div class="gallery-item">
                            <img src="https://via.placeholder.com/300x200/2a5bd7/ffffff?text=Cephalometric+X-ray" alt="Scan">
                            <div class="gallery-overlay">
                                <p>Jennifer Davis</p>
                                <small>Oct 10, 4:20 PM</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Viewer Page -->
            <div id="viewerPage" class="page-content hidden">
                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">Scan Viewer</h3>
                    </div>
                    
                    <div class="viewer-tools">
                        <button class="tool-btn"><i class="fas fa-search-plus"></i> Zoom In</button>
                        <button class="tool-btn"><i class="fas fa-search-minus"></i> Zoom Out</button>
                        <button class="tool-btn"><i class="fas fa-ruler"></i> Measure</button>
                        <button class="tool-btn"><i class="fas fa-adjust"></i> Contrast</button>
                        <button class="tool-btn"><i class="fas fa-download"></i> Download</button>
                    </div>
                    
                    <div class="image-viewer">
                        <img src="https://via.placeholder.com/800x500/4fb0ae/ffffff?text=Dental+Scan+Viewer" alt="Scan" class="viewer-image">
                    </div>
                    
                    <div class="form-group">
                        <label for="currentScan">Select Scan</label>
                        <select id="currentScan">
                            <option value="1">Robert Johnson - Panoramic X-ray (Today)</option>
                            <option value="2">Sarah Williams - CBCT Scan (Yesterday)</option>
                            <option value="3">Michael Brown - Intraoral Scan (Oct 12)</option>
                            <option value="4">Jennifer Davis - Cephalometric X-ray (Oct 10)</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="viewerNotes">Diagnostic Notes</label>
                        <textarea id="viewerNotes" rows="4" style="width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: var(--border-radius);"></textarea>
                    </div>
                    
                    <button class="btn">Save Notes</button>
                </div>
            </div>
        </main>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // DOM Elements
            const loginScreen = document.getElementById('loginScreen');
            const appContainer = document.getElementById('appContainer');
            const loginBtn = document.getElementById('loginBtn');
            const logoutBtn = document.getElementById('logoutBtn');
            const userTypeSelectors = document.querySelectorAll('.user-type');
            const menuItems = document.querySelectorAll('.menu-item');
            const pageContents = document.querySelectorAll('.page-content');
            const uploadMenuItem = document.getElementById('uploadMenuItem');
            const viewerMenuItem = document.getElementById('viewerMenuItem');
            const pageTitle = document.getElementById('pageTitle');
            const userName = document.getElementById('userName');
            const userAvatar = document.getElementById('userAvatar');
            const menuToggle = document.querySelector('.menu-toggle');
            const sidebar = document.querySelector('.sidebar');
            
            // Current user state
            let currentUser = null;
            
            // Login functionality
            loginBtn.addEventListener('click', function() {
                const username = document.getElementById('username').value;
                const password = document.getElementById('password').value;
                const userType = document.querySelector('.user-type.active').dataset.type;
                
                // Simple validation
                if (!username || !password) {
                    alert('Please enter both username and password');
                    return;
                }
                
                // Demo authentication
                if (userType === 'technician' && username === 'tech' && password === 'tech123') {
                    currentUser = { type: 'technician', name: 'Emily Johnson (Technician)' };
                    showApp();
                } else if (userType === 'dentist' && username === 'dentist' && password === 'dentist123') {
                    currentUser = { type: 'dentist', name: 'Dr. Jonathan Smith' };
                    showApp();
                } else {
                    alert('Invalid credentials. Use demo credentials: Technician (tech/tech123) or Dentist (dentist/dentist123)');
                }
            });
            
            // Logout functionality
            logoutBtn.addEventListener('click', function(e) {
                e.preventDefault();
                currentUser = null;
                hideApp();
            });
            
            // User type selection
            userTypeSelectors.forEach(selector => {
                selector.addEventListener('click', function() {
                    userTypeSelectors.forEach(s => s.classList.remove('active'));
                    this.classList.add('active');
                });
            });
            
            // Menu navigation
            menuItems.forEach(item => {
                if (item.id !== 'logoutBtn') {
                    item.addEventListener('click', function(e) {
                        e.preventDefault();
                        
                        // Update active menu item
                        menuItems.forEach(i => i.classList.remove('active'));
                        this.classList.add('active');
                        
                        // Show corresponding page
                        const page = this.dataset.page;
                        pageContents.forEach(content => content.classList.add('hidden'));
                        document.getElementById(`${page}Page`).classList.remove('hidden');
                        
                        // Update page title
                        pageTitle.textContent = this.querySelector('.menu-link span').textContent;
                    });
                }
            });
            
            // Menu toggle for mobile
            menuToggle.addEventListener('click', function() {
                sidebar.classList.toggle('active');
            });
            
            // Show the application after login
            function showApp() {
                loginScreen.classList.add('hidden');
                appContainer.classList.remove('hidden');
                
                // Update user info
                userName.textContent = currentUser.name;
                
                // Set appropriate avatar based on user type
                if (currentUser.type === 'technician') {
                    userAvatar.src = 'https://randomuser.me/api/portraits/women/65.jpg';
                } else {
                    userAvatar.src = 'https://randomuser.me/api/portraits/men/32.jpg';
                }
                
                // Show/hide menu items based on user role
                if (currentUser.type === 'technician') {
                    viewerMenuItem.classList.add('hidden');
                } else {
                    uploadMenuItem.classList.add('hidden');
                }
            }
            
            // Hide the application after logout
            function hideApp() {
                appContainer.classList.add('hidden');
                loginScreen.classList.remove('hidden');
                
                // Reset login form
                document.getElementById('username').value = '';
                document.getElementById('password').value = '';
            }
            
            // Initialize chart
            const ctx = document.getElementById('visitsChart').getContext('2d');
            const visitsChart = new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
                    datasets: [{
                        label: 'Patient Visits',
                        data: [65, 59, 80, 81, 56, 72],
                        backgroundColor: '#2a5bd7',
                        borderColor: '#1e4bb6',
                        borderWidth: 1
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    scales: {
                        y: {
                            beginAtZero: true
                        }
                    }
                }
            });
        });
    </script>
</body>
</html>
