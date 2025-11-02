import '../models/project.dart';
import '../models/skill.dart';
import '../models/experience.dart';

class PortfolioData {
  // Personal Information
  static const String fullName = 'Suman Kumar Chandan';
  static const String title = 'Senior Consultant | Low-Code/No-Code Solutions Architect';
  static const String location = 'Ghaziabad, Uttar Pradesh, India';
  static const String phone = '+91-9636015057';
  static const String email = 'suman0717@gmail.com';
  static const String linkedin = 'linkedin.com/in/suman-chandan-676b00b4/';
  
  static const String summary = 
      'Highly accomplished and results-driven Senior Software Engineer with 9+ years of experience in full-stack development, specializing in Low-Code/No-Code (LCNC) platforms and enterprise solution delivery. Proven expertise in architecting, designing, and implementing complex, scalable solutions using LCNC tools (AwareIM, FlutterFlow, Bubble, SISENSE) integrated with modern technologies (Flutter, AWS).';

  // Stats
  static const int yearsExperience = 9;
  static const int projectsCompleted = 25;
  static const int appsPublished = 15;
  static const int countriesServed = 5;

  // All available tags for filtering
  static const List<String> allTags = [
    'LCNC',
    'Mobile',
    'IoT',
    'Cloud',
    'AI',
    'Flutter',
    'AwareIM',
    'Transport',
    'Healthcare',
    'Logistics',
    'Biosecurity',
    'Automation',
    'Integration',
  ];

  // Projects
  static final List<Project> projects = [
    Project(
      title: 'GoFumig8',
      description: 'Comprehensive mobile and desktop application for fumigators to collect fumigation data in an easy and compliant manner.',
      tags: ['LCNC', 'Mobile', 'Biosecurity', 'AwareIM', 'Flutter'],
      features: [
        'Australian Government compliance',
        'Industry-leading data collection',
        'Real-time transparency',
        'Complete fumigation management solution',
        'Mobile & desktop app for fumigators',
        'DAFF Gateway integration',
        'Compliance & documentation',
        'Real-time tracking with Fumigation Pulse',
      ],
      category: 'Enterprise',
    ),
    Project(
      title: 'GoBioSecure',
      description: 'Comprehensive solution for managing all biosecurity data with centralised management of Biosecurity Directions.',
      tags: ['LCNC', 'Mobile', 'Biosecurity', 'Integration'],
      features: [
        'Automatic document classification',
        'Real-time broker integration',
        'Complete audit trail',
        'Biosecurity management for cargo operations',
        'Container & cargo biosecurity',
        'Real-time tracking with Biosecure Pulse',
        'Mobile app for field operations',
        'DAFF Biosecurity Portal integration',
      ],
      category: 'Enterprise',
    ),
    Project(
      title: 'GoTMS - Transport Management System',
      description: 'Comprehensive transport management system designed specifically for container logistics operations with specialized modules.',
      tags: ['LCNC', 'Mobile', 'Transport', 'Logistics', 'Integration'],
      features: [
        'OCR-powered automation',
        'Real-time fleet monitoring',
        'Integrated mobile applications',
        'Fleet control & driver management',
        'Warehouse inventory control',
        'Real-time tracking & monitoring',
      ],
      category: 'Enterprise',
    ),
    Project(
      title: 'GoDrive',
      description: 'Driver Mobile App for transport management with messaging, run automation, and fatigue management.',
      tags: ['Mobile', 'Flutter', 'Transport', 'Logistics'],
      features: [
        'Messaging and alerts',
        'Run automation',
        'Fatigue management',
        'GPS tracking',
        'Digital signatures',
      ],
      category: 'Mobile App',
    ),
    Project(
      title: 'GoWarehouse',
      description: 'Warehouse Operations mobile app for container unpacking, order picking, and inventory management.',
      tags: ['Mobile', 'Flutter', 'Logistics'],
      features: [
        'Container unpacking',
        'Order picking',
        'Inventory management',
        'Goods tracking',
        'Forklift pre-start',
      ],
      category: 'Mobile App',
    ),
    Project(
      title: 'GoYard',
      description: 'Yard Management mobile app for yard operations, fleet management, and container tracking.',
      tags: ['Mobile', 'Flutter', 'Logistics'],
      features: [
        'Yard view operations',
        'Fleet management',
        'Tug operations',
        'Forecast planning',
        'Container tracking',
      ],
      category: 'Mobile App',
    ),
    Project(
      title: 'GoIOT',
      description: 'Central platform managing all IoT devices, events, and alerts with universal device integration.',
      tags: ['IoT', 'LCNC', 'Integration', 'Cloud'],
      features: [
        'Universal Device Integration',
        'Brand-agnostic connectivity',
        'API-based integration',
        'Automatic device discovery',
        'Event-Based Monitoring',
        'Real-time event processing',
        'Custom alert thresholds',
        'Automated notifications',
        'Interactive Geo-Mapping',
        'Device Health Dashboard',
        'Battery level monitoring',
        'Connectivity status',
      ],
      category: 'IoT Platform',
    ),
    Project(
      title: 'MyCare',
      description: 'Service application for disabled individuals built with Flutter and AWS integration.',
      tags: ['Mobile', 'Flutter', 'Healthcare', 'Cloud'],
      features: [
        'Service management for disabled individuals',
        'AWS backend integration',
        'Real-time updates',
        'User-friendly interface',
      ],
      category: 'Mobile App',
    ),
    Project(
      title: 'NetSprit',
      description: 'Fitness tutorial application with analytics powered by Sisense.',
      tags: ['Mobile', 'Flutter', 'Healthcare', 'Analytics'],
      features: [
        'Fitness tutorials',
        'Analytics dashboard',
        'Sisense integration',
        'Progress tracking',
      ],
      category: 'Mobile App',
    ),
    Project(
      title: 'AI Agent - Grocery Stock Management',
      description: 'AI-powered automation for grocery stock management using n8n and Google Sheets.',
      tags: ['AI', 'Automation', 'Integration'],
      features: [
        'n8n workflow automation',
        'Google Sheets integration',
        'AI-powered stock predictions',
        'Automated inventory alerts',
      ],
      category: 'Automation',
    ),
    Project(
      title: 'Cook Colliery',
      description: 'Coal mining management system for operations and compliance.',
      tags: ['LCNC', 'AwareIM', 'Enterprise'],
      features: [
        'Mining operations management',
        'Compliance tracking',
        'Safety management',
        'Reporting and analytics',
      ],
      category: 'Enterprise',
    ),
    Project(
      title: 'HFDC - Hawaii Family Dental Centre',
      description: 'Healthcare management system for dental practice operations.',
      tags: ['LCNC', 'Healthcare', 'AwareIM'],
      features: [
        'Patient management',
        'Appointment scheduling',
        'Treatment tracking',
        'Billing integration',
      ],
      category: 'Healthcare',
    ),
  ];

  // Skills organized by category
  static final List<SkillCategory> skillCategories = [
    SkillCategory(
      name: 'Low-Code/No-Code Platforms',
      skills: [
        Skill(name: 'AwareIM', category: 'LCNC', proficiency: 5),
        Skill(name: 'FlutterFlow', category: 'LCNC', proficiency: 5),
        Skill(name: 'Bubble', category: 'LCNC', proficiency: 4),
        Skill(name: 'Mendix', category: 'LCNC', proficiency: 4),
        Skill(name: 'Power Automate', category: 'LCNC', proficiency: 4),
        Skill(name: 'Google App Scripts', category: 'LCNC', proficiency: 5),
        Skill(name: 'Sisense', category: 'LCNC', proficiency: 4),
      ],
    ),
    SkillCategory(
      name: 'Development & Programming',
      skills: [
        Skill(name: 'Flutter', category: 'Development', proficiency: 5),
        Skill(name: 'Python', category: 'Development', proficiency: 4),
        Skill(name: 'JavaScript', category: 'Development', proficiency: 4),
        Skill(name: 'SQL', category: 'Development', proficiency: 5),
        Skill(name: 'REST APIs', category: 'Development', proficiency: 5),
        Skill(name: 'SOAP', category: 'Development', proficiency: 4),
        Skill(name: 'JSON', category: 'Development', proficiency: 5),
      ],
    ),
    SkillCategory(
      name: 'Cloud & Infrastructure',
      skills: [
        Skill(name: 'AWS EC2', category: 'Cloud', proficiency: 4),
        Skill(name: 'AWS S3', category: 'Cloud', proficiency: 4),
        Skill(name: 'MySQL', category: 'Database', proficiency: 5),
        Skill(name: 'MS-SQL', category: 'Database', proficiency: 4),
        Skill(name: 'Tomcat', category: 'Infrastructure', proficiency: 4),
      ],
    ),
    SkillCategory(
      name: 'AI & Automation',
      skills: [
        Skill(name: 'OpenAI', category: 'AI', proficiency: 4),
        Skill(name: 'Claude.ai', category: 'AI', proficiency: 4),
        Skill(name: 'ChatGPT', category: 'AI', proficiency: 5),
        Skill(name: 'Cursor.ai', category: 'AI', proficiency: 4),
        Skill(name: 'n8n', category: 'Automation', proficiency: 4),
      ],
    ),
    SkillCategory(
      name: 'Tools & Methodologies',
      skills: [
        Skill(name: 'GIT', category: 'Tools', proficiency: 5),
        Skill(name: 'JIRA', category: 'Tools', proficiency: 5),
        Skill(name: 'VS Code', category: 'Tools', proficiency: 5),
        Skill(name: 'Android Studio', category: 'Tools', proficiency: 5),
        Skill(name: 'Agile/Scrum', category: 'Methodology', proficiency: 5),
      ],
    ),
  ];

  // Experience
  static final List<Experience> experiences = [
    Experience(
      company: 'eThink Solutions Australia',
      role: 'Senior Software Engineer / Consultant',
      duration: 'June 2018 – Present',
      location: 'Remote',
      responsibilities: [
        'Lead requirement gathering and translate business needs into technical specifications',
        'Architect and build LCNC + Flutter solutions (AwareIM backend + Flutter frontends)',
        'Integrate systems using REST/SOAP APIs and design multi-tier architectures',
        'Implement workflow automation using LCNC platforms',
        'Mentor junior developers, conduct code reviews and ensure delivery standards',
        'Provide technical support, bug tracking, and maintenance',
        'Keep up to date with emerging technologies and trends in LCNC and AI integration',
      ],
      keyProjects: [
        'GoCargoFr8',
        'GoFumig8',
        'GoIOT',
        'MyCare',
        'GoBioSecure',
        'GoTMS',
      ],
    ),
    Experience(
      company: 'Softserv Solutions Pvt Ltd',
      role: 'Software Engineer',
      duration: 'June 2016 – June 2018',
      location: 'Jaipur, India',
      responsibilities: [
        'Designed and developed enterprise web apps across mining, healthcare, logistics domains',
        'Conducted requirements gathering, system analysis, and technical documentation',
        'Developed and managed backend systems using AwareIM, Tomcat, MySQL/MS-SQL, and AWS',
        'Managed offshore teams to deliver client-facing applications',
        'Conducted testing, debugging, and ensured performance optimization',
      ],
      keyProjects: [
        'Cook Colliery (Coal Mining)',
        'HFDC (Hawaii Family Dental Centre)',
        'LYFT (USA)',
        'Humm Kombucha',
      ],
    ),
  ];

  // Education
  static const String education = 'Bachelor of Technology in Computer Science';
  static const String university = 'Pratap University, Jaipur, India';
  static const String graduationYear = 'May 2016';
}
