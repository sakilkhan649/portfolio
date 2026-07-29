import lib.session
import os
from reportlab.lib.pagesizes import letter
from reportlab.lib import colors
from reportlab.platypus import (
    SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle, HRFlowable, KeepTogether
)
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.enums import TA_CENTER, TA_LEFT, TA_RIGHT, TA_JUSTIFY

def build_pdf():
    pdf_paths = [
        "assets/cv/Sakil_Hossen_Flutter_Developer_CV.pdf",
        "assets/Sakil_Hossen_Flutter_Developer_CV.pdf",
        "web/Sakil_Hossen_Flutter_Developer_CV.pdf"
    ]
    for p in pdf_paths:
        os.makedirs(os.path.dirname(p), exist_ok=True)
    
    # We generate to the first path, then copy to the others
    target_path = pdf_paths[0]
    
    doc = SimpleDocTemplate(
        target_path,
        pagesize=letter,
        rightMargin=40,
        leftMargin=40,
        topMargin=36,
        bottomMargin=36
    )
    
    styles = getSampleStyleSheet()
    
    # Custom colors
    primary_color = colors.HexColor("#0D1B2A")    # Deep navy
    accent_color = colors.HexColor("#F4A261")     # Warm golden accent
    text_dark = colors.HexColor("#1D2D44")        # Charcoal text
    text_muted = colors.HexColor("#4B5563")       # Muted gray text
    line_color = colors.HexColor("#E5E7EB")       # Light divider line
    
    # Custom styles
    title_style = ParagraphStyle(
        'HeaderTitle',
        parent=styles['Normal'],
        fontName='Helvetica-Bold',
        fontSize=24,
        leading=28,
        textColor=primary_color,
        alignment=TA_CENTER
    )
    
    subtitle_style = ParagraphStyle(
        'HeaderSubtitle',
        parent=styles['Normal'],
        fontName='Helvetica-Bold',
        fontSize=12,
        leading=16,
        textColor=accent_color,
        alignment=TA_CENTER
    )
    
    contact_style = ParagraphStyle(
        'HeaderContact',
        parent=styles['Normal'],
        fontName='Helvetica',
        fontSize=9.5,
        leading=14,
        textColor=text_muted,
        alignment=TA_CENTER
    )
    
    section_title_style = ParagraphStyle(
        'SectionTitle',
        parent=styles['Normal'],
        fontName='Helvetica-Bold',
        fontSize=13,
        leading=16,
        textColor=primary_color,
        spaceBefore=10,
        spaceAfter=4
    )
    
    body_style = ParagraphStyle(
        'BodyTextCustom',
        parent=styles['Normal'],
        fontName='Helvetica',
        fontSize=10,
        leading=14,
        textColor=text_dark,
        alignment=TA_JUSTIFY
    )
    
    bullet_style = ParagraphStyle(
        'BulletCustom',
        parent=styles['Normal'],
        fontName='Helvetica',
        fontSize=9.5,
        leading=13.5,
        textColor=text_dark,
        leftIndent=14,
        firstLineIndent=-10
    )
    
    job_title_style = ParagraphStyle(
        'JobTitle',
        parent=styles['Normal'],
        fontName='Helvetica-Bold',
        fontSize=11,
        leading=14,
        textColor=primary_color
    )
    
    job_date_style = ParagraphStyle(
        'JobDate',
        parent=styles['Normal'],
        fontName='Helvetica-Oblique',
        fontSize=9.5,
        leading=14,
        textColor=text_muted,
        alignment=TA_RIGHT
    )
    
    story = []
    
    # -------------------------------------------------------------------------
    # HEADER SECTION
    # -------------------------------------------------------------------------
    story.append(Paragraph("SAKIL HOSSEN", title_style))
    story.append(Spacer(1, 4))
    story.append(Paragraph("FLUTTER & DART DEVELOPER | CROSS-PLATFORM SPECIALIST", subtitle_style))
    story.append(Spacer(1, 6))
    
    contact_text = (
        "Email: <b>mdsakilkhan649@gmail.com</b>   |   Phone: <b>+880 1521 713748</b>   |   Location: <b>Dhaka, Bangladesh</b><br/>"
        "LinkedIn: linkedin.com/in/sakil-khan-b05475338   |   GitHub: github.com/sakilkhan649"
    )
    story.append(Paragraph(contact_text, contact_style))
    story.append(Spacer(1, 10))
    story.append(HRFlowable(width="100%", thickness=1.5, color=primary_color, spaceAfter=10))
    
    # -------------------------------------------------------------------------
    # PROFESSIONAL SUMMARY
    # -------------------------------------------------------------------------
    story.append(Paragraph("PROFESSIONAL SUMMARY", section_title_style))
    story.append(HRFlowable(width="100%", thickness=0.8, color=line_color, spaceAfter=6))
    summary_text = (
        "Dedicated and innovative <b>Flutter & Dart Developer</b> with a strong track record of engineering "
        "high-performance, proportional cross-platform mobile (iOS & Android) and web applications. Proven "
        "expertise in state management architectures (<b>GetX, Provider, BLoC</b>), real-time Socket.io communication, "
        "and seamless Firebase Cloud integrations. Experienced in full lifecycle development, App Store and Play Store "
        "publishing, and crafting visually striking, pixel-perfect user interfaces."
    )
    story.append(Paragraph(summary_text, body_style))
    story.append(Spacer(1, 10))
    
    # -------------------------------------------------------------------------
    # TECHNICAL SKILLS
    # -------------------------------------------------------------------------
    story.append(Paragraph("TECHNICAL SKILLS", section_title_style))
    story.append(HRFlowable(width="100%", thickness=0.8, color=line_color, spaceAfter=6))
    
    skills_data = [
        [Paragraph("<b>Mobile & Web Core:</b>", body_style), Paragraph("Flutter, Dart, iOS & Android Deployment, Responsive Web UI, Custom Animations", body_style)],
        [Paragraph("<b>State Management:</b>", body_style), Paragraph("GetX (Reactive & Routing), Provider, BLoC Pattern, Clean Architecture", body_style)],
        [Paragraph("<b>Backend & BaaS:</b>", body_style), Paragraph("Firebase (Authentication, Cloud Firestore, Cloud Functions, FCM), REST APIs, Socket.io", body_style)],
        [Paragraph("<b>Tools & Workflow:</b>", body_style), Paragraph("Git, GitHub, Android Studio, VS Code, Postman, App Store Connect, Google Play Console", body_style)],
    ]
    t_skills = Table(skills_data, colWidths=[120, 410])
    t_skills.setStyle(TableStyle([
        ('VALIGN', (0,0), (-1,-1), 'TOP'),
        ('BOTTOMPADDING', (0,0), (-1,-1), 4),
        ('TOPPADDING', (0,0), (-1,-1), 2),
        ('LEFTPADDING', (0,0), (-1,-1), 0),
    ]))
    story.append(t_skills)
    story.append(Spacer(1, 10))
    
    # -------------------------------------------------------------------------
    # WORK EXPERIENCE
    # -------------------------------------------------------------------------
    story.append(Paragraph("PROFESSIONAL EXPERIENCE", section_title_style))
    story.append(HRFlowable(width="100%", thickness=0.8, color=line_color, spaceAfter=6))
    
    # Job 1
    job1_header = [
        [Paragraph("<b>Flutter Developer</b> | SparkTech Agency (Betopia Group)", job_title_style),
         Paragraph("Present", job_date_style)]
    ]
    t_job1 = Table(job1_header, colWidths=[380, 150])
    t_job1.setStyle(TableStyle([
        ('VALIGN', (0,0), (-1,-1), 'MIDDLE'),
        ('BOTTOMPADDING', (0,0), (-1,-1), 3),
        ('TOPPADDING', (0,0), (-1,-1), 0),
        ('LEFTPADDING', (0,0), (-1,-1), 0),
        ('RIGHTPADDING', (0,0), (-1,-1), 0),
    ]))
    story.append(t_job1)
    story.append(Paragraph("• Develop and maintain production-ready cross-platform mobile applications for iOS & Android.", bullet_style))
    story.append(Paragraph("• Architect reactive state management pipelines using GetX and integrate real-time Socket.io communication.", bullet_style))
    story.append(Paragraph("• Collaborate with UI/UX designers and backend engineers to build responsive, proportional user experiences.", bullet_style))
    story.append(Spacer(1, 8))
    
    # Job 2
    job2_header = [
        [Paragraph("<b>Flutter Industrial Attachment Trainee</b> | BDCalling Academy (Betopia Group)", job_title_style),
         Paragraph("Industrial Attachment", job_date_style)]
    ]
    t_job2 = Table(job2_header, colWidths=[380, 150])
    t_job2.setStyle(TableStyle([
        ('VALIGN', (0,0), (-1,-1), 'MIDDLE'),
        ('BOTTOMPADDING', (0,0), (-1,-1), 3),
        ('TOPPADDING', (0,0), (-1,-1), 0),
        ('LEFTPADDING', (0,0), (-1,-1), 0),
        ('RIGHTPADDING', (0,0), (-1,-1), 0),
    ]))
    story.append(t_job2)
    story.append(Paragraph("• Completed an intensive industrial attachment focusing on enterprise Flutter and Dart application architecture.", bullet_style))
    story.append(Paragraph("• Designed and built practical mobile applications utilizing Firebase Authentication, Firestore, and RESTful APIs.", bullet_style))
    story.append(Spacer(1, 10))
    
    # -------------------------------------------------------------------------
    # PUBLISHED APPS & PROJECTS
    # -------------------------------------------------------------------------
    story.append(Paragraph("PUBLISHED APPLICATIONS (APP STORE & PLAY STORE)", section_title_style))
    story.append(HRFlowable(width="100%", thickness=0.8, color=line_color, spaceAfter=6))
    
    # Project 1
    p1_header = [
        [Paragraph("<b>COP UK - PIWC Stoneyburn</b> — <i>iOS & Android App</i>", job_title_style),
         Paragraph("Published App", job_date_style)]
    ]
    t_p1 = Table(p1_header, colWidths=[400, 130])
    t_p1.setStyle(TableStyle([
        ('VALIGN', (0,0), (-1,-1), 'MIDDLE'),
        ('BOTTOMPADDING', (0,0), (-1,-1), 2),
        ('LEFTPADDING', (0,0), (-1,-1), 0),
        ('RIGHTPADDING', (0,0), (-1,-1), 0),
    ]))
    story.append(t_p1)
    story.append(Paragraph("• <b>Tech Stack:</b> Flutter, GetX, Firebase, REST API, Push Notifications, Audio/Video Playback", bullet_style))
    story.append(Paragraph("• Full-featured church community app offering live sermon streaming, event scheduling, notifications, and member portals.", bullet_style))
    story.append(Spacer(1, 6))
    
    # Project 2
    p2_header = [
        [Paragraph("<b>Ekkali</b> — <i>Real-Time Messaging Mobile App</i>", job_title_style),
         Paragraph("Published App", job_date_style)]
    ]
    t_p2 = Table(p2_header, colWidths=[400, 130])
    t_p2.setStyle(TableStyle([
        ('VALIGN', (0,0), (-1,-1), 'MIDDLE'),
        ('BOTTOMPADDING', (0,0), (-1,-1), 2),
        ('LEFTPADDING', (0,0), (-1,-1), 0),
        ('RIGHTPADDING', (0,0), (-1,-1), 0),
    ]))
    story.append(t_p2)
    story.append(Paragraph("• <b>Tech Stack:</b> Flutter, Socket.io, Firebase, Push Notifications, Real-Time Chat", bullet_style))
    story.append(Paragraph("• Instant messaging and communication platform featuring low-latency socket messaging, presence, and instant alerts.", bullet_style))
    story.append(Spacer(1, 6))
    
    # Project 3
    p3_header = [
        [Paragraph("<b>DramaBox</b> — <i>Short-Drama Video Streaming App</i>", job_title_style),
         Paragraph("Published App", job_date_style)]
    ]
    t_p3 = Table(p3_header, colWidths=[400, 130])
    t_p3.setStyle(TableStyle([
        ('VALIGN', (0,0), (-1,-1), 'MIDDLE'),
        ('BOTTOMPADDING', (0,0), (-1,-1), 2),
        ('LEFTPADDING', (0,0), (-1,-1), 0),
        ('RIGHTPADDING', (0,0), (-1,-1), 0),
    ]))
    story.append(t_p3)
    story.append(Paragraph("• <b>Tech Stack:</b> Flutter, Video Streaming, GetX, Clean Architecture, REST API", bullet_style))
    story.append(Paragraph("• High-engagement video streaming platform featuring vertical swipe playback, subscriptions, and responsive animations.", bullet_style))
    story.append(Spacer(1, 10))
    
    # -------------------------------------------------------------------------
    # EDUCATION & CERTIFICATIONS
    # -------------------------------------------------------------------------
    story.append(Paragraph("EDUCATION & ACADEMIC CREDENTIALS", section_title_style))
    story.append(HRFlowable(width="100%", thickness=0.8, color=line_color, spaceAfter=6))
    
    edu_data = [
        [Paragraph("<b>B.Sc. in Computer Science & Engineering (CSE)</b>", job_title_style), Paragraph("Ongoing", job_date_style)],
        [Paragraph("Northern University Bangladesh (NUB)", body_style), Paragraph("", job_date_style)],
        [Spacer(1, 4), Spacer(1, 4)],
        [Paragraph("<b>Diploma in Computer Science & Technology</b>", job_title_style), Paragraph("Completed", job_date_style)],
        [Paragraph("Feni Polytechnic Institute, Feni", body_style), Paragraph("", job_date_style)],
    ]
    t_edu = Table(edu_data, colWidths=[380, 150])
    t_edu.setStyle(TableStyle([
        ('VALIGN', (0,0), (-1,-1), 'MIDDLE'),
        ('BOTTOMPADDING', (0,0), (-1,-1), 1),
        ('TOPPADDING', (0,0), (-1,-1), 1),
        ('LEFTPADDING', (0,0), (-1,-1), 0),
        ('RIGHTPADDING', (0,0), (-1,-1), 0),
    ]))
    story.append(t_edu)
    
    doc.build(story)
    print("PDF generated successfully at:", target_path)
    
    # Copy to the other paths
    import shutil
    for p in pdf_paths[1:]:
        shutil.copy(target_path, p)
        print("Copied PDF to:", p)

if __name__ == "__main__":
    build_pdf()
