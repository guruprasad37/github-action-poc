from flask import Flask, render_template

#Test Comment added

app = Flask(__name__)

PROFILE = {
    "name": "Guruprasad Bhat",
    "role": "Cloud Engineer",
    "summary": "4+ years in AWS, automation, CI/CD, security, resilience.",
    "email": "guruprasad9450@gmail.com",
    "phone": "8884960337",
    "location": "Bengaluru",
    "linkedin": "https://www.linkedin.com/in/guruprasad98",
    "github": "https://github.com/guruprasad37",
    "company": "EY",
    "title": "Senior Security Consultant",
}

EXPERIENCE = [
    {
        "company": "EY",
        "title": "Senior Security Consultant",
        "period": "Jan 2026 - Present",
        "details": [
            "Design and implement secure AWS cloud architectures.",
            "IAM, VPC, NACL, security groups, CSPM/SSPM operations.",
            "WAF rules, compliance scanning, CloudWatch alerting.",
            "Terraform and Python (Boto3) automation for security controls.",
            "DevSecOps pipeline integration using Jenkins and GitHub Actions.",
        ],
    },
    {
        "company": "L&T Technology Services",
        "title": "Cloud Engineer",
        "period": "March 2022 - Jan 2026",
        "details": [
            "EC2 performance, S3 policy, IAM/SCP debugging in production.",
            "Jenkins pipeline automation and Terraform modular code.",
            "CloudWatch and real-time alerting, cost optimization scripts.",
            "Automated security checks and reusable Terraform modules.",
        ],
    },
]

PROJECTS = [
    {
        "name": "AWS Infrastructure Automation with Terraform and Python",
        "description": "Modular VPC/EC2/S3/IAM with remote state, security enforcement, and audit reports.",
        "link": "#",
    },
    {
        "name": "Automated EC2 Scheduler (Lambda/EventBridge)",
        "description": "Schedule start/stop of EC2 with CloudWatch logs and Terraform provisioning.",
        "link": "#",
    },
]

SKILLS = [
    "AWS EC2/S3/IAM/VPC/CloudWatch/Lambda",
    "Terraform/CloudFormation",
    "CI/CD (Jenkins/GitHub Actions)",
    "Python/Boto3/Shell",
    "DevSecOps & Security Automation",
]

METRICS = {
    "deployments": [12, 18, 15, 20, 22, 25, 28, 30],
    "dates": ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug"],
    "security_findings": [6, 5, 4, 3, 2, 2, 1, 1],
}

@app.route("/")
def home():
    return render_template("index.html", profile=PROFILE, experience=EXPERIENCE, projects=PROJECTS, skills=SKILLS, metrics=METRICS)

@app.route("/api/skills")
def api_skills():
    return {"skills": SKILLS, "profile": PROFILE}

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
