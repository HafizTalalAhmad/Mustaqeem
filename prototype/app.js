const phases = [
  {
    id: "phase1",
    name: "Phase 1",
    title: "Foundation and Control Layer",
    forms: [
      {
        id: "company-setup",
        name: "Company Setup",
        module: "Setup",
        pageType: "Form + Report",
        purpose: "Maintain legal entities, core reporting controls, and tax identity for the ERP foundation.",
        validations: [
          "Company code must be unique.",
          "Base currency is required.",
          "Tax registration becomes mandatory when tax is enabled."
        ],
        actions: ["Create", "Save Draft", "Submit", "Activate", "Print Profile"],
        regions: [
          {
            title: "Company Identity",
            fields: [
              { label: "Company Code", type: "text", required: true },
              { label: "Company Name", type: "text", required: true, span: 8 },
              { label: "Short Name", type: "text" },
              { label: "Base Currency", type: "select", options: ["SAR", "USD", "AED"] },
              { label: "Reporting Calendar", type: "select", options: ["Gregorian", "Hijri", "Custom"] },
              { label: "Status", type: "select", options: ["Draft", "Active", "Inactive"] }
            ]
          },
          {
            title: "Tax and Address",
            fields: [
              { label: "Tax Enabled", type: "select", options: ["Yes", "No"] },
              { label: "Tax Registration No", type: "text", span: 6 },
              { label: "Legal Address", type: "textarea", span: 12 },
              { label: "City", type: "text" },
              { label: "Country", type: "select", options: ["Saudi Arabia", "UAE", "Qatar"] },
              { label: "Remarks", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "branch-setup",
        name: "Branch Setup",
        module: "Setup",
        pageType: "Form + Report",
        purpose: "Register branches under each legal entity with geographic and operating details.",
        validations: [
          "Branch code must be unique inside the selected company.",
          "Branch must belong to a valid parent company."
        ],
        actions: ["Create", "Save", "Submit", "Deactivate"],
        regions: [
          {
            title: "Branch Details",
            fields: [
              { label: "Company", type: "select", options: ["Mustaqeem Holding", "Pilot Company"] },
              { label: "Branch Code", type: "text", required: true },
              { label: "Branch Name", type: "text", required: true, span: 6 },
              { label: "Region", type: "select", options: ["Riyadh", "Jeddah", "Dammam"] },
              { label: "City", type: "text" },
              { label: "Country", type: "select", options: ["Saudi Arabia"] },
              { label: "Address", type: "textarea", span: 12 },
              { label: "Status", type: "select", options: ["Active", "Inactive"] }
            ]
          }
        ]
      },
      {
        id: "party-master",
        name: "Party Master",
        module: "Setup",
        pageType: "Master Form",
        purpose: "Maintain clients, vendors, subcontractors, and banks in one controlled master.",
        validations: [
          "Code must be unique within the selected party type.",
          "Email format must be valid when entered."
        ],
        actions: ["Create", "Save", "Submit", "Attach Documents"],
        regions: [
          {
            title: "Identity and Classification",
            fields: [
              { label: "Party Type", type: "select", options: ["Client", "Vendor", "Subcontractor", "Bank"] },
              { label: "Party Code", type: "text", required: true },
              { label: "Party Name", type: "text", required: true, span: 8 },
              { label: "Tax Registration No", type: "text", span: 6 },
              { label: "Status", type: "select", options: ["Active", "Inactive"] }
            ]
          },
          {
            title: "Contact Details",
            fields: [
              { label: "Contact Person", type: "text" },
              { label: "Mobile No", type: "tel" },
              { label: "Email", type: "email", span: 6 },
              { label: "Address", type: "textarea", span: 12 },
              { label: "City", type: "text" },
              { label: "Country", type: "select", options: ["Saudi Arabia", "UAE", "Qatar"] }
            ]
          }
        ]
      },
      {
        id: "chart-of-accounts",
        name: "Chart of Accounts",
        module: "Accounts",
        pageType: "Tree + Form",
        purpose: "Build the financial account hierarchy used by all postings in the ERP.",
        validations: [
          "Account code must be unique per company.",
          "Parent account cannot be the same as the current account.",
          "Posting accounts cannot have child accounts after transaction use."
        ],
        actions: ["Create", "Save", "Submit", "Create Child Account"],
        regions: [
          {
            title: "Account Definition",
            fields: [
              { label: "Company", type: "select", options: ["Pilot Company"] },
              { label: "Account Code", type: "text", required: true },
              { label: "Account Name", type: "text", required: true, span: 8 },
              { label: "Parent Account", type: "select", options: ["1000 Assets", "2000 Liabilities", "4000 Revenue"] },
              { label: "Account Type", type: "select", options: ["Asset", "Liability", "Income", "Expense", "Equity"] },
              { label: "Normal Balance", type: "select", options: ["Debit", "Credit"] },
              { label: "Posting Allowed", type: "select", options: ["Yes", "No"] },
              { label: "Status", type: "select", options: ["Active", "Inactive"] }
            ]
          }
        ]
      },
      {
        id: "bank-account-setup",
        name: "Bank Account Setup",
        module: "Cash and Bank",
        pageType: "Form + Report",
        purpose: "Map operational bank accounts to GL accounts and bank-feed controls.",
        validations: [
          "Account number is required.",
          "GL account must be a posting account.",
          "Feed provider is required when direct feed is enabled."
        ],
        actions: ["Create", "Save", "Test Feed", "Submit"],
        regions: [
          {
            title: "Bank Mapping",
            fields: [
              { label: "Company", type: "select", options: ["Pilot Company"] },
              { label: "Bank", type: "select", options: ["Al Rajhi Bank", "SNB", "Riyad Bank"] },
              { label: "GL Account", type: "select", options: ["102010 - Main Bank", "102020 - Payroll Bank"] },
              { label: "Account Name", type: "text", span: 6 },
              { label: "Account Number", type: "text", span: 6 },
              { label: "IBAN", type: "text", span: 8 },
              { label: "Currency", type: "select", options: ["SAR", "USD"] }
            ]
          },
          {
            title: "Integration Controls",
            fields: [
              { label: "Direct Feed Enabled", type: "select", options: ["Yes", "No"] },
              { label: "Feed Provider", type: "select", options: ["Manual Import", "Bank API", "Aggregator"] },
              { label: "Reconciliation Rule Set", type: "select", options: ["Standard Rules", "Payroll Rules", "Collections Rules"] },
              { label: "Remarks", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "project-master",
        name: "Project Master",
        module: "Projects",
        pageType: "Master-Detail Form",
        purpose: "Register both manpower projects and contracting projects with commercial and operational controls.",
        validations: [
          "Client is required.",
          "Project end date must be after start date.",
          "Project type controls which fields are mandatory."
        ],
        actions: ["Create", "Save Draft", "Submit", "Approve", "Attach Documents"],
        regions: [
          {
            title: "Project Header",
            fields: [
              { label: "Company", type: "select", options: ["Pilot Company"] },
              { label: "Branch", type: "select", options: ["Riyadh Branch", "Jeddah Branch"] },
              { label: "Project Code", type: "text", required: true },
              { label: "Project Name", type: "text", required: true, span: 8 },
              { label: "Project Type", type: "select", options: ["Manpower", "Contracting"] },
              { label: "Client", type: "select", options: ["ACME Client", "Red Dunes Contracting"] },
              { label: "Consultant", type: "select", options: ["Prime Consultant", "Not Applicable"] },
              { label: "Start Date", type: "date" },
              { label: "End Date", type: "date" },
              { label: "Status", type: "select", options: ["Draft", "Active", "Closed"] }
            ]
          },
          {
            title: "Commercial Details",
            fields: [
              { label: "Contract Value", type: "number" },
              { label: "Currency", type: "select", options: ["SAR", "USD"] },
              { label: "Retention %", type: "number" },
              { label: "Billing Method", type: "select", options: ["Monthly", "Milestone", "Timesheet", "Progress Based"] },
              { label: "Costing Method", type: "select", options: ["Actual", "Standard", "Activity Based"] },
              { label: "City", type: "text" },
              { label: "Site Address", type: "textarea", span: 12 }
            ]
          },
          {
            title: "Project-Type Specific Controls",
            fields: [
              { label: "Billing Basis", type: "select", options: ["Worker Category", "Hours", "Monthly Headcount"] },
              { label: "Overtime Billing Policy", type: "select", options: ["Billable", "Non-Billable", "Approval Required"] },
              { label: "Progress Certification Cycle", type: "select", options: ["Monthly", "Bi-Weekly", "Quarterly"] },
              { label: "Retention Release Terms", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "employee-master",
        name: "Employee Master",
        module: "HRM",
        pageType: "Master-Detail Form",
        purpose: "Maintain core employee profile, compensation summary, banking, and project assignment defaults.",
        validations: [
          "Employee code must be unique.",
          "Joining date is required.",
          "Default project must be active when provided."
        ],
        actions: ["Create", "Save Draft", "Submit", "Assign Project", "Upload Documents"],
        regions: [
          {
            title: "Identity",
            fields: [
              { label: "Employee Code", type: "text", required: true },
              { label: "Full Name", type: "text", required: true, span: 8 },
              { label: "Nationality", type: "select", options: ["Saudi", "Pakistani", "Indian", "Bangladeshi"] },
              { label: "National ID", type: "text" },
              { label: "Passport No", type: "text" },
              { label: "Visa Type", type: "select", options: ["Work Visa", "Transfer", "Local Hire"] }
            ]
          },
          {
            title: "Employment and Payroll",
            fields: [
              { label: "Joining Date", type: "date" },
              { label: "Department", type: "select", options: ["Operations", "Finance", "HR", "Projects"] },
              { label: "Designation", type: "text" },
              { label: "Default Project", type: "select", options: ["MP-001 Labor Support", "CP-001 Villa Construction"] },
              { label: "Basic Salary", type: "number" },
              { label: "Housing Allowance", type: "number" },
              { label: "Transport Allowance", type: "number" },
              { label: "Other Allowance", type: "number" },
              { label: "Overtime Eligible", type: "select", options: ["Yes", "No"] },
              { label: "Status", type: "select", options: ["Active", "Inactive", "On Leave"] }
            ]
          },
          {
            title: "Banking",
            fields: [
              { label: "Bank", type: "select", options: ["Al Rajhi Bank", "SNB", "Riyad Bank"] },
              { label: "Account Number", type: "text", span: 6 },
              { label: "Remarks", type: "textarea", span: 12 }
            ]
          }
        ]
      }
    ]
  },
  {
    id: "phase2",
    name: "Phase 2",
    title: "Project, HRM, Payroll, and Finance Core",
    forms: [
      {
        id: "marketing-opportunity",
        name: "Marketing Opportunity Register",
        module: "Projects • Marketing",
        pageType: "Form + Report",
        purpose: "Capture all available projects in the market and follow them until they move to tendering or are dropped.",
        validations: [
          "Client is required.",
          "Opportunity status is required.",
          "Probability must be between 0 and 100."
        ],
        actions: ["Create", "Save Draft", "Submit", "Move to Tendering", "Print Summary"],
        regions: [
          {
            title: "Opportunity Header",
            fields: [
              { label: "Opportunity Number", type: "text", required: true },
              { label: "Lead Source", type: "select", options: ["Direct Client", "Consultant", "Referral", "Portal", "Cold Call"] },
              { label: "Client", type: "select", options: ["ACME Client", "Red Dunes Contracting", "New Government Client"] },
              { label: "Consultant", type: "select", options: ["Prime Consultant", "Urban Design House", "Not Assigned"] },
              { label: "Project Name", type: "text", required: true, span: 8 },
              { label: "Project Type", type: "select", options: ["Manpower", "Contracting"] },
              { label: "Region", type: "select", options: ["Riyadh", "Jeddah", "Dammam"] },
              { label: "City", type: "text" }
            ]
          },
          {
            title: "Commercial Snapshot",
            fields: [
              { label: "Expected Project Value", type: "number" },
              { label: "Expected Tender Date", type: "date" },
              { label: "Probability %", type: "number" },
              { label: "Assigned Marketing Executive", type: "select", options: ["MKT-001 Sameer", "MKT-002 Faisal", "MKT-003 Omar"] },
              { label: "Opportunity Status", type: "select", options: ["New", "Follow-up", "Qualified", "Moved to Tendering", "Dropped"] },
              { label: "Next Follow-up Date", type: "date" },
              { label: "Competitor Notes", type: "textarea", span: 12 },
              { label: "Remarks", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "marketing-followup",
        name: "Marketing Follow-up Log",
        module: "Projects • Marketing",
        pageType: "Header + Interactive Grid",
        purpose: "Track all marketing follow-up actions, discussions, and next steps for each opportunity.",
        validations: [
          "Follow-up date is required.",
          "Next follow-up date is required when the opportunity remains open."
        ],
        actions: ["Add Follow-up", "Save", "Submit", "Close Opportunity", "Schedule Next Action"],
        regions: [
          {
            title: "Opportunity Summary",
            fields: [
              { label: "Opportunity", type: "select", options: ["OPP-001 Labor Camp Support", "OPP-002 Villa Compound Tender"] },
              { label: "Client", type: "select", options: ["ACME Client", "Red Dunes Contracting"] },
              { label: "Current Status", type: "select", options: ["New", "Follow-up", "Qualified", "Moved to Tendering", "Dropped"] },
              { label: "Assigned Executive", type: "select", options: ["Sameer", "Faisal", "Omar"] }
            ]
          },
          {
            title: "Follow-up Detail",
            fields: [
              { label: "Follow-up Date", type: "date" },
              { label: "Follow-up Type", type: "select", options: ["Call", "Meeting", "Visit", "Email", "WhatsApp"] },
              { label: "Contact Person", type: "text" },
              { label: "Discussion Summary", type: "textarea", span: 12 },
              { label: "Next Action", type: "textarea", span: 8 },
              { label: "Next Follow-up Date", type: "date" },
              { label: "Responsible User", type: "select", options: ["Sameer", "Faisal", "Omar"] },
              { label: "Status Change", type: "select", options: ["No Change", "Qualified", "Moved to Tendering", "Dropped"] }
            ]
          }
        ]
      },
      {
        id: "tender-intake",
        name: "Tender Intake Register",
        module: "Projects • Tendering",
        pageType: "Form",
        purpose: "Select qualified opportunities from Marketing and formally move them into the tendering process.",
        validations: [
          "Marketing opportunity reference is required.",
          "Tender due date cannot be before tender received date."
        ],
        actions: ["Create", "Save Draft", "Submit", "Assign Team", "Open Costing"],
        regions: [
          {
            title: "Tender Intake",
            fields: [
              { label: "Opportunity Reference", type: "select", options: ["OPP-001 Labor Camp Support", "OPP-002 Villa Compound Tender"] },
              { label: "Tender Number", type: "text", required: true },
              { label: "Tender Received Date", type: "date" },
              { label: "Tender Due Date", type: "date" },
              { label: "Bid Bond Required", type: "select", options: ["Yes", "No"] },
              { label: "Submission Type", type: "select", options: ["Portal", "Physical Submission", "Email"] },
              { label: "Tender Coordinator", type: "select", options: ["TDR-001 Khalid", "TDR-002 Nabeel"] },
              { label: "Estimator", type: "select", options: ["EST-001 Junaid", "EST-002 Haris"] },
              { label: "Commercial Reviewer", type: "select", options: ["Finance Manager", "Commercial Head"] },
              { label: "Technical Reviewer", type: "select", options: ["Engineering Manager", "Project Director"] },
              { label: "Tender Status", type: "select", options: ["Draft", "In Progress", "Under Review", "Submitted", "Lost", "Won"] },
              { label: "Remarks", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "tender-costing",
        name: "Tender Costing Sheet",
        module: "Projects • Tendering",
        pageType: "Header + Interactive Grid",
        purpose: "Prepare tender costing with three scenario columns: Good, Middle, and Bad.",
        validations: [
          "Quantity is required for active costing lines.",
          "All three costing scenarios should be maintained for comparison."
        ],
        actions: ["Create", "Save Draft", "Recalculate", "Submit for Review", "Open Profit Analysis"],
        regions: [
          {
            title: "Tender Header",
            fields: [
              { label: "Tender Reference", type: "select", options: ["TDR-2026-001", "TDR-2026-002"] },
              { label: "Project Type", type: "select", options: ["Manpower", "Contracting"] },
              { label: "Currency", type: "select", options: ["SAR", "USD"] },
              { label: "Pricing Basis", type: "select", options: ["BOQ", "Manpower Rate", "Lump Sum"] },
              { label: "Status", type: "select", options: ["Draft", "Reviewed", "Approved"] }
            ]
          },
          {
            title: "Scenario Costing",
            fields: [
              { label: "Cost Code", type: "select", options: ["LAB-001 Skilled Labor", "MAT-001 Cement", "SUB-001 Civil Works"] },
              { label: "Activity", type: "select", options: ["Foundation", "Structural", "MEP", "Manpower Supply"] },
              { label: "BOQ Item", type: "text", span: 8 },
              { label: "Quantity", type: "number" },
              { label: "Unit", type: "select", options: ["Nos", "Hour", "Day", "m2", "m3"] },
              { label: "Good Cost Rate", type: "number" },
              { label: "Good Cost Amount", type: "number" },
              { label: "Middle Cost Rate", type: "number" },
              { label: "Middle Cost Amount", type: "number" },
              { label: "Bad Cost Rate", type: "number" },
              { label: "Bad Cost Amount", type: "number" },
              { label: "Selling Rate", type: "number" },
              { label: "Selling Amount", type: "number" },
              { label: "Remarks", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "tender-profit-analysis",
        name: "Tender Profit Analysis",
        module: "Projects • Tendering",
        pageType: "Form + Summary",
        purpose: "Analyze gross profit and margin under Good, Middle, and Bad costing scenarios before tender submission.",
        validations: [
          "Selected scenario is required.",
          "Tender submission value must be positive."
        ],
        actions: ["Recalculate", "Save", "Submit for Approval", "Approve Submission"],
        regions: [
          {
            title: "Scenario Summary",
            fields: [
              { label: "Tender Reference", type: "select", options: ["TDR-2026-001", "TDR-2026-002"] },
              { label: "Selected Scenario", type: "select", options: ["Good", "Middle", "Bad"] },
              { label: "Direct Cost", type: "number" },
              { label: "Indirect Cost", type: "number" },
              { label: "Overhead Allocation", type: "number" },
              { label: "Risk Allowance", type: "number" },
              { label: "Markup %", type: "number" },
              { label: "Tender Submission Value", type: "number" },
              { label: "Expected Gross Profit", type: "number" },
              { label: "Expected GP %", type: "number" },
              { label: "Break-even Value", type: "number" },
              { label: "Approval Recommendation", type: "select", options: ["Submit", "Revise", "Hold", "Drop"] },
              { label: "Management Remarks", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "project-budget",
        name: "Project Budget",
        module: "Projects",
        pageType: "Header + Interactive Grid",
        purpose: "Capture project budgets by cost code, activity, and line type for project control.",
        validations: [
          "At least one budget line is required.",
          "Budget amount should match quantity multiplied by rate where used."
        ],
        actions: ["Create", "Save Draft", "Submit", "Approve Revision", "Print Budget"],
        regions: [
          {
            title: "Budget Header",
            fields: [
              { label: "Project", type: "select", options: ["MP-001 Labor Support", "CP-001 Villa Construction"] },
              { label: "Revision No", type: "number" },
              { label: "Budget Date", type: "date" },
              { label: "Status", type: "select", options: ["Draft", "Submitted", "Approved"] },
              { label: "Remarks", type: "textarea", span: 12 }
            ]
          },
          {
            title: "Budget Lines",
            fields: [
              { label: "Cost Code", type: "select", options: ["LAB-001 Skilled Labor", "MAT-001 Cement", "SUB-001 Civil Subcontract"] },
              { label: "Activity", type: "select", options: ["Foundation", "Block Work", "MEP"] },
              { label: "Line Type", type: "select", options: ["Labor", "Material", "Subcontract", "Equipment", "Overhead"] },
              { label: "Budget Quantity", type: "number" },
              { label: "Budget Rate", type: "number" },
              { label: "Budget Amount", type: "number" }
            ]
          }
        ]
      },
      {
        id: "attendance-register",
        name: "Attendance Register",
        module: "HRM",
        pageType: "Form + Interactive Grid",
        purpose: "Review daily attendance, adjust hours, and track attendance source before payroll.",
        validations: [
          "Attendance status is required for every line.",
          "Out time cannot be before in time."
        ],
        actions: ["Load Attendance", "Save", "Submit for Approval", "Export"],
        regions: [
          {
            title: "Attendance Filters",
            fields: [
              { label: "Company", type: "select", options: ["Pilot Company"] },
              { label: "Branch", type: "select", options: ["Riyadh Branch"] },
              { label: "Project", type: "select", options: ["MP-001 Labor Support", "CP-001 Villa Construction"] },
              { label: "Attendance Month", type: "month" },
              { label: "Employee", type: "select", options: ["EMP-001 Ahmed", "EMP-002 Bilal", "EMP-003 Kamran"] }
            ]
          },
          {
            title: "Attendance Entry",
            fields: [
              { label: "Attendance Date", type: "date" },
              { label: "Shift", type: "select", options: ["Day", "Night", "General"] },
              { label: "In Time", type: "time" },
              { label: "Out Time", type: "time" },
              { label: "Normal Hours", type: "number" },
              { label: "Overtime Hours", type: "number" },
              { label: "Attendance Status", type: "select", options: ["Present", "Absent", "Leave", "Holiday"] },
              { label: "Attendance Source", type: "select", options: ["Manual", "Import", "Biometric", "Mobile"] }
            ]
          }
        ]
      },
      {
        id: "operations-control-panel",
        name: "Operations Control Panel",
        module: "Projects • Operations",
        pageType: "Form + Dashboard Summary",
        purpose: "Track overall project execution status, cost, billing, collections, and operational risk flags.",
        validations: [
          "Project is required."
        ],
        actions: ["Refresh Status", "Save Note", "Escalate Issue", "Open Coordination"],
        regions: [
          {
            title: "Execution Snapshot",
            fields: [
              { label: "Project", type: "select", options: ["MP-001 Labor Support", "CP-001 Villa Construction"] },
              { label: "Project Manager", type: "select", options: ["PM-001 Tariq", "PM-002 Salman"] },
              { label: "Project Controller", type: "select", options: ["PC-001 Arif", "PC-002 Imran"] },
              { label: "Current Phase", type: "select", options: ["Mobilization", "Execution", "Testing", "Closeout"] },
              { label: "Baseline Budget", type: "number" },
              { label: "Revised Budget", type: "number" },
              { label: "Cost to Date", type: "number" },
              { label: "Billing to Date", type: "number" },
              { label: "Collections to Date", type: "number" },
              { label: "Resource Shortage Flag", type: "select", options: ["Yes", "No"] },
              { label: "Critical Risk Flag", type: "select", options: ["Yes", "No"] },
              { label: "Project Status Note", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "project-coordination-register",
        name: "Project Coordination Register",
        module: "Projects • Operations",
        pageType: "Header + Interactive Grid",
        purpose: "Record internal and external coordination items required to manage the project properly.",
        validations: [
          "Coordination date is required.",
          "Responsible owner is required for open items."
        ],
        actions: ["Add Action", "Save", "Submit", "Close Action", "Print MOM"],
        regions: [
          {
            title: "Coordination Header",
            fields: [
              { label: "Project", type: "select", options: ["MP-001 Labor Support", "CP-001 Villa Construction"] },
              { label: "Coordination Date", type: "date" },
              { label: "Coordination Type", type: "select", options: ["Internal Meeting", "Client Meeting", "Vendor Follow-up", "Site Review"] },
              { label: "Internal / External Party", type: "text", span: 8 },
              { label: "Subject", type: "text", span: 8 }
            ]
          },
          {
            title: "Action Items",
            fields: [
              { label: "Action Required", type: "textarea", span: 8 },
              { label: "Responsible Owner", type: "select", options: ["Project Manager", "Site Engineer", "Procurement", "Store Keeper"] },
              { label: "Target Date", type: "date" },
              { label: "Closure Status", type: "select", options: ["Open", "In Progress", "Closed"] },
              { label: "Closure Note", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "site-task-allocation",
        name: "Site Task Allocation",
        module: "Projects • Site Work",
        pageType: "Form + Report",
        purpose: "Allocate tasks to specific employees on site and define target dates and execution instructions.",
        validations: [
          "Assigned employee is required.",
          "Planned end date cannot be before planned start date."
        ],
        actions: ["Create Task", "Save", "Submit", "Assign", "Print Task Slip"],
        regions: [
          {
            title: "Task Header",
            fields: [
              { label: "Project", type: "select", options: ["CP-001 Villa Construction", "MP-001 Labor Support"] },
              { label: "Site", type: "text" },
              { label: "Task Number", type: "text", required: true },
              { label: "Task Title", type: "text", required: true, span: 8 },
              { label: "Task Type", type: "select", options: ["Civil", "MEP", "Manpower Deployment", "Inspection", "Material Handling"] },
              { label: "Priority", type: "select", options: ["Low", "Medium", "High", "Critical"] },
              { label: "Assigned Employee", type: "select", options: ["EMP-001 Ahmed", "EMP-002 Bilal", "EMP-003 Kamran"] },
              { label: "Assigned By", type: "select", options: ["Site Engineer", "Project Manager", "Supervisor"] },
              { label: "Planned Start Date", type: "date" },
              { label: "Planned End Date", type: "date" },
              { label: "Planned Hours", type: "number" },
              { label: "Task Status", type: "select", options: ["Open", "Assigned", "In Progress", "Completed", "On Hold"] }
            ]
          },
          {
            title: "Execution Reference",
            fields: [
              { label: "Related Activity", type: "select", options: ["Foundation", "Block Work", "Finishing", "Manpower Shift"] },
              { label: "Related Cost Code", type: "select", options: ["LAB-001 Skilled Labor", "MAT-001 Cement", "EQP-001 Equipment Use"] },
              { label: "Instructions", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "site-task-progress",
        name: "Site Task Progress Update",
        module: "Projects • Site Work",
        pageType: "Form + Interactive Grid",
        purpose: "Record task progress, work done, hours spent, issues, and supervisor remarks on site activities.",
        validations: [
          "Progress date is required.",
          "Progress percent must be between 0 and 100."
        ],
        actions: ["Add Progress", "Save", "Submit", "Mark Complete", "Raise Issue"],
        regions: [
          {
            title: "Task Summary",
            fields: [
              { label: "Task Reference", type: "select", options: ["TSK-001 Concrete Pour", "TSK-002 Labor Allocation", "TSK-003 Block Work"] },
              { label: "Project", type: "select", options: ["CP-001 Villa Construction", "MP-001 Labor Support"] },
              { label: "Assigned Employee", type: "select", options: ["EMP-001 Ahmed", "EMP-002 Bilal"] },
              { label: "Task Status", type: "select", options: ["Assigned", "In Progress", "Completed", "On Hold"] }
            ]
          },
          {
            title: "Progress Entry",
            fields: [
              { label: "Progress Date", type: "date" },
              { label: "Progress %", type: "number" },
              { label: "Work Done Summary", type: "textarea", span: 12 },
              { label: "Hours Spent", type: "number" },
              { label: "Material Used Note", type: "textarea", span: 6 },
              { label: "Equipment Used Note", type: "textarea", span: 6 },
              { label: "Blocker / Issue", type: "textarea", span: 12 },
              { label: "Supervisor Comment", type: "textarea", span: 12 },
              { label: "Next Action", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "site-daily-log",
        name: "Site Daily Log",
        module: "Projects • Site Work",
        pageType: "Form",
        purpose: "Capture daily site conditions, labor deployment, activities, materials, equipment, and delays.",
        validations: [
          "Project is required.",
          "Log date is required."
        ],
        actions: ["Create Log", "Save", "Submit", "Print Daily Report"],
        regions: [
          {
            title: "Daily Site Summary",
            fields: [
              { label: "Project", type: "select", options: ["CP-001 Villa Construction", "MP-001 Labor Support"] },
              { label: "Site", type: "text" },
              { label: "Log Date", type: "date" },
              { label: "Weather", type: "select", options: ["Clear", "Hot", "Dusty", "Rainy"] },
              { label: "Supervisor", type: "select", options: ["SUP-001 Javed", "SUP-002 Arslan"] },
              { label: "Labor Count", type: "number" },
              { label: "Major Activities Done", type: "textarea", span: 12 },
              { label: "Material Received", type: "textarea", span: 6 },
              { label: "Equipment Used", type: "textarea", span: 6 },
              { label: "Safety Observations", type: "textarea", span: 12 },
              { label: "Delay Note", type: "textarea", span: 12 },
              { label: "General Remarks", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "leave-request",
        name: "Leave Request",
        module: "HRM",
        pageType: "Form",
        purpose: "Capture employee leave applications with balance check and approval flow.",
        validations: [
          "Leave balance should be sufficient for the requested leave type.",
          "End date cannot be earlier than start date."
        ],
        actions: ["Create", "Save", "Submit", "Approve", "Reject"],
        regions: [
          {
            title: "Leave Application",
            fields: [
              { label: "Employee", type: "select", options: ["EMP-001 Ahmed", "EMP-002 Bilal"] },
              { label: "Leave Type", type: "select", options: ["Annual Leave", "Sick Leave", "Emergency Leave"] },
              { label: "Request Date", type: "date" },
              { label: "Start Date", type: "date" },
              { label: "End Date", type: "date" },
              { label: "Total Days", type: "number" },
              { label: "Leave Balance", type: "number" },
              { label: "Covering Employee", type: "select", options: ["EMP-003 Kamran", "EMP-004 Salman"] },
              { label: "Remarks", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "payroll-run",
        name: "Payroll Run",
        module: "Payroll",
        pageType: "Wizard",
        purpose: "Generate draft payroll from attendance and employee master data for review and posting.",
        validations: [
          "Payroll month is required.",
          "Payroll cannot post until approval is completed."
        ],
        actions: ["Generate Draft", "Recalculate", "Submit for Approval", "Post Payroll"],
        regions: [
          {
            title: "Run Parameters",
            fields: [
              { label: "Company", type: "select", options: ["Pilot Company"] },
              { label: "Payroll Month", type: "month" },
              { label: "Run Type", type: "select", options: ["Regular", "Final", "Adjustment"] },
              { label: "Branch Filter", type: "select", options: ["All", "Riyadh Branch"] },
              { label: "Project Filter", type: "select", options: ["All", "MP-001 Labor Support", "CP-001 Villa Construction"] },
              { label: "Employee Category", type: "select", options: ["All", "Skilled", "Unskilled", "Staff"] }
            ]
          },
          {
            title: "Run Summary",
            fields: [
              { label: "Employee Count", type: "number" },
              { label: "Basic Total", type: "number" },
              { label: "Allowance Total", type: "number" },
              { label: "Overtime Total", type: "number" },
              { label: "Deduction Total", type: "number" },
              { label: "Net Payroll", type: "number" }
            ]
          }
        ]
      },
      {
        id: "journal-voucher",
        name: "Journal Voucher",
        module: "Accounts",
        pageType: "Transaction Header + Lines",
        purpose: "Create balanced journal entries with project, cost center, and cost code visibility.",
        validations: [
          "Voucher must be balanced before posting.",
          "Voucher date must fall in an open accounting period."
        ],
        actions: ["Create", "Save Draft", "Submit", "Approve", "Post", "Print Voucher"],
        regions: [
          {
            title: "Voucher Header",
            fields: [
              { label: "Company", type: "select", options: ["Pilot Company"] },
              { label: "Branch", type: "select", options: ["Riyadh Branch"] },
              { label: "Voucher Type", type: "select", options: ["JV", "Adjustment", "Accrual"] },
              { label: "Voucher No", type: "text" },
              { label: "Voucher Date", type: "date" },
              { label: "Project", type: "select", options: ["Optional", "MP-001 Labor Support", "CP-001 Villa Construction"] },
              { label: "Narration", type: "textarea", span: 12 }
            ]
          },
          {
            title: "Voucher Lines",
            fields: [
              { label: "Account", type: "select", options: ["501010 Salary Expense", "102010 Main Bank", "201010 Accrued Expenses"] },
              { label: "Cost Center", type: "select", options: ["HO Admin", "Project Ops"] },
              { label: "Cost Code", type: "select", options: ["LAB-001 Skilled Labor", "OVH-001 General Admin"] },
              { label: "Project", type: "select", options: ["Optional", "MP-001 Labor Support"] },
              { label: "Debit Amount", type: "number" },
              { label: "Credit Amount", type: "number" },
              { label: "Line Description", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "ap-invoice",
        name: "AP Invoice",
        module: "Accounts",
        pageType: "Transaction Header + Lines",
        purpose: "Record supplier invoices and distribute expenses to projects and cost codes.",
        validations: [
          "Supplier is required.",
          "Supplier invoice number should be unique where policy applies."
        ],
        actions: ["Create", "Save", "Submit", "Approve", "Post", "Attach Invoice"],
        regions: [
          {
            title: "Invoice Header",
            fields: [
              { label: "Company", type: "select", options: ["Pilot Company"] },
              { label: "Supplier", type: "select", options: ["BuildMart Trading", "Makkah Tools"] },
              { label: "Invoice No", type: "text" },
              { label: "Invoice Date", type: "date" },
              { label: "Due Date", type: "date" },
              { label: "Project", type: "select", options: ["Optional", "CP-001 Villa Construction"] },
              { label: "Currency", type: "select", options: ["SAR", "USD"] },
              { label: "Payment Terms", type: "select", options: ["Immediate", "30 Days", "60 Days"] }
            ]
          },
          {
            title: "Invoice Lines",
            fields: [
              { label: "Expense / Inventory Account", type: "select", options: ["511010 Cement Expense", "141010 Inventory Clearing"] },
              { label: "Description", type: "text", span: 8 },
              { label: "Quantity", type: "number" },
              { label: "Unit Rate", type: "number" },
              { label: "Amount", type: "number" },
              { label: "Project", type: "select", options: ["Optional", "CP-001 Villa Construction"] },
              { label: "Cost Code", type: "select", options: ["MAT-001 Cement", "MAT-002 Steel"] },
              { label: "Tax", type: "number" }
            ]
          }
        ]
      },
      {
        id: "bank-reconciliation",
        name: "Bank Reconciliation Workbench",
        module: "Cash and Bank",
        pageType: "Split View Workbench",
        purpose: "Review unmatched bank statement lines and link them to ledger transactions.",
        validations: [
          "Adjustment entries require finance approval.",
          "Matched amount cannot exceed statement line balance."
        ],
        actions: ["Import Statement", "Auto Match", "Manual Match", "Create Adjustment", "Finalize Reconciliation"],
        regions: [
          {
            title: "Statement Selection",
            fields: [
              { label: "Bank Account", type: "select", options: ["Main Bank", "Payroll Bank"] },
              { label: "Statement Date From", type: "date" },
              { label: "Statement Date To", type: "date" },
              { label: "Reconciliation Status", type: "select", options: ["Unmatched", "Matched", "Review"] }
            ]
          },
          {
            title: "Matching Detail",
            fields: [
              { label: "External Txn ID", type: "text" },
              { label: "Description", type: "text", span: 8 },
              { label: "Debit", type: "number" },
              { label: "Credit", type: "number" },
              { label: "Matched Amount", type: "number" },
              { label: "Match Remarks", type: "textarea", span: 12 }
            ]
          }
        ]
      }
    ]
  },
  {
    id: "phase3",
    name: "Phase 3",
    title: "Inventory, Procurement, Fixed Assets, and Gate",
    forms: [
      {
        id: "item-master",
        name: "Item Master",
        module: "Inventory",
        pageType: "Master Form",
        purpose: "Maintain stock, asset, service, and consumable items with costing and control flags.",
        validations: [
          "Item code must be unique.",
          "Item type controls inventory behavior."
        ],
        actions: ["Create", "Save", "Submit", "Deactivate"],
        regions: [
          {
            title: "Item Identity",
            fields: [
              { label: "Item Code", type: "text" },
              { label: "Item Name", type: "text", span: 8 },
              { label: "Item Category", type: "select", options: ["Material", "Tool", "Equipment", "Service"] },
              { label: "UOM", type: "select", options: ["Nos", "Bag", "Ton", "m3"] },
              { label: "Item Type", type: "select", options: ["Stock", "Service", "Asset", "Consumable"] },
              { label: "Status", type: "select", options: ["Active", "Inactive"] }
            ]
          },
          {
            title: "Costing and Reorder",
            fields: [
              { label: "Standard Cost", type: "number" },
              { label: "Average Cost", type: "number" },
              { label: "Reorder Level", type: "number" },
              { label: "Minimum Quantity", type: "number" },
              { label: "Maximum Quantity", type: "number" },
              { label: "Serial Tracking", type: "select", options: ["Yes", "No"] },
              { label: "Batch Tracking", type: "select", options: ["Yes", "No"] }
            ]
          }
        ]
      },
      {
        id: "purchase-requisition",
        name: "Purchase Requisition",
        module: "Procurement",
        pageType: "Transaction Header + Lines",
        purpose: "Capture requests for material and service procurement with project linkage.",
        validations: [
          "Required-by date cannot be earlier than requisition date.",
          "At least one requisition line is required."
        ],
        actions: ["Create", "Save Draft", "Submit", "Approve", "Convert to RFQ"],
        regions: [
          {
            title: "Requisition Header",
            fields: [
              { label: "Company", type: "select", options: ["Pilot Company"] },
              { label: "Branch", type: "select", options: ["Riyadh Branch"] },
              { label: "Project", type: "select", options: ["CP-001 Villa Construction", "MP-001 Labor Support"] },
              { label: "Requisition Date", type: "date" },
              { label: "Required By Date", type: "date" },
              { label: "Requester", type: "select", options: ["Site Engineer", "Project Controller", "Store Keeper"] },
              { label: "Priority", type: "select", options: ["Low", "Normal", "Urgent"] }
            ]
          },
          {
            title: "Requisition Lines",
            fields: [
              { label: "Item", type: "select", options: ["Cement", "Steel Rebar", "Safety Helmet"] },
              { label: "Description", type: "text", span: 8 },
              { label: "UOM", type: "select", options: ["Bag", "Ton", "Nos"] },
              { label: "Requested Quantity", type: "number" },
              { label: "Estimated Rate", type: "number" },
              { label: "Estimated Amount", type: "number" },
              { label: "Cost Code", type: "select", options: ["MAT-001 Cement", "MAT-002 Steel"] }
            ]
          }
        ]
      },
      {
        id: "purchase-order",
        name: "Purchase Order",
        module: "Procurement",
        pageType: "Transaction Header + Lines",
        purpose: "Issue formal purchase orders to suppliers based on approved requisitions or RFQs.",
        validations: [
          "Supplier is required.",
          "PO lines must contain quantity and rate."
        ],
        actions: ["Create", "Save", "Submit", "Approve", "Print PO", "Email Supplier"],
        regions: [
          {
            title: "PO Header",
            fields: [
              { label: "Supplier", type: "select", options: ["BuildMart Trading", "Makkah Tools"] },
              { label: "PO Number", type: "text" },
              { label: "PO Date", type: "date" },
              { label: "Currency", type: "select", options: ["SAR", "USD"] },
              { label: "Payment Terms", type: "select", options: ["30 Days", "60 Days", "Immediate"] },
              { label: "Delivery Location", type: "text", span: 8 },
              { label: "Project", type: "select", options: ["Optional", "CP-001 Villa Construction"] }
            ]
          },
          {
            title: "PO Lines",
            fields: [
              { label: "Item", type: "select", options: ["Cement", "Steel Rebar", "Safety Helmet"] },
              { label: "Description", type: "text", span: 8 },
              { label: "Ordered Quantity", type: "number" },
              { label: "Unit Rate", type: "number" },
              { label: "Amount", type: "number" },
              { label: "Warehouse", type: "select", options: ["Main Store", "Project Store"] },
              { label: "Cost Code", type: "select", options: ["MAT-001 Cement", "MAT-002 Steel"] }
            ]
          }
        ]
      },
      {
        id: "goods-receipt-note",
        name: "Goods Receipt Note",
        module: "Inventory",
        pageType: "Transaction Header + Lines",
        purpose: "Receive goods against purchase orders and update warehouse stock.",
        validations: [
          "Accepted quantity plus rejected quantity must equal received quantity.",
          "Receipt cannot exceed open PO quantity unless authorized."
        ],
        actions: ["Create", "Save", "Submit", "Approve", "Post to Stock"],
        regions: [
          {
            title: "Receipt Header",
            fields: [
              { label: "Warehouse", type: "select", options: ["Main Store", "Project Store"] },
              { label: "Supplier", type: "select", options: ["BuildMart Trading"] },
              { label: "PO Reference", type: "select", options: ["PO-2026-001", "PO-2026-002"] },
              { label: "Receipt Date", type: "date" },
              { label: "Invoice Reference", type: "text" }
            ]
          },
          {
            title: "Receipt Lines",
            fields: [
              { label: "Item", type: "select", options: ["Cement", "Steel Rebar"] },
              { label: "Ordered Quantity", type: "number" },
              { label: "Received Quantity", type: "number" },
              { label: "Accepted Quantity", type: "number" },
              { label: "Rejected Quantity", type: "number" },
              { label: "Batch Number", type: "text" },
              { label: "Unit Cost", type: "number" }
            ]
          }
        ]
      },
      {
        id: "material-issue",
        name: "Material Issue",
        module: "Inventory",
        pageType: "Transaction Header + Lines",
        purpose: "Issue materials from stores to projects with cost code visibility for consumption analysis.",
        validations: [
          "Issue quantity cannot exceed available quantity without authorization.",
          "Project and cost code are mandatory."
        ],
        actions: ["Create", "Save", "Submit", "Approve", "Post Issue"],
        regions: [
          {
            title: "Issue Header",
            fields: [
              { label: "Warehouse", type: "select", options: ["Main Store", "Project Store"] },
              { label: "Issue Date", type: "date" },
              { label: "Project", type: "select", options: ["CP-001 Villa Construction"] },
              { label: "Receiver", type: "select", options: ["Site Engineer", "Foreman"] },
              { label: "Reference Type", type: "select", options: ["PR", "Work Order", "Manual"] }
            ]
          },
          {
            title: "Issue Lines",
            fields: [
              { label: "Item", type: "select", options: ["Cement", "Steel Rebar", "Safety Helmet"] },
              { label: "Available Quantity", type: "number" },
              { label: "Issue Quantity", type: "number" },
              { label: "Unit Cost", type: "number" },
              { label: "Amount", type: "number" },
              { label: "Cost Code", type: "select", options: ["MAT-001 Cement", "MAT-002 Steel"] },
              { label: "Activity", type: "select", options: ["Foundation", "Block Work"] }
            ]
          }
        ]
      },
      {
        id: "asset-register",
        name: "Asset Register",
        module: "Fixed Assets",
        pageType: "Master-Detail Form",
        purpose: "Create asset profiles, control depreciation setup, and assign assets to projects or employees.",
        validations: [
          "In-service date cannot be before purchase date.",
          "Useful life is required for depreciable assets."
        ],
        actions: ["Create", "Save", "Submit", "Assign", "Run Depreciation"],
        regions: [
          {
            title: "Asset Identity",
            fields: [
              { label: "Asset Code", type: "text" },
              { label: "Asset Name", type: "text", span: 8 },
              { label: "Asset Category", type: "select", options: ["Vehicle", "Heavy Equipment", "IT Equipment", "Furniture"] },
              { label: "Asset Class", type: "select", options: ["Plant", "Transport", "Office"] }
            ]
          },
          {
            title: "Acquisition and Assignment",
            fields: [
              { label: "Purchase Date", type: "date" },
              { label: "In-Service Date", type: "date" },
              { label: "Acquisition Cost", type: "number" },
              { label: "Residual Value", type: "number" },
              { label: "Useful Life Months", type: "number" },
              { label: "Depreciation Method", type: "select", options: ["Straight Line", "Reducing Balance"] },
              { label: "Project", type: "select", options: ["Optional", "CP-001 Villa Construction"] },
              { label: "Custodian Employee", type: "select", options: ["EMP-001 Ahmed", "EMP-002 Bilal"] },
              { label: "Location", type: "text" },
              { label: "Status", type: "select", options: ["Active", "Disposed", "In Maintenance"] }
            ]
          }
        ]
      },
      {
        id: "gate-pass",
        name: "Material In/Out Gate Pass",
        module: "Gate",
        pageType: "Header + Lines",
        purpose: "Control physical material movement at the gate with document reference and vehicle details.",
        validations: [
          "Material-out movement must reference an approved issue or dispatch document.",
          "At least one material line is required."
        ],
        actions: ["Create", "Save", "Submit", "Approve", "Print Gate Pass"],
        regions: [
          {
            title: "Gate Pass Header",
            fields: [
              { label: "Gate Pass No", type: "text" },
              { label: "Movement Type", type: "select", options: ["Material In", "Material Out"] },
              { label: "Branch", type: "select", options: ["Riyadh Branch"] },
              { label: "Project", type: "select", options: ["CP-001 Villa Construction"] },
              { label: "Vehicle Number", type: "text" },
              { label: "Requester", type: "select", options: ["Store Keeper", "Site Engineer"] },
              { label: "Movement DateTime", type: "datetime-local", span: 6 }
            ]
          },
          {
            title: "Material Lines",
            fields: [
              { label: "Item", type: "select", options: ["Cement", "Steel Rebar"] },
              { label: "Quantity", type: "number" },
              { label: "Unit", type: "select", options: ["Bag", "Ton", "Nos"] },
              { label: "Related Document", type: "text", span: 6 },
              { label: "Remarks", type: "textarea", span: 12 }
            ]
          }
        ]
      }
    ]
  },
  {
    id: "phase4",
    name: "Phase 4",
    title: "Integrations, Subcontracting, Billing, and Mobile Readiness",
    forms: [
      {
        id: "api-client-registry",
        name: "API Client Registry",
        module: "Integrations",
        pageType: "Form + Report",
        purpose: "Register trusted apps, external systems, and service clients for controlled API access.",
        validations: [
          "Client code must be unique.",
          "Auth type is required."
        ],
        actions: ["Create", "Save", "Submit", "Deactivate", "Rotate Credentials"],
        regions: [
          {
            title: "Client Profile",
            fields: [
              { label: "Client Code", type: "text" },
              { label: "Client Name", type: "text", span: 8 },
              { label: "Auth Type", type: "select", options: ["API Key", "OAuth2", "Signed Request"] },
              { label: "Allowed Scope", type: "select", options: ["Attendance Only", "Reporting Only", "Full Integration"] },
              { label: "Rate Limit Profile", type: "select", options: ["Standard", "High Volume", "Restricted"] },
              { label: "Status", type: "select", options: ["Active", "Inactive"] }
            ]
          }
        ]
      },
      {
        id: "bank-feed-config",
        name: "Bank Feed Configuration",
        module: "Cash and Bank",
        pageType: "Form",
        purpose: "Configure direct bank account integrations for statement fetch and automated reconciliation support.",
        validations: [
          "Selected bank account must be marked for direct feed.",
          "Fetch frequency and provider are required."
        ],
        actions: ["Save", "Test Connection", "Fetch Sample", "Activate Feed"],
        regions: [
          {
            title: "Connection Setup",
            fields: [
              { label: "Bank Account", type: "select", options: ["Main Bank", "Payroll Bank"] },
              { label: "Feed Provider", type: "select", options: ["Bank API", "Aggregator", "SFTP Statement"] },
              { label: "API Base URL", type: "url", span: 8 },
              { label: "Credential Reference", type: "text", span: 6 },
              { label: "Fetch Frequency", type: "select", options: ["Daily", "Twice Daily", "Hourly"] },
              { label: "Statement Date Strategy", type: "select", options: ["Posting Date", "Value Date", "Both"] },
              { label: "Auto-Match Tolerance", type: "number" }
            ]
          }
        ]
      },
      {
        id: "subcontract-register",
        name: "Subcontract Register",
        module: "Projects",
        pageType: "Master-Detail Form",
        purpose: "Maintain subcontract agreements against contracting projects, including work packages and retention.",
        validations: [
          "Project must be a contracting project.",
          "Contract value must be non-negative."
        ],
        actions: ["Create", "Save", "Submit", "Approve", "Print Contract"],
        regions: [
          {
            title: "Subcontract Header",
            fields: [
              { label: "Project", type: "select", options: ["CP-001 Villa Construction"] },
              { label: "Subcontract Number", type: "text" },
              { label: "Subcontractor", type: "select", options: ["Blue Sand Works", "Elite Civil Team"] },
              { label: "Start Date", type: "date" },
              { label: "End Date", type: "date" },
              { label: "Contract Value", type: "number" },
              { label: "Retention %", type: "number" },
              { label: "Payment Terms", type: "select", options: ["30 Days", "45 Days", "Milestone"] }
            ]
          },
          {
            title: "Work Packages",
            fields: [
              { label: "BOQ / Work Package", type: "text", span: 8 },
              { label: "Quantity", type: "number" },
              { label: "Rate", type: "number" },
              { label: "Amount", type: "number" },
              { label: "Remarks", type: "textarea", span: 12 }
            ]
          }
        ]
      },
      {
        id: "client-billing",
        name: "Client Billing / IPC",
        module: "Projects",
        pageType: "Transaction Header + Lines",
        purpose: "Create client bills for manpower services or contracting progress certification.",
        validations: [
          "Billing period is required.",
          "Billing type controls which basis data is expected."
        ],
        actions: ["Create", "Save", "Submit", "Approve", "Generate AR Invoice", "Print IPC"],
        regions: [
          {
            title: "Billing Header",
            fields: [
              { label: "Project", type: "select", options: ["MP-001 Labor Support", "CP-001 Villa Construction"] },
              { label: "Client", type: "select", options: ["ACME Client", "Red Dunes Contracting"] },
              { label: "Billing Number", type: "text" },
              { label: "Billing Date", type: "date" },
              { label: "Period From", type: "date" },
              { label: "Period To", type: "date" },
              { label: "Billing Type", type: "select", options: ["Manpower", "Progress", "Milestone"] },
              { label: "Retention %", type: "number" }
            ]
          },
          {
            title: "Billing Lines",
            fields: [
              { label: "Basis Line", type: "text", span: 6 },
              { label: "Description", type: "text", span: 6 },
              { label: "Quantity", type: "number" },
              { label: "Rate", type: "number" },
              { label: "Amount", type: "number" },
              { label: "Retention Amount", type: "number" },
              { label: "Net Bill Amount", type: "number" }
            ]
          }
        ]
      },
      {
        id: "mobile-sync-monitor",
        name: "Mobile Attendance Sync Monitor",
        module: "Integrations",
        pageType: "Dashboard + Drilldown",
        purpose: "Review attendance data received from the future mobile app and clear sync exceptions.",
        validations: [
          "Duplicate records should be flagged before final attendance approval."
        ],
        actions: ["Refresh Sync", "Review Batch", "Approve Records", "Resend Failed"],
        regions: [
          {
            title: "Sync Filters",
            fields: [
              { label: "Batch ID", type: "text" },
              { label: "Project", type: "select", options: ["MP-001 Labor Support", "CP-001 Villa Construction"] },
              { label: "Sync Status", type: "select", options: ["Pending", "Approved", "Failed", "Duplicate"] },
              { label: "Date From", type: "date" },
              { label: "Date To", type: "date" }
            ]
          },
          {
            title: "Sync Detail",
            fields: [
              { label: "Employee", type: "select", options: ["EMP-001 Ahmed", "EMP-002 Bilal"] },
              { label: "Check-In Time", type: "datetime-local" },
              { label: "Location Captured", type: "text", span: 8 },
              { label: "Error Reason", type: "textarea", span: 12 }
            ]
          }
        ]
      }
    ]
  },
  {
    id: "phase5",
    name: "Phase 5",
    title: "Analytics, Forecasting, and Optimization",
    forms: [
      {
        id: "executive-dashboard-filters",
        name: "Executive Command Center Filters",
        module: "Analytics",
        pageType: "Dashboard Parameter Form",
        purpose: "Drive executive-level reporting by company, branch, project portfolio, and date range.",
        validations: [
          "Date range is required for dashboard refresh."
        ],
        actions: ["Apply Filters", "Save View", "Share View"],
        regions: [
          {
            title: "Scope Selection",
            fields: [
              { label: "Company", type: "select", options: ["Pilot Company"] },
              { label: "Branch", type: "select", options: ["All", "Riyadh Branch", "Jeddah Branch"] },
              { label: "Project Portfolio", type: "select", options: ["All", "Manpower Projects", "Contracting Projects"] },
              { label: "Date From", type: "date" },
              { label: "Date To", type: "date" },
              { label: "Currency View", type: "select", options: ["SAR", "USD"] }
            ]
          }
        ]
      },
      {
        id: "kpi-definition",
        name: "KPI Definition",
        module: "Analytics",
        pageType: "Form + Report",
        purpose: "Define KPI metadata, thresholds, and calculation source views for reporting governance.",
        validations: [
          "Calculation source view is required.",
          "Thresholds must be numeric."
        ],
        actions: ["Create", "Save", "Submit", "Activate", "Test KPI"],
        regions: [
          {
            title: "KPI Configuration",
            fields: [
              { label: "KPI Code", type: "text" },
              { label: "KPI Name", type: "text", span: 8 },
              { label: "Business Owner", type: "select", options: ["Finance", "Projects", "HR", "Management"] },
              { label: "Formula Reference", type: "text", span: 6 },
              { label: "Source View", type: "text", span: 6 },
              { label: "Warning Threshold", type: "number" },
              { label: "Critical Threshold", type: "number" },
              { label: "Status", type: "select", options: ["Active", "Inactive"] }
            ]
          }
        ]
      },
      {
        id: "alert-rule-setup",
        name: "Alert Rule Setup",
        module: "Analytics",
        pageType: "Form + Report",
        purpose: "Configure alert rules for overruns, delays, anomalies, and executive escalations.",
        validations: [
          "Recipient role is required.",
          "Alert type and KPI source must be selected."
        ],
        actions: ["Create", "Save", "Submit", "Activate Rule"],
        regions: [
          {
            title: "Alert Logic",
            fields: [
              { label: "Alert Code", type: "text" },
              { label: "Alert Name", type: "text", span: 8 },
              { label: "Alert Type", type: "select", options: ["Budget Overrun", "Low Collection", "Payroll Spike", "Stock Anomaly"] },
              { label: "Source KPI", type: "select", options: ["Project Margin", "Collection Efficiency", "Labor Utilization"] },
              { label: "Threshold Logic", type: "text", span: 8 },
              { label: "Recipient Role", type: "select", options: ["Finance Manager", "Project Manager", "Managing Director"] },
              { label: "Escalation Days", type: "number" },
              { label: "Active Flag", type: "select", options: ["Yes", "No"] }
            ]
          }
        ]
      },
      {
        id: "ai-insight-review",
        name: "AI Insight Review Queue",
        module: "Analytics",
        pageType: "Interactive Report + Review Form",
        purpose: "Allow human review of AI-generated operational insights before action is taken.",
        validations: [
          "Action decision should be provided before closing review."
        ],
        actions: ["Refresh Queue", "Approve Insight", "Dismiss Insight", "Assign Owner"],
        regions: [
          {
            title: "Insight Filters",
            fields: [
              { label: "Domain", type: "select", options: ["Projects", "Finance", "HR", "Inventory"] },
              { label: "Severity", type: "select", options: ["Low", "Medium", "High"] },
              { label: "Review Status", type: "select", options: ["Pending", "Approved", "Dismissed"] }
            ]
          },
          {
            title: "Review Detail",
            fields: [
              { label: "Recommendation Summary", type: "textarea", span: 12 },
              { label: "Reviewer Note", type: "textarea", span: 12 },
              { label: "Action Decision", type: "select", options: ["Approve", "Dismiss", "Escalate"] },
              { label: "Assigned Owner", type: "select", options: ["Finance Manager", "Project Controller", "HR Manager"] }
            ]
          }
        ]
      }
    ]
  }
];

const phaseSelect = document.getElementById("phaseSelect");
const formSearch = document.getElementById("formSearch");
const formNav = document.getElementById("formNav");
const formCanvas = document.getElementById("formCanvas");
const formTitle = document.getElementById("formTitle");
const formSubtitle = document.getElementById("formSubtitle");
const formPurpose = document.getElementById("formPurpose");
const validationList = document.getElementById("validationList");
const actionList = document.getElementById("actionList");
const metricPhase = document.getElementById("metricPhase");
const metricModule = document.getElementById("metricModule");
const metricFields = document.getElementById("metricFields");
const metricRegions = document.getElementById("metricRegions");
const prevFormBtn = document.getElementById("prevFormBtn");
const nextFormBtn = document.getElementById("nextFormBtn");

let currentPhaseId = phases[0].id;
let currentFormId = phases[0].forms[0].id;

function init() {
  renderPhaseSelect();
  renderNav();
  renderForm();
  phaseSelect.addEventListener("change", onPhaseChange);
  formSearch.addEventListener("input", renderNav);
  prevFormBtn.addEventListener("click", () => moveForm(-1));
  nextFormBtn.addEventListener("click", () => moveForm(1));
}

function renderPhaseSelect() {
  phaseSelect.innerHTML = phases
    .map(
      phase =>
        `<option value="${phase.id}" ${phase.id === currentPhaseId ? "selected" : ""}>${phase.name} - ${phase.title}</option>`
    )
    .join("");
}

function onPhaseChange(event) {
  currentPhaseId = event.target.value;
  currentFormId = getCurrentPhase().forms[0].id;
  renderNav();
  renderForm();
}

function getCurrentPhase() {
  return phases.find(phase => phase.id === currentPhaseId);
}

function getCurrentForm() {
  return getCurrentPhase().forms.find(form => form.id === currentFormId);
}

function renderNav() {
  const phase = getCurrentPhase();
  const query = formSearch.value.trim().toLowerCase();
  const forms = phase.forms.filter(form => {
    if (!query) return true;
    const haystack = [
      form.name,
      form.module,
      form.purpose,
      ...form.regions.flatMap(region => [region.title, ...region.fields.map(field => field.label)])
    ]
      .join(" ")
      .toLowerCase();
    return haystack.includes(query);
  });

  formNav.innerHTML = forms.length
    ? forms
        .map(
          form => `
            <button class="nav-btn ${form.id === currentFormId ? "active" : ""}" data-form-id="${form.id}">
              ${form.name}
              <small>${form.module}</small>
            </button>
          `
        )
        .join("")
    : `<div class="empty-state">No forms matched your search.</div>`;

  [...formNav.querySelectorAll(".nav-btn")].forEach(button => {
    button.addEventListener("click", () => {
      currentFormId = button.dataset.formId;
      renderNav();
      renderForm();
    });
  });

  if (!forms.some(form => form.id === currentFormId) && forms[0]) {
    currentFormId = forms[0].id;
    renderNav();
    renderForm();
  }
}

function renderForm() {
  const phase = getCurrentPhase();
  const form = getCurrentForm();
  if (!form) return;

  formTitle.textContent = form.name;
  formSubtitle.textContent = `${phase.name} • ${phase.title} • ${form.pageType}`;
  formPurpose.textContent = form.purpose;
  metricPhase.textContent = phase.name;
  metricModule.textContent = form.module;
  metricFields.textContent = form.regions.reduce((sum, region) => sum + region.fields.length, 0);
  metricRegions.textContent = form.regions.length;

  validationList.innerHTML = form.validations.map(item => `<li>${item}</li>`).join("");
  actionList.innerHTML = form.actions.map(item => `<li>${item}</li>`).join("");

  formCanvas.innerHTML = `
    <form class="form-shell">
      <div class="form-meta">
        <span class="meta-pill">${form.module}</span>
        <span class="meta-pill">${form.pageType}</span>
        <span class="meta-pill">${phase.name}</span>
      </div>
      <div class="region-grid">
        ${form.regions.map(renderRegion).join("")}
      </div>
      <div class="form-footer">
        ${form.actions.map((action, index) => `<button type="button" class="${index === 0 ? "primary-btn" : "secondary-btn"}">${action}</button>`).join("")}
      </div>
      <div class="inline-summary">Prototype form for browser review. It demonstrates structure, regions, inputs, and action flow for the future Oracle APEX page.</div>
    </form>
  `;
}

function renderRegion(region) {
  return `
    <section class="region-card">
      <h3>${region.title}</h3>
      <div class="field-grid">
        ${region.fields.map(renderField).join("")}
      </div>
    </section>
  `;
}

function renderField(field) {
  const spanClass = field.span ? `span-${field.span}` : "";
  return `
    <div class="field ${spanClass}">
      <label>${field.label}${field.required ? " *" : ""}</label>
      ${renderControl(field)}
      <div class="field-note">${field.required ? "Required field" : "Optional field"}</div>
    </div>
  `;
}

function renderControl(field) {
  const placeholder = field.label;
  switch (field.type) {
    case "select":
      return `<select>${field.options.map(option => `<option>${option}</option>`).join("")}</select>`;
    case "textarea":
      return `<textarea placeholder="${placeholder}"></textarea>`;
    case "number":
      return `<input type="number" placeholder="${placeholder}">`;
    case "date":
      return `<input type="date">`;
    case "time":
      return `<input type="time">`;
    case "month":
      return `<input type="month">`;
    case "datetime-local":
      return `<input type="datetime-local">`;
    case "email":
      return `<input type="email" placeholder="${placeholder}">`;
    case "tel":
      return `<input type="tel" placeholder="${placeholder}">`;
    case "url":
      return `<input type="url" placeholder="${placeholder}">`;
    default:
      return `<input type="text" placeholder="${placeholder}">`;
  }
}

function moveForm(direction) {
  const phase = getCurrentPhase();
  const index = phase.forms.findIndex(form => form.id === currentFormId);
  const nextIndex = index + direction;
  if (nextIndex < 0 || nextIndex >= phase.forms.length) return;
  currentFormId = phase.forms[nextIndex].id;
  renderNav();
  renderForm();
}

init();
