<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle} | MediLab</title>
    
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Roboto', sans-serif; background-color: #f8f9fa; }
        .header { background: white; box-shadow: 0 2px 15px rgba(0,0,0,0.1); position: sticky; top: 0; z-index: 1000; }
        .topbar { background: #1a1a2e; color: white; padding: 8px 0; font-size: 14px; }
        .topbar a { color: white; text-decoration: none; }
        .topbar a:hover { color: #667eea; }
        .social-links a { margin-left: 15px; color: white; }
        .branding { padding: 15px 0; background: white; }
        .sitename { font-size: 28px; font-weight: 700; color: #667eea; margin: 0; }
        .navmenu ul { list-style: none; margin: 0; padding: 0; display: flex; gap: 25px; }
        .navmenu ul li a { text-decoration: none; color: #333; font-weight: 500; transition: color 0.3s; }
        .navmenu ul li a:hover, .navmenu ul li a.active { color: #667eea; }
        .cta-btn { background: #667eea; color: white; padding: 10px 25px; border-radius: 30px; text-decoration: none; font-weight: 500; }
        .cta-btn:hover { background: #5a67d8; color: white; }
        .hero-section { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 80px 0; }
        .why-box { background: white; padding: 40px; border-radius: 15px; color: #333; height: 100%; }
        .icon-box { background: white; padding: 30px; border-radius: 10px; text-align: center; transition: transform 0.3s; height: 100%; }
        .icon-box:hover { transform: translateY(-5px); box-shadow: 0 10px 30px rgba(0,0,0,0.1); }
        .icon-box i { font-size: 40px; color: #667eea; margin-bottom: 15px; }
        .stats-section { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 60px 0; }
        .service-card { background: white; padding: 30px; border-radius: 10px; text-align: center; transition: all 0.3s; height: 100%; box-shadow: 0 5px 20px rgba(0,0,0,0.05); }
        .service-card:hover { transform: translateY(-5px); box-shadow: 0 10px 30px rgba(0,0,0,0.15); }
        .service-card i { font-size: 45px; color: #667eea; margin-bottom: 20px; }
        .dept-card { background: white; border-radius: 15px; overflow: hidden; box-shadow: 0 5px 20px rgba(0,0,0,0.05); height: 100%; }
        .dept-card img { width: 100%; height: 200px; object-fit: cover; }
        .doctor-card { background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 5px 20px rgba(0,0,0,0.05); text-align: center; height: 100%; }
        .doctor-card img { width: 100%; height: 250px; object-fit: cover; }
        .footer { background: #1a1a2e; color: #aaa; padding: 50px 0 20px; margin-top: 50px; }
        .footer h4, .footer h5 { color: white; margin-bottom: 20px; }
        .footer a { color: #aaa; text-decoration: none; }
        .footer a:hover { color: #667eea; }
        .footer ul { list-style: none; padding: 0; }
        .footer ul li { margin-bottom: 10px; }
        .copyright { border-top: 1px solid #2a2a3e; padding-top: 20px; margin-top: 30px; text-align: center; }
        @media (max-width: 768px) { .navmenu ul { display: none; } }
    </style>
</head>