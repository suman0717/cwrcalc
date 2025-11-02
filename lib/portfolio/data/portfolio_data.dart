import '../models/project_model.dart';
import '../models/experience_model.dart';
import '../models/skill_model.dart';
import '../models/stats_model.dart';

class PortfolioData {
  static const String fullName = "Suman Kumar Chandan";
  static const String title = "Senior Consultant | Low-Code/No-Code Solutions Architect";
  static const String location = "Ghaziabad, Uttar Pradesh, India";
  static const String phone = "+91-9636015057";
  static const String email = "suman0717@gmail.com";
  static const String linkedIn = "linkedin.com/in/suman-chandan-676b00b4/";
  
  static const String summary = 
    "Highly accomplished and results-driven Senior Software Engineer with 9+ years of experience in full-stack development, specializing in Low-Code/No-Code (LCNC) platforms and enterprise solution delivery. Proven expertise in architecting, designing, and implementing complex, scalable solutions using LCNC tools (AwareIM, FlutterFlow, Bubble, SISENSE) integrated with modern technologies (Flutter, AWS). Strong background in end-to-end project ownership, customer engagement, and translating complex business requirements into technically sound, ATS-aligned solutions.";

  static PortfolioStats getStats() {
    return PortfolioStats(
      yearsExperience: 9,
      projectsCompleted: 50,
      appsPublished: 15,
      countriesServed: 5,
    );
  }

  static List<SkillCategory> getSkills() {
    return [
      SkillCategory(
        name: "Low-Code/No-Code Platforms",
        skills: [
          Skill(name: "AwareIM", category: "LCNC", level: 5),
          Skill(name: "FlutterFlow", category: "LCNC", level: 5),
          Skill(name: "Bubble", category: "LCNC", level: 4),
          Skill(name: "Mendix", category: "LCNC", level: 4),
          Skill(name: "Power Automate", category: "LCNC", level: 4),
          Skill(name: "Google App Scripts", category: "LCNC", level: 4),
          Skill(name: "Sisense", category: "LCNC", level: 4),
        ],
      ),
      SkillCategory(
        name: "Development & Architecture",
        skills: [
          Skill(name: "Flutter", category: "Mobile", level: 5),
          Skill(name: "REST APIs", category: "Backend", level: 5),
          Skill(name: "SOAP", category: "Backend", level: 4),
          Skill(name: "Python", category: "Backend", level: 4),
          Skill(name: "JavaScript", category: "Frontend", level: 4),
          Skill(name: "SQL", category: "Database", level: 5),
          Skill(name: "MySQL", category: "Database", level: 5),
          Skill(name: "MS-SQL", category: "Database", level: 4),
        ],
      ),
      SkillCategory(
        name: "Cloud & DevOps",
        skills: [
          Skill(name: "AWS EC2", category: "Cloud", level: 4),
          Skill(name: "AWS S3", category: "Cloud", level: 4),
          Skill(name: "GIT", category: "DevOps", level: 5),
          Skill(name: "JIRA", category: "DevOps", level: 4),
          Skill(name: "Tomcat", category: "DevOps", level: 4),
        ],
      ),
      SkillCategory(
        name: "AI & Automation",
        skills: [
          Skill(name: "OpenAI", category: "AI", level: 4),
          Skill(name: "Claude.ai", category: "AI", level: 4),
          Skill(name: "ChatGPT", category: "AI", level: 4),
          Skill(name: "Cursor.ai", category: "AI", level: 4),
          Skill(name: "n8n", category: "Automation", level: 4),
        ],
      ),
    ];
  }

  static List<Experience> getExperience() {
    return [
      Experience(
        company: "eThink Solutions Australia",
        role: "Senior Software Engineer / Consultant",
        duration: "June 2018 – Present",
        location: "Remote",
        responsibilities: [
          "Lead requirement gathering and translate business needs into technical specifications",
          "Architect and build LCNC + Flutter solutions (AwareIM backend + Flutter frontends)",
          "Integrate systems using REST/SOAP APIs and design multi-tier architectures",
          "Implement workflow automation using LCNC platforms",
          "Mentor junior developers, conduct code reviews and ensure delivery standards",
          "Provide technical support, bug tracking, and maintenance",
        ],
        keyProjects: ["GoCargoFr8", "GoFumig8", "GoIOT", "MyCare"],
      ),
      Experience(
        company: "Softserv Solutions Pvt Ltd",
        role: "Software Engineer",
        duration: "June 2016 – June 2018",
        location: "Jaipur, India",
        responsibilities: [
          "Designed and developed enterprise web apps across mining, healthcare, logistics domains",
          "Conducted requirements gathering, system analysis, and technical documentation",
          "Developed and managed backend systems using AwareIM, Tomcat, MySQL/MS-SQL, and AWS",
          "Managed offshore teams to deliver client-facing applications",
          "Conducted testing, debugging, and ensured performance optimization",
        ],
        keyProjects: ["Cook Colliery", "HFDC", "LYFT", "Humm Kombucha"],
      ),
    ];
  }

  static List<Project> getProjects() {
    return [
      Project(
        title: "GoFumig8",
        description: "Comprehensive mobile and desktop application for fumigators to collect fumigation data from the field in an easy and compliant manner.",
        tags: ["Mobile", "LCNC", "Flutter", "Compliance", "IoT"],
        category: "Enterprise",
        features: [
          "Australian Government compliance",
          "Industry-leading data collection",
          "Real-time transparency",
          "Complete fumigation management solution",
          "Mobile & desktop app for fumigators",
          "DAFF Gateway integration",
          "Real-time tracking with Fumigation Pulse",
        ],
      ),
      Project(
        title: "GoBioSecure",
        description: "Comprehensive solution for managing all biosecurity data with centralised management of Biosecurity Directions.",
        tags: ["Mobile", "LCNC", "Compliance", "Cloud"],
        category: "Enterprise",
        features: [
          "Automatic document classification",
          "Real-time broker integration",
          "Complete audit trail",
          "Biosecurity management for cargo operations",
          "Container & cargo biosecurity",
          "Real-time tracking with Biosecure Pulse",
          "Mobile app for field operations",
          "DAFF Biosecurity Portal integration",
        ],
      ),
      Project(
        title: "GoTMS",
        description: "Comprehensive transport management system designed specifically for container logistics operations with complete management from order entry to delivery completion.",
        tags: ["Mobile", "LCNC", "Flutter", "Logistics", "AI"],
        category: "Enterprise",
        features: [
          "OCR-powered automation",
          "Real-time fleet monitoring",
          "Integrated mobile applications",
          "Transport management system",
          "Fleet control & driver management",
          "Warehouse inventory control",
          "Mobile apps: GoDrive, GoWarehouse, GoYard",
          "Real-time tracking & monitoring",
        ],
      ),
      Project(
        title: "GoDrive",
        description: "Driver Mobile App for transport management with comprehensive features for drivers.",
        tags: ["Mobile", "Flutter", "Logistics"],
        category: "Mobile App",
        features: [
          "Messaging and alerts",
          "Run automation",
          "Fatigue management",
          "GPS tracking",
          "Digital signatures",
        ],
      ),
      Project(
        title: "GoWarehouse",
        description: "Warehouse Operations management application for efficient inventory control.",
        tags: ["Mobile", "Flutter", "Logistics"],
        category: "Mobile App",
        features: [
          "Container unpacking",
          "Order picking",
          "Inventory management",
          "Goods tracking",
          "Forklift pre-start",
        ],
      ),
      Project(
        title: "GoYard",
        description: "Yard Management application for comprehensive yard operations and fleet management.",
        tags: ["Mobile", "Flutter", "Logistics"],
        category: "Mobile App",
        features: [
          "Yard view operations",
          "Fleet management",
          "Tug operations",
          "Forecast planning",
          "Container tracking",
        ],
      ),
      Project(
        title: "GoIOT",
        description: "Core platform for universal IoT device integration with event-based monitoring and interactive geo-mapping.",
        tags: ["IoT", "LCNC", "Cloud", "Mobile"],
        category: "IoT Platform",
        features: [
          "Universal Device Integration - Connect any IoT brand using API credentials",
          "Brand-agnostic connectivity",
          "API-based integration",
          "Automatic device discovery",
          "Event-Based Monitoring",
          "Real-time event processing",
          "Custom alert thresholds",
          "Automated notifications",
          "Interactive Geo-Mapping",
          "Color-coded status indicators",
          "Device Health Dashboard",
          "Battery level monitoring",
          "Connectivity status",
        ],
      ),
      Project(
        title: "MyCare",
        description: "Service application for disabled individuals built with Flutter and AWS integration.",
        tags: ["Mobile", "Flutter", "Cloud", "Healthcare"],
        category: "Healthcare",
        features: [
          "Service management for disabled individuals",
          "AWS cloud integration",
          "Real-time updates",
          "User-friendly interface",
        ],
      ),
      Project(
        title: "NetSprit",
        description: "Fitness tutorial application with comprehensive analytics powered by Sisense.",
        tags: ["Mobile", "Flutter", "Analytics", "Fitness"],
        category: "Fitness",
        features: [
          "Fitness tutorials",
          "Analytics dashboard with Sisense",
          "Progress tracking",
          "User engagement metrics",
        ],
      ),
      Project(
        title: "AI Agent (n8n + Google Sheets)",
        description: "AI-powered automation system for grocery stock management using n8n and Google Sheets integration.",
        tags: ["AI", "Automation", "Cloud"],
        category: "Automation",
        features: [
          "AI-powered stock management",
          "Google Sheets integration",
          "Automated inventory tracking",
          "Smart alerts and notifications",
          "n8n workflow automation",
        ],
      ),
      Project(
        title: "Cook Colliery",
        description: "Enterprise web application for coal mining operations management.",
        tags: ["LCNC", "Enterprise", "Mining"],
        category: "Enterprise",
        features: [
          "Mining operations management",
          "Safety compliance tracking",
          "Resource allocation",
          "Reporting and analytics",
        ],
      ),
      Project(
        title: "HFDC (Hawaii Family Dental Centre)",
        description: "Healthcare management system for dental clinic operations.",
        tags: ["LCNC", "Healthcare", "Enterprise"],
        category: "Healthcare",
        features: [
          "Patient management",
          "Appointment scheduling",
          "Treatment tracking",
          "Billing and invoicing",
        ],
      ),
    ];
  }

  static List<String> getAllTags() {
    final projects = getProjects();
    final Set<String> tags = {};
    for (var project in projects) {
      tags.addAll(project.tags);
    }
    return tags.toList()..sort();
  }
}
