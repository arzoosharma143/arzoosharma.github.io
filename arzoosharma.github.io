<!DOCTYPE html>
<html lang="en" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Arzoo — Portfolio</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Playfair+Display:ital,wght@0,400;0,600;1,400&display=swap" rel="stylesheet">
    <script src="https://code.iconify.design/3/3.1.0/iconify.min.js"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        lux: {
                            black: '#050505',
                            charcoal: '#121212',
                            panel: '#1A1A1A',
                            gold: '#D4AF37',
                            golddim: '#8a7122',
                            border: '#2A2A2A'
                        }
                    },
                    fontFamily: {
                        sans: ['Inter', 'sans-serif'],
                        serif: ['Playfair Display', 'serif'],
                    },
                }
            }
        }
    </script>
    <style>
        ::-webkit-scrollbar { width: 6px; }
        ::-webkit-scrollbar-track { background: #050505; }
        ::-webkit-scrollbar-thumb { background: #2A2A2A; border-radius: 3px; }
        ::-webkit-scrollbar-thumb:hover { background: #D4AF37; }

        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(40px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes fadeInLeft {
            from { opacity: 0; transform: translateX(-40px); }
            to { opacity: 1; transform: translateX(0); }
        }
        @keyframes fadeInRight {
            from { opacity: 0; transform: translateX(40px); }
            to { opacity: 1; transform: translateX(0); }
        }
        @keyframes scaleIn {
            from { opacity: 0; transform: scale(0.9); }
            to { opacity: 1; transform: scale(1); }
        }
        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-12px); }
        }
        @keyframes pulse-gold {
            0%, 100% { box-shadow: 0 0 0 0 rgba(212, 175, 55, 0.4); }
            50% { box-shadow: 0 0 20px 6px rgba(212, 175, 55, 0.15); }
        }
        @keyframes typewriter {
            from { width: 0; }
            to { width: 100%; }
        }
        @keyframes blink {
            0%, 100% { border-color: #D4AF37; }
            50% { border-color: transparent; }
        }
        @keyframes gradientShift {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }
        @keyframes drawLine {
            from { width: 0; }
            to { width: 100%; }
        }

        .animate-on-scroll {
            opacity: 0;
            transform: translateY(40px);
            transition: all 0.8s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .animate-on-scroll.visible {
            opacity: 1;
            transform: translateY(0);
        }
        .animate-on-scroll.from-left {
            transform: translateX(-40px);
        }
        .animate-on-scroll.from-left.visible {
            transform: translateX(0);
        }
        .animate-on-scroll.from-right {
            transform: translateX(40px);
        }
        .animate-on-scroll.from-right.visible {
            transform: translateX(0);
        }
        .animate-on-scroll.scale-up {
            transform: scale(0.9);
        }
        .animate-on-scroll.scale-up.visible {
            transform: scale(1);
        }

        .hero-title { animation: fadeInUp 1s cubic-bezier(0.16, 1, 0.3, 1) 0.2s forwards; opacity: 0; }
        .hero-subtitle { animation: fadeInUp 1s cubic-bezier(0.16, 1, 0.3, 1) 0.5s forwards; opacity: 0; }
        .hero-desc { animation: fadeInUp 1s cubic-bezier(0.16, 1, 0.3, 1) 0.7s forwards; opacity: 0; }
        .hero-cta { animation: fadeInUp 1s cubic-bezier(0.16, 1, 0.3, 1) 0.9s forwards; opacity: 0; }
        .hero-image { animation: scaleIn 1.2s cubic-bezier(0.16, 1, 0.3, 1) 0.4s forwards; opacity: 0; }

        .float-animation { animation: float 4s ease-in-out infinite; }
        .pulse-gold { animation: pulse-gold 3s ease-in-out infinite; }

        .typewriter-text {
            display: inline-block;
            overflow: hidden;
            white-space: nowrap;
            border-right: 2px solid #D4AF37;
            animation: typewriter 2.5s steps(30) 1s forwards, blink 0.8s step-end infinite;
            width: 0;
        }

        .gold-gradient-text {
            background: linear-gradient(135deg, #D4AF37, #F5E6A3, #D4AF37);
            background-size: 200% auto;
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            animation: gradientShift 4s ease-in-out infinite;
        }

        .skill-bar-fill {
            transition: width 1.5s cubic-bezier(0.16, 1, 0.3, 1);
            width: 0;
        }
        .skill-bar-fill.filled {
            width: var(--skill-width);
        }

        .nav-blur {
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
        }

        .card-hover {
            transition: all 0.5s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .card-hover:hover {
            transform: translateY(-8px);
            border-color: rgba(212, 175, 55, 0.3);
            box-shadow: 0 25px 50px -12px rgba(0,0,0,0.5), 0 0 30px -5px rgba(212,175,55,0.1);
        }

        .line-draw::after {
            content: '';
            display: block;
            height: 1px;
            background: linear-gradient(to right, #D4AF37, transparent);
            animation: drawLine 1.5s cubic-bezier(0.16, 1, 0.3, 1) 0.5s forwards;
            width: 0;
        }

        .mobile-menu {
            transform: translateX(100%);
            transition: transform 0.4s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .mobile-menu.open {
            transform: translateX(0);
        }

        .toast {
            transform: translateY(100px);
            opacity: 0;
            transition: all 0.5s cubic-bezier(0.16, 1, 0.3, 1);
        }
        .toast.show {
            transform: translateY(0);
            opacity: 1;
        }
    </style>
</head>
<body class="bg-lux-black text-white font-sans antialiased overflow-x-hidden">

    <!-- Navigation -->
    <nav id="navbar" class="fixed top-0 left-0 right-0 z-50 nav-blur bg-lux-black/80 border-b border-white/5 transition-all duration-300">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 h-20 flex items-center justify-between">
            <!-- Logo -->
            <a href="#hero" class="flex items-center gap-2 group">
                <div class="w-9 h-9 rounded-sm bg-lux-gold/10 border border-lux-gold/30 flex items-center justify-center group-hover:bg-lux-gold/20 transition-colors duration-300">
                    <span class="text-lux-gold font-serif text-lg font-semibold">A</span>
                </div>
                <span class="text-white font-medium tracking-tight hidden sm:block">Arzoo</span>
            </a>

            <!-- Desktop Nav -->
            <div class="hidden md:flex items-center gap-8">
                <a href="#about" class="text-sm font-medium tracking-wide uppercase text-neutral-400 hover:text-white transition-colors duration-150">About</a>
                <a href="#education" class="text-sm font-medium tracking-wide uppercase text-neutral-400 hover:text-white transition-colors duration-150">Education</a>
                <a href="#skills" class="text-sm font-medium tracking-wide uppercase text-neutral-400 hover:text-white transition-colors duration-150">Skills</a>
                <a href="#projects" class="text-sm font-medium tracking-wide uppercase text-neutral-400 hover:text-white transition-colors duration-150">Projects</a>
                <a href="#contact" class="ml-4 px-5 py-2.5 bg-white text-lux-black text-xs font-semibold tracking-widest uppercase hover:bg-lux-gold transition-all duration-150 rounded-sm">Contact</a>
            </div>

            <!-- Mobile Menu Button -->
            <button id="menuBtn" class="md:hidden w-10 h-10 flex flex-col items-center justify-center gap-1.5 group" aria-label="Toggle Menu">
                <span class="menu-line w-6 h-px bg-white transition-all duration-300 origin-center"></span>
                <span class="menu-line w-6 h-px bg-white transition-all duration-300"></span>
                <span class="menu-line w-4 h-px bg-white transition-all duration-300 origin-center group-hover:w-6"></span>
            </button>
        </div>
    </nav>

    <!-- Mobile Menu -->
    <div id="mobileMenu" class="mobile-menu fixed inset-0 z-40 bg-lux-black/98 nav-blur flex flex-col items-center justify-center gap-8">
        <a href="#about" class="mobile-nav-link text-2xl font-serif text-neutral-400 hover:text-lux-gold transition-colors duration-300">About</a>
        <a href="#education" class="mobile-nav-link text-2xl font-serif text-neutral-400 hover:text-lux-gold transition-colors duration-300">Education</a>
        <a href="#skills" class="mobile-nav-link text-2xl font-serif text-neutral-400 hover:text-lux-gold transition-colors duration-300">Skills</a>
        <a href="#projects" class="mobile-nav-link text-2xl font-serif text-neutral-400 hover:text-lux-gold transition-colors duration-300">Projects</a>
        <a href="#contact" class="mobile-nav-link mt-4 px-8 py-3 bg-lux-gold text-lux-black text-sm font-semibold tracking-widest uppercase rounded-sm">Contact Me</a>
    </div>

    <!-- Hero Section -->
    <section id="hero" class="relative min-h-screen flex items-center justify-center pt-20 overflow-hidden">
        <!-- Background Elements -->
        <div class="absolute inset-0">
            <div class="absolute top-1/4 left-1/4 w-96 h-96 bg-lux-gold/5 rounded-full blur-[120px]"></div>
            <div class="absolute bottom-1/4 right-1/4 w-72 h-72 bg-lux-gold/3 rounded-full blur-[100px]"></div>
            <!-- Grid pattern -->
            <div class="absolute inset-0 opacity-[0.03]" style="background-image: linear-gradient(rgba(255,255,255,0.1) 1px, transparent 1px), linear-gradient(90deg, rgba(255,255,255,0.1) 1px, transparent 1px); background-size: 60px 60px;"></div>
        </div>

        <div class="relative z-10 max-w-7xl mx-auto px-4 sm:px-6 w-full">
            <div class="flex flex-col lg:flex-row items-center gap-12 lg:gap-20">
                <!-- Left Content -->
                <div class="flex-1 text-center lg:text-left">
                    <div class="hero-subtitle mb-4">
                        <span class="inline-flex items-center gap-2 px-4 py-1.5 border border-lux-gold/30 rounded-full text-xs font-semibold tracking-widest uppercase text-lux-gold">
                            <span class="w-2 h-2 bg-lux-gold rounded-full animate-pulse"></span>
                            Welcome to my world
                        </span>
                    </div>
                    <h1 class="hero-title text-4xl sm:text-5xl md:text-6xl lg:text-7xl font-serif font-normal tracking-tight leading-[1.1] mb-6">
                        Hi, I'm<br>
                        <span class="gold-gradient-text">Arzoo</span>
                    </h1>
                    <p class="hero-desc text-base sm:text-lg font-light text-neutral-400 leading-relaxed max-w-lg mx-auto lg:mx-0 mb-8">
                        A passionate <span class="text-white font-normal">COPA student</span> learning the art of computer programming, operations, and building a future in technology.
                    </p>
                    <div class="hero-cta flex flex-col sm:flex-row items-center gap-4 justify-center lg:justify-start">
                        <a href="#projects" class="group px-8 py-4 bg-white text-lux-black text-xs font-semibold tracking-widest uppercase hover:bg-lux-gold transition-all duration-150 rounded-sm flex items-center gap-3">
                            View My Work
                            <span class="iconify group-hover:translate-x-1 transition-transform duration-150" data-icon="lucide:arrow-right" data-width="14"></span>
                        </a>
                        <a href="#contact" class="group px-8 py-4 border border-white/20 text-white text-xs font-semibold tracking-widest uppercase hover:border-lux-gold hover:text-lux-gold transition-all duration-300 rounded-sm flex items-center gap-3">
                            Get in Touch
                            <span class="iconify group-hover:translate-x-1 transition-transform duration-150" data-icon="lucide:arrow-right" data-width="14"></span>
                        </a>
                    </div>

                    <!-- Quick Stats -->
                    <div class="hero-cta mt-12 flex items-center gap-8 sm:gap-12 justify-center lg:justify-start">
                        <div>
                            <div class="text-2xl sm:text-3xl font-serif text-white">COPA</div>
                            <div class="text-xs text-neutral-500 tracking-wide uppercase mt-1">Pursuing</div>
                        </div>
                        <div class="w-px h-10 bg-lux-border"></div>
                        <div>
                            <div class="text-2xl sm:text-3xl font-serif text-white">12th</div>
                            <div class="text-xs text-neutral-500 tracking-wide uppercase mt-1">Completed</div>
                        </div>
                        <div class="w-px h-10 bg-lux-border"></div>
                        <div>
                            <div class="text-2xl sm:text-3xl font-serif text-lux-gold">★</div>
                            <div class="text-xs text-neutral-500 tracking-wide uppercase mt-1">Passionate</div>
                        </div>
                    </div>
                </div>

                <!-- Right Image -->
                <div class="flex-shrink-0 hero-image">
                    <div class="relative">
                        <div class="w-64 h-64 sm:w-80 sm:h-80 lg:w-96 lg:h-96 rounded-sm overflow-hidden border-2 border-lux-border relative group">
                            <img src="https://picsum.photos/seed/arzoo-portrait/500/500.jpg" alt="Arzoo" class="w-full h-full object-cover grayscale group-hover:grayscale-0 transition-all duration-700 group-hover:scale-105">
                            <div class="absolute inset-0 bg-gradient-to-t from-lux-black/60 via-transparent to-transparent"></div>
                        </div>
                        <!-- Decorative Frame -->
                        <div class="absolute -top-4 -right-4 w-64 h-64 sm:w-80 sm:h-80 lg:w-96 lg:h-96 border border-lux-gold/20 rounded-sm -z-10"></div>
                        <div class="absolute -bottom-4 -left-4 w-64 h-64 sm:w-80 sm:h-80 lg:w-96 lg:h-96 border border-lux-gold/10 rounded-sm -z-10"></div>
                        <!-- Floating Badge -->
                        <div class="absolute -bottom-6 -right-6 sm:-right-10 bg-lux-panel border border-lux-border rounded-sm px-5 py-3 float-animation pulse-gold">
                            <div class="text-xs text-neutral-500 tracking-wide uppercase">Learning</div>
                            <div class="text-lux-gold font-serif text-lg">Programming</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Scroll Indicator -->
        <div class="absolute bottom-8 left-1/2 -translate-x-1/2 flex flex-col items-center gap-2 animate-bounce">
            <span class="text-[10px] text-neutral-600 tracking-widest uppercase">Scroll</span>
            <span class="iconify text-neutral-600" data-icon="lucide:chevron-down" data-width="16"></span>
        </div>
    </section>

    <!-- About Section -->
    <section id="about" class="py-24 relative">
        <div class="max-w-7xl mx-auto px-4 sm:px-6">
            <div class="flex flex-col lg:flex-row gap-16 lg:gap-24 items-center">
                <!-- Image Side -->
                <div class="lg:w-5/12 animate-on-scroll from-left">
                    <div class="relative">
                        <div class="aspect-[3/4] rounded-sm overflow-hidden border border-lux-border">
                            <img src="https://picsum.photos/seed/arzoo-about/600/800.jpg" alt="About Arzoo" class="w-full h-full object-cover opacity-70 hover:opacity-90 transition-opacity duration-700">
                        </div>
                        <div class="absolute -bottom-6 -right-6 bg-lux-panel border border-lux-border rounded-sm p-6">
                            <div class="text-3xl font-serif text-lux-gold">01+</div>
                            <div class="text-xs text-neutral-500 tracking-wide uppercase mt-1">Year of Learning</div>
                        </div>
                    </div>
                </div>

                <!-- Content Side -->
                <div class="lg:w-7/12">
                    <div class="animate-on-scroll">
                        <span class="text-xs font-semibold tracking-widest uppercase text-lux-gold mb-4 block">About Me</span>
                        <h2 class="font-serif text-3xl sm:text-4xl tracking-tight mb-6 leading-tight line-draw">
                            Driven by curiosity,<br>
                            <span class="text-neutral-400">powered by learning.</span>
                        </h2>
                    </div>
                    <div class="animate-on-scroll" style="transition-delay: 0.15s;">
                        <p class="text-sm font-light text-neutral-400 leading-relaxed mb-6">
                            My name is <span class="text-white font-normal">Arzoo</span>. I completed my <span class="text-white font-normal">12th class from GSSS</span> (Government Senior Secondary School), and now I'm pursuing <span class="text-lux-gold font-normal">COPA (Computer Operator and Programming Assistant)</span> to build a strong foundation in the world of computers and technology.
                        </p>
                        <p class="text-sm font-light text-neutral-400 leading-relaxed mb-8">
                            I believe that every great journey begins with a single step, and my step is learning — learning how computers work, how to write code, how to solve problems, and how to turn ideas into reality. I'm passionate, dedicated, and always eager to grow.
                        </p>
                    </div>

                    <!-- Info Grid -->
                    <div class="animate-on-scroll grid grid-cols-1 sm:grid-cols-2 gap-4 mb-8" style="transition-delay: 0.3s;">
                        <div class="flex items-center gap-3 p-4 border border-lux-border rounded-sm bg-lux-panel/50">
                            <span class="iconify text-lux-gold" data-icon="lucide:user" data-width="16"></span>
                            <div>
                                <div class="text-[10px] text-neutral-600 tracking-widest uppercase">Name</div>
                                <div class="text-sm text-white font-normal">Arzoo</div>
                            </div>
                        </div>
                        <div class="flex items-center gap-3 p-4 border border-lux-border rounded-sm bg-lux-panel/50">
                            <span class="iconify text-lux-gold" data-icon="lucide:graduation-cap" data-width="16"></span>
                            <div>
                                <div class="text-[10px] text-neutral-600 tracking-widest uppercase">Course</div>
                                <div class="text-sm text-white font-normal">COPA</div>
                            </div>
                        </div>
                        <div class="flex items-center gap-3 p-4 border border-lux-border rounded-sm bg-lux-panel/50">
                            <span class="iconify text-lux-gold" data-icon="lucide:map-pin" data-width="16"></span>
                            <div>
                                <div class="text-[10px] text-neutral-600 tracking-widest uppercase">School</div>
                                <div class="text-sm text-white font-normal">GSSS</div>
                            </div>
                        </div>
                        <div class="flex items-center gap-3 p-4 border border-lux-border rounded-sm bg-lux-panel/50">
                            <span class="iconify text-lux-gold" data-icon="lucide:heart" data-width="16"></span>
                            <div>
                                <div class="text-[10px] text-neutral-600 tracking-widest uppercase">Interest</div>
                                <div class="text-sm text-white font-normal">Programming</div>
                            </div>
                        </div>
                    </div>

                    <div class="animate-on-scroll" style="transition-delay: 0.45s;">
                        <a href="#contact" class="inline-flex items-center gap-3 px-6 py-3 bg-white text-lux-black text-xs font-semibold tracking-widest uppercase hover:bg-lux-gold transition-all duration-150 rounded-sm group">
                            Let's Connect
                            <span class="iconify group-hover:translate-x-1 transition-transform duration-150" data-icon="lucide:arrow-up-right" data-width="14"></span>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Education Section -->
    <section id="education" class="py-24 bg-lux-charcoal/50 relative">
        <div class="absolute inset-0 opacity-[0.02]" style="background-image: radial-gradient(circle at 1px 1px, rgba(255,255,255,0.3) 1px, transparent 0); background-size: 40px 40px;"></div>
        <div class="relative max-w-7xl mx-auto px-4 sm:px-6">
            <div class="text-center mb-16 animate-on-scroll">
                <span class="text-xs font-semibold tracking-widest uppercase text-lux-gold mb-4 block">My Journey</span>
                <h2 class="font-serif text-3xl sm:text-4xl tracking-tight">
                    Education <span class="text-neutral-500">&</span> Training
                </h2>
            </div>

            <!-- Timeline -->
            <div class="max-w-3xl mx-auto relative">
                <!-- Timeline Line -->
                <div class="absolute left-4 sm:left-1/2 top-0 bottom-0 w-px bg-lux-border sm:-translate-x-px"></div>

                <!-- Item 1: 12th -->
                <div class="relative flex flex-col sm:flex-row gap-6 sm:gap-0 mb-12 animate-on-scroll">
                    <div class="sm:w-1/2 sm:pr-12 sm:text-right pl-12 sm:pl-0">
                        <span class="text-xs font-semibold tracking-widest uppercase text-lux-gold">Completed</span>
                        <h3 class="font-serif text-xl mt-2 mb-2">12th Class</h3>
                        <p class="text-sm font-light text-neutral-400 leading-relaxed">
                            Successfully completed my senior secondary education from Government Senior Secondary School (GSSS). Built a strong academic foundation and developed discipline, focus, and a love for learning.
                        </p>
                    </div>
                    <!-- Dot -->
                    <div class="absolute left-4 sm:left-1/2 top-1 w-3 h-3 bg-lux-gold rounded-full -translate-x-1.5 ring-4 ring-lux-black"></div>
                    <div class="sm:w-1/2 sm:pl-12 pl-12">
                        <div class="inline-flex items-center gap-2 px-3 py-1.5 border border-lux-border rounded-sm bg-lux-panel/50 text-xs text-neutral-400">
                            <span class="iconify" data-icon="lucide:school" data-width="12"></span>
                            GSSS
                        </div>
                    </div>
                </div>

                <!-- Item 2: COPA -->
                <div class="relative flex flex-col sm:flex-row gap-6 sm:gap-0 mb-12 animate-on-scroll" style="transition-delay: 0.2s;">
                    <div class="sm:w-1/2 sm:pr-12 pl-12 sm:pl-0 sm:order-1 order-2">
                        <div class="inline-flex items-center gap-2 px-3 py-1.5 border border-lux-gold/30 rounded-sm bg-lux-gold/5 text-xs text-lux-gold">
                            <span class="w-2 h-2 bg-lux-gold rounded-full animate-pulse"></span>
                            Currently Pursuing
                        </div>
                    </div>
                    <!-- Dot -->
                    <div class="absolute left-4 sm:left-1/2 top-1 w-3 h-3 bg-lux-gold rounded-full -translate-x-1.5 ring-4 ring-lux-black pulse-gold sm:order-2"></div>
                    <div class="sm:w-1/2 sm:pl-12 pl-12 sm:order-3 order-1">
                        <span class="text-xs font-semibold tracking-widest uppercase text-lux-gold">In Progress</span>
                        <h3 class="font-serif text-xl mt-2 mb-2">COPA — Computer Operator &<br>Programming Assistant</h3>
                        <p class="text-sm font-light text-neutral-400 leading-relaxed">
                            Gaining hands-on expertise in computer operations, office automation, programming fundamentals, web basics, database management, and more. This course is shaping my technical skills for the digital world.
                        </p>
                        <div class="flex flex-wrap gap-2 mt-4">
                            <span class="px-2.5 py-1 text-[10px] tracking-wider uppercase border border-lux-border rounded-sm text-neutral-500">MS Office</span>
                            <span class="px-2.5 py-1 text-[10px] tracking-wider uppercase border border-lux-border rounded-sm text-neutral-500">HTML/CSS</span>
                            <span class="px-2.5 py-1 text-[10px] tracking-wider uppercase border border-lux-border rounded-sm text-neutral-500">Programming</span>
                            <span class="px-2.5 py-1 text-[10px] tracking-wider uppercase border border-lux-border rounded-sm text-neutral-500">Database</span>
                        </div>
                    </div>
                </div>

                <!-- Item 3: Future Goal -->
                <div class="relative flex flex-col sm:flex-row gap-6 sm:gap-0 animate-on-scroll" style="transition-delay: 0.4s;">
                    <div class="sm:w-1/2 sm:pr-12 sm:text-right pl-12 sm:pl-0">
                        <span class="text-xs font-semibold tracking-widest uppercase text-neutral-600">Future Goal</span>
                        <h3 class="font-serif text-xl mt-2 mb-2 text-neutral-400">Web Developer</h3>
                        <p class="text-sm font-light text-neutral-600 leading-relaxed">
                            Aiming to become a skilled web developer, creating beautiful and functional websites and applications that make a difference.
                        </p>
                    </div>
                    <div class="absolute left-4 sm:left-1/2 top-1 w-3 h-3 bg-neutral-700 rounded-full -translate-x-1.5 ring-4 ring-lux-black"></div>
                    <div class="sm:w-1/2 sm:pl-12 pl-12"></div>
                </div>
            </div>
        </div>
    </section>

    <!-- Skills Section -->
    <section id="skills" class="py-24 relative">
        <div class="max-w-7xl mx-auto px-4 sm:px-6">
            <div class="text-center mb-16 animate-on-scroll">
                <span class="text-xs font-semibold tracking-widest uppercase text-lux-gold mb-4 block">What I Know</span>
                <h2 class="font-serif text-3xl sm:text-4xl tracking-tight">
                    Skills <span class="text-neutral-500">&</span> Tools
                </h2>
            </div>

            <!-- Skill Categories -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                <!-- Card 1: Computer Fundamentals -->
                <div class="animate-on-scroll card-hover p-8 border border-white/5 rounded-sm bg-lux-panel/50 hover:bg-lux-panel transition-colors duration-500">
                    <div class="w-12 h-12 rounded-sm bg-lux-gold/10 border border-lux-gold/20 flex items-center justify-center mb-6">
                        <span class="iconify text-lux-gold" data-icon="lucide:monitor" data-width="22"></span>
                    </div>
                    <h3 class="font-serif text-lg mb-3">Computer Fundamentals</h3>
                    <p class="text-sm font-light text-neutral-500 leading-relaxed mb-6">Understanding of hardware, software, operating systems, and computer architecture basics.</p>
                    <div class="space-y-3">
                        <div>
                            <div class="flex justify-between mb-1"><span class="text-xs text-neutral-400">Windows OS</span><span class="text-xs text-lux-gold">85%</span></div>
                            <div class="h-1 bg-lux-border rounded-full overflow-hidden"><div class="skill-bar-fill h-full bg-gradient-to-r from-lux-gold to-lux-golddim rounded-full" style="--skill-width: 85%"></div></div>
                        </div>
                        <div>
                            <div class="flex justify-between mb-1"><span class="text-xs text-neutral-400">Hardware Basics</span><span class="text-xs text-lux-gold">70%</span></div>
                            <div class="h-1 bg-lux-border rounded-full overflow-hidden"><div class="skill-bar-fill h-full bg-gradient-to-r from-lux-gold to-lux-golddim rounded-full" style="--skill-width: 70%"></div></div>
                        </div>
                    </div>
                </div>

                <!-- Card 2: Office Suite -->
                <div class="animate-on-scroll card-hover p-8 border border-white/5 rounded-sm bg-lux-panel/50 hover:bg-lux-panel transition-colors duration-500" style="transition-delay: 0.1s;">
                    <div class="w-12 h-12 rounded-sm bg-lux-gold/10 border border-lux-gold/20 flex items-center justify-center mb-6">
                        <span class="iconify text-lux-gold" data-icon="lucide:file-spreadsheet" data-width="22"></span>
                    </div>
                    <h3 class="font-serif text-lg mb-3">MS Office Suite</h3>
                    <p class="text-sm font-light text-neutral-500 leading-relaxed mb-6">Proficient in creating documents, spreadsheets, presentations, and managing data effectively.</p>
                    <div class="space-y-3">
                        <div>
                            <div class="flex justify-between mb-1"><span class="text-xs text-neutral-400">MS Word</span><span class="text-xs text-lux-gold">90%</span></div>
                            <div class="h-1 bg-lux-border rounded-full overflow-hidden"><div class="skill-bar-fill h-full bg-gradient-to-r from-lux-gold to-lux-golddim rounded-full" style="--skill-width: 90%"></div></div>
                        </div>
                        <div>
                            <div class="flex justify-between mb-1"><span class="text-xs text-neutral-400">MS Excel</span><span class="text-xs text-lux-gold">80%</span></div>
                            <div class="h-1 bg-lux-border rounded-full overflow-hidden"><div class="skill-bar-fill h-full bg-gradient-to-r from-lux-gold to-lux-golddim rounded-full" style="--skill-width: 80%"></div></div>
                        </div>
                        <div>
                            <div class="flex justify-between mb-1"><span class="text-xs text-neutral-400">MS PowerPoint</span><span class="text-xs text-lux-gold">75%</span></div>
                            <div class="h-1 bg-lux-border rounded-full overflow-hidden"><div class="skill-bar-fill h-full bg-gradient-to-r from-lux-gold to-lux-golddim rounded-full" style="--skill-width: 75%"></div></div>
                        </div>
                    </div>
                </div>

                <!-- Card 3: Programming -->
                <div class="animate-on-scroll card-hover p-8 border border-white/5 rounded-sm bg-lux-panel/50 hover:bg-lux-panel transition-colors duration-500" style="transition-delay: 0.2s;">
                    <div class="w-12 h-12 rounded-sm bg-lux-gold/10 border border-lux-gold/20 flex items-center justify-center mb-6">
                        <span class="iconify text-lux-gold" data-icon="lucide:code-2" data-width="22"></span>
                    </div>
                    <h3 class="font-serif text-lg mb-3">Programming</h3>
                    <p class="text-sm font-light text-neutral-500 leading-relaxed mb-6">Learning programming logic, algorithms, and building foundational coding skills.</p>
                    <div class="space-y-3">
                        <div>
                            <div class="flex justify-between mb-1"><span class="text-xs text-neutral-400">HTML / CSS</span><span class="text-xs text-lux-gold">75%</span></div>
                            <div class="h-1 bg-lux-border rounded-full overflow-hidden"><div class="skill-bar-fill h-full bg-gradient-to-r from-lux-gold to-lux-golddim rounded-full" style="--skill-width: 75%"></div></div>
                        </div>
                        <div>
                            <div class="flex justify-between mb-1"><span class="text-xs text-neutral-400">C Language</span><span class="text-xs text-lux-gold">60%</span></div>
                            <div class="h-1 bg-lux-border rounded-full overflow-hidden"><div class="skill-bar-fill h-full bg-gradient-to-r from-lux-gold to-lux-golddim rounded-full" style="--skill-width: 60%"></div></div>
                        </div>
                    </div>
                </div>

                <!-- Card 4: Web Basics -->
                <div class="animate-on-scroll card-hover p-8 border border-white/5 rounded-sm bg-lux-panel/50 hover:bg-lux-panel transition-colors duration-500" style="transition-delay: 0.3s;">
                    <div class="w-12 h-12 rounded-sm bg-lux-gold/10 border border-lux-gold/20 flex items-center justify-center mb-6">
                        <span class="iconify text-lux-gold" data-icon="lucide:globe" data-width="22"></span>
                    </div>
                    <h3 class="font-serif text-lg mb-3">Web Basics</h3>
                    <p class="text-sm font-light text-neutral-500 leading-relaxed mb-6">Understanding of how the internet works, web browsers, email, and online tools.</p>
                    <div class="space-y-3">
                        <div>
                            <div class="flex justify-between mb-1"><span class="text-xs text-neutral-400">Internet & Email</span><span class="text-xs text-lux-gold">90%</span></div>
                            <div class="h-1 bg-lux-border rounded-full overflow-hidden"><div class="skill-bar-fill h-full bg-gradient-to-r from-lux-gold to-lux-golddim rounded-full" style="--skill-width: 90%"></div></div>
                        </div>
                        <div>
                            <div class="flex justify-between mb-1"><span class="text-xs text-neutral-400">Web Browsing</span><span class="text-xs text-lux-gold">95%</span></div>
                            <div class="h-1 bg-lux-border rounded-full overflow-hidden"><div class="skill-bar-fill h-full bg-gradient-to-r from-lux-gold to-lux-golddim rounded-full" style="--skill-width: 95%"></div></div>
                        </div>
                    </div>
                </div>

                <!-- Card 5: Database -->
                <div class="animate-on-scroll card-hover p-8 border border-white/5 rounded-sm bg-lux-panel/50 hover:bg-lux-panel transition-colors duration-500" style="transition-delay: 0.4s;">
                    <div class="w-12 h-12 rounded-sm bg-lux-gold/10 border border-lux-gold/20 flex items-center justify-center mb-6">
                        <span class="iconify text-lux-gold" data-icon="lucide:database" data-width="22"></span>
                    </div>
                    <h3 class="font-serif text-lg mb-3">Database</h3>
                    <p class="text-sm font-light text-neutral-500 leading-relaxed mb-6">Learning database concepts, data entry, management, and basic SQL queries.</p>
                    <div class="space-y-3">
                        <div>
                            <div class="flex justify-between mb-1"><span class="text-xs text-neutral-400">DB Concepts</span><span class="text-xs text-lux-gold">65%</span></div>
                            <div class="h-1 bg-lux-border rounded-full overflow-hidden"><div class="skill-bar-fill h-full bg-gradient-to-r from-lux-gold to-lux-golddim rounded-full" style="--skill-width: 65%"></div></div>
                        </div>
                        <div>
                            <div class="flex justify-between mb-1"><span class="text-xs text-neutral-400">Basic SQL</span><span class="text-xs text-lux-gold">55%</span></div>
                            <div class="h-1 bg-lux-border rounded-full overflow-hidden"><div class="skill-bar-fill h-full bg-gradient-to-r from-lux-gold to-lux-golddim rounded-full" style="--skill-width: 55%"></div></div>
                        </div>
                    </div>
                </div>

                <!-- Card 6: Typing -->
                <div class="animate-on-scroll card-hover p-8 border border-white/5 rounded-sm bg-lux-panel/50 hover:bg-lux-panel transition-colors duration-500" style="transition-delay: 0.5s;">
                    <div class="w-12 h-12 rounded-sm bg-lux-gold/10 border border-lux-gold/20 flex items-center justify-center mb-6">
                        <span class="iconify text-lux-gold" data-icon="lucide:keyboard" data-width="22"></span>
                    </div>
                    <h3 class="font-serif text-lg mb-3">Typing & Data Entry</h3>
                    <p class="text-sm font-light text-neutral-500 leading-relaxed mb-6">Fast and accurate typing skills in both English and Hindi for efficient data entry.</p>
                    <div class="space-y-3">
                        <div>
                            <div class="flex justify-between mb-1"><span class="text-xs text-neutral-400">English Typing</span><span class="text-xs text-lux-gold">80%</span></div>
                            <div class="h-1 bg-lux-border rounded-full overflow-hidden"><div class="skill-bar-fill h-full bg-gradient-to-r from-lux-gold to-lux-golddim rounded-full" style="--skill-width: 80%"></div></div>
                        </div>
                        <div>
                            <div class="flex justify-between mb-1"><span class="text-xs text-neutral-400">Hindi Typing</span><span class="text-xs text-lux-gold">70%</span></div>
                            <div class="h-1 bg-lux-border rounded-full overflow-hidden"><div class="skill-bar-fill h-full bg-gradient-to-r from-lux-gold to-lux-golddim rounded-full" style="--skill-width: 70%"></div></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Projects Section -->
    <section id="projects" class="py-24 bg-lux-charcoal/50 relative">
        <div class="max-w-7xl mx-auto px-4 sm:px-6">
            <div class="text-center mb-16 animate-on-scroll">
                <span class="text-xs font-semibold tracking-widest uppercase text-lux-gold mb-4 block">My Work</span>
                <h2 class="font-serif text-3xl sm:text-4xl tracking-tight">
                    Projects & <span class="text-neutral-500">Practice</span>
                </h2>
                <p class="text-sm font-light text-neutral-500 mt-4 max-w-lg mx-auto leading-relaxed">Here are some of the projects and practice work I've done during my COPA training and self-learning journey.</p>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                <!-- Project 1 -->
                <div class="animate-on-scroll card-hover group rounded-sm border border-white/5 overflow-hidden bg-lux-panel/50">
                    <div class="aspect-[16/10] overflow-hidden relative">
                        <img src="https://picsum.photos/seed/project-website/600/375.jpg" alt="Simple Website" class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-700 opacity-60 group-hover:opacity-80">
                        <div class="absolute inset-0 bg-gradient-to-t from-lux-panel via-transparent to-transparent"></div>
                        <div class="absolute top-3 right-3 px-2.5 py-1 bg-lux-black/80 border border-lux-border rounded-sm text-[10px] tracking-widest uppercase text-lux-gold">HTML/CSS</div>
                    </div>
                    <div class="p-6">
                        <h3 class="font-serif text-lg mb-2 group-hover:text-lux-gold transition-colors duration-300">Simple Static Website</h3>
                        <p class="text-sm font-light text-neutral-500 leading-relaxed mb-4">Built a multi-page static website using HTML and CSS as part of my web development practice.</p>
                        <div class="flex items-center gap-2 text-xs text-neutral-600">
                            <span class="iconify" data-icon="lucide:code-2" data-width="12"></span>
                            HTML, CSS
                        </div>
                    </div>
                </div>

                <!-- Project 2 -->
                <div class="animate-on-scroll card-hover group rounded-sm border border-white/5 overflow-hidden bg-lux-panel/50" style="transition-delay: 0.15s;">
                    <div class="aspect-[16/10] overflow-hidden relative">
                        <img src="https://picsum.photos/seed/project-excel/600/375.jpg" alt="Excel Dashboard" class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-700 opacity-60 group-hover:opacity-80">
                        <div class="absolute inset-0 bg-gradient-to-t from-lux-panel via-transparent to-transparent"></div>
                        <div class="absolute top-3 right-3 px-2.5 py-1 bg-lux-black/80 border border-lux-border rounded-sm text-[10px] tracking-widest uppercase text-lux-gold">Excel</div>
                    </div>
                    <div class="p-6">
                        <h3 class="font-serif text-lg mb-2 group-hover:text-lux-gold transition-colors duration-300">Student Marksheet in Excel</h3>
                        <p class="text-sm font-light text-neutral-500 leading-relaxed mb-4">Created an automated student marksheet using formulas, conditional formatting, and charts in MS Excel.</p>
                        <div class="flex items-center gap-2 text-xs text-neutral-600">
                            <span class="iconify" data-icon="lucide:file-spreadsheet" data-width="12"></span>
                            MS Excel, Formulas
                        </div>
                    </div>
                </div>

                <!-- Project 3 -->
                <div class="animate-on-scroll card-hover group rounded-sm border border-white/5 overflow-hidden bg-lux-panel/50" style="transition-delay: 0.3s;">
                    <div class="aspect-[16/10] overflow-hidden relative">
                        <img src="https://picsum.photos/seed/project-c-program/600/375.jpg" alt="C Program" class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-700 opacity-60 group-hover:opacity-80">
                        <div class="absolute inset-0 bg-gradient-to-t from-lux-panel via-transparent to-transparent"></div>
                        <div class="absolute top-3 right-3 px-2.5 py-1 bg-lux-black/80 border border-lux-border rounded-sm text-[10px] tracking-widest uppercase text-lux-gold">C Lang</div>
                    </div>
                    <div class="p-6">
                        <h3 class="font-serif text-lg mb-2 group-hover:text-lux-gold transition-colors duration-300">Simple Calculator Program</h3>
                        <p class="text-sm font-light text-neutral-500 leading-relaxed mb-4">Wrote a C program that performs basic arithmetic operations — addition, subtraction, multiplication, division.</p>
                        <div class="flex items-center gap-2 text-xs text-neutral-600">
                            <span class="iconify" data-icon="lucide:terminal" data-width="12"></span>
                            C Language
                        </div>
                    </div>
                </div>

                <!-- Project 4 -->
                <div class="animate-on-scroll card-hover group rounded-sm border border-white/5 overflow-hidden bg-lux-panel/50" style="transition-delay: 0.1s;">
                    <div class="aspect-[16/10] overflow-hidden relative">
                        <img src="https://picsum.photos/seed/project-ppt/600/375.jpg" alt="PowerPoint" class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-700 opacity-60 group-hover:opacity-80">
                        <div class="absolute inset-0 bg-gradient-to-t from-lux-panel via-transparent to-transparent"></div>
                        <div class="absolute top-3 right-3 px-2.5 py-1 bg-lux-black/80 border border-lux-border rounded-sm text-[10px] tracking-widest uppercase text-lux-gold">PPT</div>
                    </div>
                    <div class="p-6">
                        <h3 class="font-serif text-lg mb-2 group-hover:text-lux-gold transition-colors duration-300">Computer Awareness Presentation</h3>
                        <p class="text-sm font-light text-neutral-500 leading-relaxed mb-4">Designed a professional PowerPoint presentation on computer fundamentals with animations and transitions.</p>
                        <div class="flex items-center gap-2 text-xs text-neutral-600">
                            <span class="iconify" data-icon="lucide:presentation" data-width="12"></span>
                            MS PowerPoint
                        </div>
                    </div>
                </div>

                <!-- Project 5 -->
                <div class="animate-on-scroll card-hover group rounded-sm border border-white/5 overflow-hidden bg-lux-panel/50" style="transition-delay: 0.25s;">
                    <div class="aspect-[16/10] overflow-hidden relative">
                        <img src="https://picsum.photos/seed/project-db/600/375.jpg" alt="Database" class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-700 opacity-60 group-hover:opacity-80">
                        <div class="absolute inset-0 bg-gradient-to-t from-lux-panel via-transparent to-transparent"></div>
                        <div class="absolute top-3 right-3 px-2.5 py-1 bg-lux-black/80 border border-lux-border rounded-sm text-[10px] tracking-widest uppercase text-lux-gold">Database</div>
                    </div>
                    <div class="p-6">
                        <h3 class="font-serif text-lg mb-2 group-hover:text-lux-gold transition-colors duration-300">Student Database System</h3>
                        <p class="text-sm font-light text-neutral-500 leading-relaxed mb-4">Created a simple student record database with tables, forms, and basic query operations.</p>
                        <div class="flex items-center gap-2 text-xs text-neutral-600">
                            <span class="iconify" data-icon="lucide:database" data-width="12"></span>
                            DBMS, SQL
                        </div>
                    </div>
                </div>

                <!-- Project 6: More Coming -->
                <div class="animate-on-scroll card-hover group rounded-sm border border-dashed border-lux-border/50 bg-transparent flex flex-col items-center justify-center p-8 min-h-[320px]" style="transition-delay: 0.4s;">
                    <div class="w-16 h-16 rounded-full border border-lux-border flex items-center justify-center mb-4 group-hover:border-lux-gold/30 transition-colors duration-300">
                        <span class="iconify text-neutral-600 group-hover:text-lux-gold transition-colors duration-300" data-icon="lucide:plus" data-width="24"></span>
                    </div>
                    <h3 class="font-serif text-lg mb-2 text-neutral-500 group-hover:text-neutral-300 transition-colors duration-300">More Coming Soon</h3>
                    <p class="text-sm font-light text-neutral-600 text-center leading-relaxed">I'm continuously learning and building. Stay tuned for more projects!</p>
                </div>
            </div>
        </div>
    </section>

    <!-- What I'm Learning Section -->
    <section class="py-24 relative overflow-hidden">
        <div class="absolute inset-0">
            <div class="absolute top-0 left-0 right-0 h-px bg-gradient-to-r from-transparent via-lux-gold/20 to-transparent"></div>
            <div class="absolute bottom-0 left-0 right-0 h-px bg-gradient-to-r from-transparent via-lux-gold/20 to-transparent"></div>
        </div>
        <div class="max-w-7xl mx-auto px-4 sm:px-6 relative z-10">
            <div class="text-center mb-16 animate-on-scroll">
                <span class="text-xs font-semibold tracking-widest uppercase text-lux-gold mb-4 block">Currently</span>
                <h2 class="font-serif text-3xl sm:text-4xl tracking-tight">
                    What I'm <span class="text-neutral-500">Learning</span>
                </h2>
            </div>

            <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-4 sm:gap-6">
                <div class="animate-on-scroll scale-up flex flex-col items-center text-center p-6 border border-white/5 rounded-sm bg-lux-panel/30 hover:border-lux-gold/20 transition-all duration-500 group">
                    <div class="w-14 h-14 rounded-full bg-orange-500/10 flex items-center justify-center mb-3 group-hover:scale-110 transition-transform duration-300">
                        <span class="iconify text-orange-400" data-icon="logos:html-5" data-width="26"></span>
                    </div>
                    <span class="text-xs font-medium text-neutral-400">HTML5</span>
                </div>
                <div class="animate-on-scroll scale-up flex flex-col items-center text-center p-6 border border-white/5 rounded-sm bg-lux-panel/30 hover:border-lux-gold/20 transition-all duration-500 group" style="transition-delay: 0.05s;">
                    <div class="w-14 h-14 rounded-full bg-blue-500/10 flex items-center justify-center mb-3 group-hover:scale-110 transition-transform duration-300">
                        <span class="iconify text-blue-400" data-icon="logos:css-3" data-width="26"></span>
                    </div>
                    <span class="text-xs font-medium text-neutral-400">CSS3</span>
                </div>
                <div class="animate-on-scroll scale-up flex flex-col items-center text-center p-6 border border-white/5 rounded-sm bg-lux-panel/30 hover:border-lux-gold/20 transition-all duration-500 group" style="transition-delay: 0.1s;">
                    <div class="w-14 h-14 rounded-full bg-yellow-500/10 flex items-center justify-center mb-3 group-hover:scale-110 transition-transform duration-300">
                        <span class="iconify text-yellow-400" data-icon="logos:javascript" data-width="26"></span>
                    </div>
                    <span class="text-xs font-medium text-neutral-400">JavaScript</span>
                </div>
                <div class="animate-on-scroll scale-up flex flex-col items-center text-center p-6 border border-white/5 rounded-sm bg-lux-panel/30 hover:border-lux-gold/20 transition-all duration-500 group" style="transition-delay: 0.15s;">
                    <div class="w-14 h-14 rounded-full bg-blue-600/10 flex items-center justify-center mb-3 group-hover:scale-110 transition-transform duration-300">
                        <span class="iconify text-blue-500" data-icon="logos:c" data-width="26"></span>
                    </div>
                    <span class="text-xs font-medium text-neutral-400">C Language</span>
                </div>
                <div class="animate-on-scroll scale-up flex flex-col items-center text-center p-6 border border-white/5 rounded-sm bg-lux-panel/30 hover:border-lux-gold/20 transition-all duration-500 group" style="transition-delay: 0.2s;">
                    <div class="w-14 h-14 rounded-full bg-green-500/10 flex items-center justify-center mb-3 group-hover:scale-110 transition-transform duration-300">
                        <span class="iconify text-green-400" data-icon="logos:mysql" data-width="26"></span>
                    </div>
                    <span class="text-xs font-medium text-neutral-400">MySQL</span>
                </div>
                <div class="animate-on-scroll scale-up flex flex-col items-center text-center p-6 border border-white/5 rounded-sm bg-lux-panel/30 hover:border-lux-gold/20 transition-all duration-500 group" style="transition-delay: 0.25s;">
                    <div class="w-14 h-14 rounded-full bg-red-500/10 flex items-center justify-center mb-3 group-hover:scale-110 transition-transform duration-300">
                        <span class="iconify text-red-400" data-icon="logos:ms-word" data-width="26"></span>
                    </div>
                    <span class="text-xs font-medium text-neutral-400">MS Office</span>
                </div>
            </div>
        </div>
    </section>

    <!-- Contact Section -->
    <section id="contact" class="py-24 bg-lux-charcoal/50 relative">
        <div class="absolute inset-0 opacity-[0.02]" style="background-image: radial-gradient(circle at 1px 1px, rgba(255,255,255,0.3) 1px, transparent 0); background-size: 40px 40px;"></div>
        <div class="max-w-7xl mx-auto px-4 sm:px-6 relative z-10">
            <div class="flex flex-col lg:flex-row gap-16 lg:gap-24">
                <!-- Left -->
                <div class="lg:w-5/12 animate-on-scroll from-left">
                    <span class="text-xs font-semibold tracking-widest uppercase text-lux-gold mb-4 block">Get in Touch</span>
                    <h2 class="font-serif text-3xl sm:text-4xl tracking-tight mb-6 leading-tight">
                        Let's connect<br>
                        <span class="text-neutral-500">and build something.</span>
                    </h2>
                    <p class="text-sm font-light text-neutral-400 leading-relaxed mb-10">
                        I'm always open to new opportunities, learning collaborations, or just a friendly conversation about technology. Feel free to reach out!
                    </p>

                    <div class="space-y-6">
                        <div class="flex items-center gap-4">
                            <div class="w-12 h-12 rounded-sm border border-lux-border flex items-center justify-center flex-shrink-0">
                                <span class="iconify text-lux-gold" data-icon="lucide:mail" data-width="18"></span>
                            </div>
                            <div>
                                <div class="text-[10px] text-neutral-600 tracking-widest uppercase">Email</div>
                                <div class="text-sm text-white">arzoo@example.com</div>
                            </div>
                        </div>
                        <div class="flex items-center gap-4">
                            <div class="w-12 h-12 rounded-sm border border-lux-border flex items-center justify-center flex-shrink-0">
                                <span class="iconify text-lux-gold" data-icon="lucide:phone" data-width="18"></span>
                            </div>
                            <div>
                                <div class="text-[10px] text-neutral-600 tracking-widest uppercase">Phone</div>
                                <div class="text-sm text-white">+91 XXXXX XXXXX</div>
                            </div>
                        </div>
                        <div class="flex items-center gap-4">
                            <div class="w-12 h-12 rounded-sm border border-lux-border flex items-center justify-center flex-shrink-0">
                                <span class="iconify text-lux-gold" data-icon="lucide:map-pin" data-width="18"></span>
                            </div>
                            <div>
                                <div class="text-[10px] text-neutral-600 tracking-widest uppercase">Location</div>
                                <div class="text-sm text-white">India</div>
                            </div>
                        </div>
                    </div>

                    <!-- Social Links -->
                    <div class="flex items-center gap-3 mt-10">
                        <a href="#" class="w-11 h-11 rounded-sm border border-lux-border flex items-center justify-center text-neutral-500 hover:text-lux-gold hover:border-lux-gold/30 transition-all duration-300">
                            <span class="iconify" data-icon="lucide:github" data-width="16"></span>
                        </a>
                        <a href="#" class="w-11 h-11 rounded-sm border border-lux-border flex items-center justify-center text-neutral-500 hover:text-lux-gold hover:border-lux-gold/30 transition-all duration-300">
                            <span class="iconify" data-icon="lucide:linkedin" data-width="16"></span>
                        </a>
                        <a href="#" class="w-11 h-11 rounded-sm border border-lux-border flex items-center justify-center text-neutral-500 hover:text-lux-gold hover:border-lux-gold/30 transition-all duration-300">
                            <span class="iconify" data-icon="lucide:instagram" data-width="16"></span>
                        </a>
                        <a href="#" class="w-11 h-11 rounded-sm border border-lux-border flex items-center justify-center text-neutral-500 hover:text-lux-gold hover:border-lux-gold/30 transition-all duration-300">
                            <span class="iconify" data-icon="lucide:twitter" data-width="16"></span>
                        </a>
                    </div>
                </div>

                <!-- Right: Contact Form -->
                <div class="lg:w-7/12 animate-on-scroll from-right">
                    <form id="contactForm" class="p-8 sm:p-10 border border-white/5 rounded-sm bg-lux-panel/50">
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-5 mb-5">
                            <div>
                                <label class="text-[10px] text-neutral-500 tracking-widest uppercase mb-2 block">Your Name</label>
                                <input type="text" required placeholder="John Doe" class="w-full bg-lux-black/50 border border-lux-border rounded-sm px-4 py-3 text-sm text-white placeholder:text-neutral-700 focus:outline-none focus:border-lux-gold/50 transition-colors duration-300">
                            </div>
                            <div>
                                <label class="text-[10px] text-neutral-500 tracking-widest uppercase mb-2 block">Your Email</label>
                                <input type="email" required placeholder="john@email.com" class="w-full bg-lux-black/50 border border-lux-border rounded-sm px-4 py-3 text-sm text-white placeholder:text-neutral-700 focus:outline-none focus:border-lux-gold/50 transition-colors duration-300">
                            </div>
                        </div>
                        <div class="mb-5">
                            <label class="text-[10px] text-neutral-500 tracking-widest uppercase mb-2 block">Subject</label>
                            <input type="text" required placeholder="Let's talk about..." class="w-full bg-lux-black/50 border border-lux-border rounded-sm px-4 py-3 text-sm text-white placeholder:text-neutral-700 focus:outline-none focus:border-lux-gold/50 transition-colors duration-300">
                        </div>
                        <div class="mb-8">
                            <label class="text-[10px] text-neutral-500 tracking-widest uppercase mb-2 block">Message</label>
                            <textarea required rows="5" placeholder="Write your message here..." class="w-full bg-lux-black/50 border border-lux-border rounded-sm px-4 py-3 text-sm text-white placeholder:text-neutral-700 focus:outline-none focus:border-lux-gold/50 transition-colors duration-300 resize-none"></textarea>
                        </div>
                        <button type="submit" class="w-full sm:w-auto px-10 py-4 bg-white text-lux-black text-xs font-semibold tracking-widest uppercase hover:bg-lux-gold transition-all duration-150 rounded-sm flex items-center justify-center gap-3 group">
                            Send Message
                            <span class="iconify group-hover:translate-x-1 transition-transform duration-150" data-icon="lucide:send" data-width="14"></span>
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="py-12 border-t border-white/5">
        <div class="max-w-7xl mx-auto px-4 sm:px-6">
            <div class="flex flex-col sm:flex-row items-center justify-between gap-6">
                <div class="flex items-center gap-2">
                    <div class="w-8 h-8 rounded-sm bg-lux-gold/10 border border-lux-gold/30 flex items-center justify-center">
                        <span class="text-lux-gold font-serif text-sm font-semibold">A</span>
                    </div>
                    <span class="text-sm text-neutral-500">© 2025 Arzoo. All rights reserved.</span>
                </div>
                <div class="flex items-center gap-6">
                    <a href="#hero" class="text-xs text-neutral-600 hover:text-white transition-colors duration-150">Home</a>
                    <a href="#about" class="text-xs text-neutral-600 hover:text-white transition-colors duration-150">About</a>
                    <a href="#skills" class="text-xs text-neutral-600 hover:text-white transition-colors duration-150">Skills</a>
                    <a href="#contact" class="text-xs text-neutral-600 hover:text-white transition-colors duration-150">Contact</a>
                </div>
                <div class="flex items-center gap-1 text-xs text-neutral-700">
                    Made with <span class="iconify text-lux-gold mx-1" data-icon="lucide:heart" data-width="12"></span> by Arzoo
                </div>
            </div>
        </div>
    </footer>

    <!-- Toast Notification -->
    <div id="toast" class="toast fixed bottom-6 right-6 z-50 bg-lux-panel border border-lux-gold/30 rounded-sm px-6 py-4 flex items-center gap-3 shadow-2xl">
        <span class="iconify text-lux-gold" data-icon="lucide:check-circle" data-width="18"></span>
        <span class="text-sm text-white">Message sent successfully!</span>
    </div>

    <!-- Back to Top -->
    <button id="backToTop" class="fixed bottom-6 left-6 z-50 w-10 h-10 bg-lux-panel border border-lux-border rounded-sm flex items-center justify-center text-neutral-500 hover:text-lux-gold hover:border-lux-gold/30 transition-all duration-300 opacity-0 translate-y-4 pointer-events-none" aria-label="Back to top">
        <span class="iconify" data-icon="lucide:chevron-up" data-width="16"></span>
    </button>

    <script>
        // ========== Mobile Menu ==========
        const menuBtn = document.getElementById('menuBtn');
        const mobileMenu = document.getElementById('mobileMenu');
        const mobileNavLinks = document.querySelectorAll('.mobile-nav-link');
        const menuLines = document.querySelectorAll('.menu-line');
        let menuOpen = false;

        menuBtn.addEventListener('click', () => {
            menuOpen = !menuOpen;
            mobileMenu.classList.toggle('open', menuOpen);
            document.body.style.overflow = menuOpen ? 'hidden' : '';
            
            if (menuOpen) {
                menuLines[0].style.transform = 'rotate(45deg) translate(4px, 4px)';
                menuLines[1].style.opacity = '0';
                menuLines[2].style.transform = 'rotate(-45deg) translate(4px, -4px)';
                menuLines[2].style.width = '24px';
            } else {
                menuLines[0].style.transform = '';
                menuLines[1].style.opacity = '1';
                menuLines[2].style.transform = '';
                menuLines[2].style.width = '';
            }
        });

        mobileNavLinks.forEach(link => {
            link.addEventListener('click', () => {
                menuOpen = false;
                mobileMenu.classList.remove('open');
                document.body.style.overflow = '';
                menuLines[0].style.transform = '';
                menuLines[1].style.opacity = '1';
                menuLines[2].style.transform = '';
                menuLines[2].style.width = '';
            });
        });

        // ========== Scroll Animations ==========
        const observerOptions = {
            threshold: 0.1,
            rootMargin: '0px 0px -50px 0px'
        };

        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('visible');
                    
                    // Animate skill bars
                    const skillBars = entry.target.querySelectorAll('.skill-bar-fill');
                    skillBars.forEach((bar, i) => {
                        setTimeout(() => bar.classList.add('filled'), i * 150);
                    });
                }
            });
        }, observerOptions);

        document.querySelectorAll('.animate-on-scroll').forEach(el => observer.observe(el));

        // Also observe skill cards for bar animations
        document.querySelectorAll('.skill-bar-fill').forEach(bar => {
            const card = bar.closest('.animate-on-scroll');
            if (card) observer.observe(card);
        });

        // ========== Navbar Scroll Effect ==========
        const navbar = document.getElementById('navbar');
        let lastScroll = 0;

        window.addEventListener('scroll', () => {
            const currentScroll = window.pageYOffset;
            
            if (currentScroll > 100) {
                navbar.style.borderBottomColor = 'rgba(255,255,255,0.08)';
            } else {
                navbar.style.borderBottomColor = 'rgba(255,255,255,0.03)';
            }

            // Back to top button
            const backToTop = document.getElementById('backToTop');
            if (currentScroll > 500) {
                backToTop.style.opacity = '1';
                backToTop.style.transform = 'translateY(0)';
                backToTop.style.pointerEvents = 'auto';
            } else {
                backToTop.style.opacity = '0';
                backToTop.style.transform = 'translateY(16px)';
                backToTop.style.pointerEvents = 'none';
            }

            lastScroll = currentScroll;
        });

        document.getElementById('backToTop').addEventListener('click', () => {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });

        // ========== Contact Form ==========
        document.getElementById('contactForm').addEventListener('submit', (e) => {
            e.preventDefault();
            
            const toast = document.getElementById('toast');
            toast.classList.add('show');
            
            // Reset form
            e.target.reset();
            
            setTimeout(() => {
                toast.classList.remove('show');
            }, 3500);
        });

        // ========== Active Nav Link ==========
        const sections = document.querySelectorAll('section[id]');
        const navLinks = document.querySelectorAll('nav a[href^="#"]');

        window.addEventListener('scroll', () => {
            let current = '';
            sections.forEach(section => {
                const sectionTop = section.offsetTop - 120;
                if (window.pageYOffset >= sectionTop) {
                    current = section.getAttribute('id');
                }
            });

            navLinks.forEach(link => {
                link.classList.remove('text-white');
                if (link.getAttribute('href') === `#${current}`) {
                    link.classList.add('text-white');
                }
            });
        });

        // ========== Smooth scroll for all anchor links ==========
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function(e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({ behavior: 'smooth', block: 'start' });
                }
            });
        });
    </script>
</body>
</html>
