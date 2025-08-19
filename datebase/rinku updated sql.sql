-- ========================================================
-- DATABASE
-- ========================================================
CREATE DATABASE healthsure2;
USE healthsure2;
-- ========================================================
-- 0. RECIPIENT TABLE 
-- ========================================================
CREATE TABLE Recipient (
    h_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    mobile VARCHAR(10) UNIQUE,
    user_name VARCHAR(100) UNIQUE NOT NULL,
    gender ENUM('MALE', 'FEMALE') NOT NULL,
    dob DATE NOT NULL,
    address VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    password VARCHAR(255),
    email VARCHAR(150) UNIQUE NOT NULL,
    status ENUM('ACTIVE', 'INACTIVE', 'BLOCKED') DEFAULT 'ACTIVE'
);
-- ========================================================
-- 1. INSURANCE COMPANY
-- ========================================================
CREATE TABLE insurance_company (
    company_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    logo_url VARCHAR(255),
    head_office VARCHAR(255),
    contact_email VARCHAR(100),
    contact_phone VARCHAR(20)
);
-- ========================================================
-- 2. INSURANCE PLAN
-- ========================================================
CREATE TABLE insurance_plan (
    plan_id VARCHAR(50) PRIMARY KEY,
    company_id VARCHAR(50) NOT NULL,
    plan_name VARCHAR(100) NOT NULL,
    plan_type ENUM('SELF', 'FAMILY', 'SENIOR', 'CRITICAL_ILLNESS', 'SUPER_ELITE', 'EPIDEMIC_PROTECT'),
    min_entry_age INT DEFAULT 18,
    max_entry_age INT DEFAULT 65,
    description TEXT,
    available_cover_amounts VARCHAR(100),
    waiting_period VARCHAR(50),
    created_on DATE DEFAULT '2025-06-01',
    active_on DATE,
    expire_date DATE DEFAULT '2099-12-31',
    periodic_diseases ENUM('YES', 'NO'),
    FOREIGN KEY (company_id) REFERENCES insurance_company(company_id)
);
-- ========================================================
-- 3. INSURANCE COVERAGE OPTIONS
-- ========================================================
CREATE TABLE insurance_coverage_option (
    coverage_id VARCHAR(50) PRIMARY KEY,
    plan_id VARCHAR(50),
    premium_amount DECIMAL(9,2),
    coverage_amount DECIMAL(9,2),
    status ENUM('ACTIVE', 'INACTIVE') DEFAULT 'ACTIVE',
    FOREIGN KEY (plan_id) REFERENCES insurance_plan(plan_id)

);
-- ========================================================
-- 4. SUBSCRIBE TABLE (Insurance Enrollment)
-- ========================================================
CREATE TABLE subscribe (
    subscription_id VARCHAR(50) PRIMARY KEY,
    h_id VARCHAR(20),  -- matches your Recipient.h_id
    coverage_id VARCHAR(50),
    subscribe_date DATE NOT NULL,
    expiry_date DATE NOT NULL,
    status ENUM('Active', 'Expired') NOT NULL,
    total_premium DECIMAL(10, 2) NOT NULL,
    amount_paid DECIMAL(10, 2) DEFAULT 0.00,
    FOREIGN KEY (h_id) REFERENCES Recipient(h_id),
    FOREIGN KEY (coverage_id) REFERENCES insurance_coverage_option(coverage_id)
);
-- ========================================================
-- 5. SUBSCRIBED MEMBER (Covered Individuals)
-- ========================================================
CREATE TABLE SubscribedMember (
    member_id VARCHAR(50) PRIMARY KEY, -- unique for each member
	h_id VARCHAR(20),  -- matches your Recipient.h_id
    subscription_id VARCHAR(50),-- shared OR new
    full_name VARCHAR(100) NOT NULL,
    dob DATE, -- used for DOB check
    gender VARCHAR(10),
    relation_with_proposer ENUM('Self', 'Spouse', 'Child', 'Parent'),
	FOREIGN KEY (h_id) REFERENCES Recipient(h_id),
    FOREIGN KEY (subscription_id) REFERENCES subscribe(subscription_id)
);
 use healthSure2;
INSERT INTO Recipient VALUES
('R001', 'Amit', 'Sharma', '9876543210', 'amit01', 'MALE', '1990-04-15', 'Delhi', DEFAULT, 'pass123', 'amit@example.com', 'ACTIVE'),
('R002', 'Neha', 'Verma', '9876543211', 'neha02', 'FEMALE', '1995-08-20', 'Mumbai', DEFAULT, 'pass234', 'neha@example.com', 'ACTIVE'),
('R003', 'Ravi', 'Kumar', '9876543212', 'ravi03', 'MALE', '1985-11-25', 'Pune', DEFAULT, 'pass345', 'ravi@example.com', 'BLOCKED'),
('R004', 'Priya', 'Mehra', '9876543213', 'priya04', 'FEMALE', '1992-01-10', 'Chennai', DEFAULT, 'pass456', 'priya@example.com', 'INACTIVE'),
('R005', 'Karan', 'Malhotra', '9876543214', 'karan05', 'MALE', '1988-06-18', 'Hyderabad', DEFAULT, 'pass567', 'karan@example.com', 'ACTIVE');
INSERT INTO Recipient VALUES
('R006', 'Sunita', 'Rao', '9876543215', 'sunita06', 'FEMALE', '1993-03-12', 'Kolkata', DEFAULT, 'pass678', 'sunita@example.com', 'ACTIVE'),
('R007', 'Manoj', 'Patel', '9876543216', 'manoj07', 'MALE', '1987-09-08', 'Bengaluru', DEFAULT, 'pass789', 'manoj@example.com', 'ACTIVE'),
('R008', 'Anita', 'Joshi', '9876543217', 'anita08', 'FEMALE', '1991-07-25', 'Ahmedabad', DEFAULT, 'pass890', 'anita@example.com', 'INACTIVE'),
('R009', 'Deepak', 'Singh', '9876543218', 'deepak09', 'MALE', '1984-02-14', 'Jaipur', DEFAULT, 'pass901', 'deepak@example.com', 'BLOCKED'),
('R010', 'Pooja', 'Kapoor', '9876543219', 'pooja10', 'FEMALE', '1996-11-03', 'Lucknow', DEFAULT, 'pass012', 'pooja@example.com', 'ACTIVE'),
('R011', 'Vikram', 'Sethi', '9876543220', 'vikram11', 'MALE', '1989-05-21', 'Bhopal', DEFAULT, 'pass123', 'vikram@example.com', 'ACTIVE'),
('R012', 'Meena', 'Nair', '9876543221', 'meena12', 'FEMALE', '1994-04-04', 'Kochi', DEFAULT, 'pass234', 'meena@example.com', 'ACTIVE'),
('R013', 'Rajesh', 'Bhatia', '9876543222', 'rajesh13', 'MALE', '1983-08-18', 'Patna', DEFAULT, 'pass345', 'rajesh@example.com', 'INACTIVE'),
('R014', 'Shreya', 'Ghosh', '9876543223', 'shreya14', 'FEMALE', '1997-12-09', 'Guwahati', DEFAULT, 'pass456', 'shreya@example.com', 'ACTIVE'),
('R015', 'Harish', 'Yadav', '9876543224', 'harish15', 'MALE', '1986-10-01', 'Ranchi', DEFAULT, 'pass567', 'harish@example.com', 'BLOCKED'),
('R016', 'Nisha', 'Pillai', '9876543225', 'nisha16', 'FEMALE', '1990-09-19', 'Thiruvananthapuram', DEFAULT, 'pass678', 'nisha@example.com', 'ACTIVE'),
('R017', 'Suresh', 'Naik', '9876543226', 'suresh17', 'MALE', '1982-07-30', 'Surat', DEFAULT, 'pass789', 'suresh@example.com', 'ACTIVE'),
('R018', 'Kavita', 'Desai', '9876543227', 'kavita18', 'FEMALE', '1993-05-17', 'Vadodara', DEFAULT, 'pass890', 'kavita@example.com', 'INACTIVE'),
('R019', 'Anil', 'Reddy', '9876543228', 'anil19', 'MALE', '1985-03-05', 'Visakhapatnam', DEFAULT, 'pass901', 'anil@example.com', 'ACTIVE'),
('R020', 'Rekha', 'Chopra', '9876543229', 'rekha20', 'FEMALE', '1991-06-28', 'Amritsar', DEFAULT, 'pass012', 'rekha@example.com', 'BLOCKED'),
('R021', 'Ashok', 'Menon', '9876543230', 'ashok21', 'MALE', '1988-08-22', 'Madurai', DEFAULT, 'pass123', 'ashok@example.com', 'ACTIVE'),
('R022', 'Leena', 'Iyer', '9876543231', 'leena22', 'FEMALE', '1995-02-11', 'Mysuru', DEFAULT, 'pass234', 'leena@example.com', 'ACTIVE'),
('R023', 'Prakash', 'Shetty', '9876543232', 'prakash23', 'MALE', '1984-11-15', 'Hubballi', DEFAULT, 'pass345', 'prakash@example.com', 'ACTIVE'),
('R024', 'Seema', 'Pathak', '9876543233', 'seema24', 'FEMALE', '1992-10-07', 'Nagpur', DEFAULT, 'pass456', 'seema@example.com', 'INACTIVE'),
('R025', 'Ajay', 'Gupta', '9876543234', 'ajay25', 'MALE', '1987-01-29', 'Noida', DEFAULT, 'pass567', 'ajay@example.com', 'ACTIVE');
INSERT INTO insurance_company VALUES
('C001', 'HealthFirst', 'https://logo1.com', 'Delhi', 'contact@hf.com', '9999000011'),
('C002', 'MediCare', 'https://logo2.com', 'Mumbai', 'contact@mc.com', '9999000022'),
('C003', 'CarePlus', 'https://logo3.com', 'Pune', 'contact@cp.com', '9999000033'),
('C004', 'LifeSure', 'https://logo4.com', 'Chennai', 'contact@ls.com', '9999000044'),
('C005', 'SafeHealth', 'https://logo5.com', 'Bangalore', 'contact@sh.com', '9999000055');
INSERT INTO insurance_plan VALUES
('P001', 'C001', 'Basic Health', 'SELF', 18, 60, 'Basic coverage for individuals', '100000,200000', '30 Days', '2025-06-01', '2025-06-10', '2099-12-31', 'NO'),
('P002', 'C002', 'Family Secure', 'FAMILY', 18, 65, 'Full family coverage', '300000,500000', '60 Days', '2025-06-01', '2025-06-12', '2099-12-31', 'YES'),
('P003', 'C003', 'Senior Shield', 'SENIOR', 60, 80, 'Senior citizen plan', '200000,400000', '90 Days', '2025-06-01', '2025-06-13', '2099-12-31', 'NO'),
('P004', 'C004', 'Elite Cover', 'SUPER_ELITE', 25, 55, 'Elite premium coverage', '1000000', '30 Days', '2025-06-01', '2025-06-14', '2099-12-31', 'YES'),
('P005', 'C005', 'Epidemic Guard', 'EPIDEMIC_PROTECT', 20, 65, 'Epidemic-related illnesses', '150000,300000', '15 Days', '2025-06-01', '2025-06-15', '2099-12-31', 'YES');
INSERT INTO insurance_coverage_option VALUES
('CO001', 'P001', 4500.00, 100000.00, 'ACTIVE'),
('CO002', 'P001', 8000.00, 200000.00, 'ACTIVE'),
('CO003', 'P002', 12000.00, 300000.00, 'ACTIVE'),
('CO004', 'P003', 7000.00, 200000.00, 'ACTIVE'),
('CO005', 'P004', 30000.00, 1000000.00, 'ACTIVE'),
('CO006', 'P005', 30000.00, 3000000.00, 'ACTIVE'),
('CO007', 'P005', 30000.00, 150000.00, 'ACTIVE');
INSERT INTO subscribe VALUES
('S001', 'R001', 'CO001', '2024-07-01', '2025-07-01', 'Active', 4500.00, 4500.00),
('S002', 'R002', 'CO002', '2024-06-10', '2025-06-10', 'Active', 8000.00, 8000.00),
('S003', 'R003', 'CO003', '2024-05-15', '2025-05-15', 'Expired', 12000.00, 11000.00),
('S004', 'R004', 'CO004', '2023-10-01', '2024-10-01', 'Expired', 7000.00, 7000.00),
('S005', 'R005', 'CO005', '2024-08-01', '2025-08-01', 'Active', 30000.00, 15000.00);
INSERT INTO SubscribedMember VALUES
-- Shared subscription with R001
('M001','R001','S001', 'Anita Sharma', '1990-03-12','Female', 'Spouse'),
-- Shared subscription with R001
('M002','R001', 'S001', 'Rohit Sharma', '2012-08-20','Male', 'Child'),
-- New subscription for R002's parent
('M003','R002','S003', 'Maya Rao', '1965-11-05','Female', 'Parent'),
-- New independent subscription for R001's second child
('M004','R001', 'S004', 'Priya Sharma', '2010-06-15','Female', 'Child');
