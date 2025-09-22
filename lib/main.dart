import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';


void main() {
  runApp(const MarketProApp());
}

extension CustomColorOpacity on Color {
  Color customOpacity(double opacity) {
    return withAlpha((opacity * 255).toInt());
  }
}

class MarketProApp extends StatelessWidget {
  const MarketProApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF4C6FFF),
      brightness: Brightness.light,
    );

    return MaterialApp(
      title: 'Market Pro Academy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        useMaterial3: true,
        textTheme: GoogleFonts.interTextTheme(),
      ),
      home: const LandingPage(),
    );
  }
}

class R {
  static bool isMobile(BuildContext c) => MediaQuery.of(c).size.width < 700;
  static bool isTablet(BuildContext c) =>
      MediaQuery.of(c).size.width >= 700 && MediaQuery.of(c).size.width < 1100;
  static bool isDesktop(BuildContext c) => MediaQuery.of(c).size.width >= 1100;
}

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            _NavBar(),
            _HeroSection(),
            _TrustStatsStrip(),
            _ServicesSection(),
            _AdvantagesSection(),
            _CasesSection(),
            _PackagesSection(),
            _ContactCtaSection(),
            _Footer(),
          ],
        ),
      ),
    );
  }
}

class _NavBar extends StatefulWidget {
  const _NavBar();

  @override
  State<_NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<_NavBar> {
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final isMobile = R.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 60,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white.customOpacity(0.98),
        boxShadow: [
          BoxShadow(
            color: Colors.black.customOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          _Logo(),
          const Spacer(),
          if (!isMobile) _DesktopNavItems(scrollController: _scrollController),
          if (isMobile) _MobileMenu(scrollController: _scrollController),
        ],
      ),
    );
  }
}

class _DesktopNavItems extends StatelessWidget {
  final ScrollController scrollController;

  const _DesktopNavItems({required this.scrollController});

  @override
  Widget build(BuildContext context) {
    final navItems = [
      {'title': 'Услуги', 'key': 'services'},
      {'title': 'Преимущества', 'key': 'advantages'},
      {'title': 'Кейсы', 'key': 'cases'},
      {'title': 'Тарифы', 'key': 'packages'},
      {'title': 'Контакты', 'key': 'contacts'},
    ];

    return Row(
      children: [
        for (final item in navItems)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => _scrollToSection(item['key']!),
                child: Text(
                  item['title']!,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF334155),
                  ),
                ),
              ),
            ),
          ),
        const SizedBox(width: 20),
        _PrimaryBtn(
          label: 'Бесплатная консультация',
          onTap: () => _launchTel('+998952537007'),
          isLarge: true,
        ),
      ],
    );
  }

  void _scrollToSection(String sectionKey) {
    // Implementation for smooth scrolling to sections
  }
}

class _MobileMenu extends StatefulWidget {
  final ScrollController scrollController;

  const _MobileMenu({required this.scrollController});

  @override
  State<_MobileMenu> createState() => _MobileMenuState();
}

class _MobileMenuState extends State<_MobileMenu> {
  bool _isMenuOpen = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _PrimaryBtn(
          label: 'Связаться',
          onTap: () => _launchTel('+998952537007'),
        ),
        const SizedBox(width: 12),
        IconButton(
          icon: Icon(_isMenuOpen ? Icons.close : Icons.menu, size: 24),
          onPressed: () => setState(() => _isMenuOpen = !_isMenuOpen),
        ),
        if (_isMenuOpen) _MobileMenuOverlay(scrollController: widget.scrollController),
      ],
    );
  }
}

class _MobileMenuOverlay extends StatelessWidget {
  final ScrollController scrollController;

  const _MobileMenuOverlay({required this.scrollController});

  @override
  Widget build(BuildContext context) {
    final navItems = [
      {'title': 'Услуги', 'key': 'services'},
      {'title': 'Преимущества', 'key': 'advantages'},
      {'title': 'Кейсы', 'key': 'cases'},
      {'title': 'Тарифы', 'key': 'packages'},
      {'title': 'Контакты', 'key': 'contacts'},
    ];

    return Positioned(
      top: 80,
      left: 0,
      right: 0,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.customOpacity(0.2),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: [
            for (final item in navItems)
              ListTile(
                title: Text(item['title']!),
                onTap: () => _scrollToSection(item['key']!),
              ),
            const Divider(),
            ListTile(
              title: const Text('Бесплатная консультация'),
              textColor: Theme.of(context).colorScheme.primary,
              onTap: () => _launchTel('+998952537007'),
            ),
          ],
        ),
      ),
    );
  }

  void _scrollToSection(String sectionKey) {
    // Implementation for smooth scrolling to sections
  }
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {},
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.primary.customOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).colorScheme.primary.customOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(Icons.trending_up, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 12),
            Text('Market Pro Academy',
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0F172A),
                  letterSpacing: -0.5,
                )),
          ],
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    final isMobile = R.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 60 : 100,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary.customOpacity(0.05),
            Theme.of(context).colorScheme.primary.customOpacity(0.02),
            Colors.white,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          if (!isMobile) _DesktopHero(),
          if (isMobile) _MobileHero(),
        ],
      ),
    );
  }
}



class _MobileHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SuperTitle(text: 'Ваш стратегический партнёр на маркетплейсах'),
        const SizedBox(height: 20),
        Text(
          'Более 6 лет успешной работы в e-commerce. 300+ клиентов в России. Гарантируем выход в ТОП продаж за 2 месяца.',
          style: GoogleFonts.inter(
            fontSize: 16,
            height: 1.5,
            color: const Color(0xFF64748B),
          ),
        ),
        const SizedBox(height: 30),
        _HeroMetrics(),
        const SizedBox(height: 30),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _PrimaryBtn(
              label: 'Получить консультацию',
              onTap: () => _launchTel('+998952537007'),
            ),
            _GhostBtn(
              label: 'Скачать КП',
              onTap: () => _launchEmail('market.pro.academy2025@gmail.com'),
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroMetrics extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: const [
            _Metric(title: 'Клиентов остаются на 2-й месяц', value: '92%'),
            SizedBox(height: 20),
            _Metric(title: 'Оценивают работу ≥9 из 10', value: '89%'),
            SizedBox(height: 20),
            _Metric(title: 'Рост выручки от 6 месяцев', value: '61%'),
            SizedBox(height: 20),
            _Metric(title: 'Кейсы "под ключ"', value: '300+'),
          ],
        ),
      ),
    );
  }
}

class _SuperTitle extends StatelessWidget {
  final String text;
  const _SuperTitle({required this.text});

  @override
  Widget build(BuildContext context) {
    final isMobile = R.isMobile(context);

    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: isMobile ? 32 : 56,
        fontWeight: FontWeight.w800,
        height: 1.1,
        color: const Color(0xFF0F172A),
        letterSpacing: -1,
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String title;
  final String value;
  const _Metric({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.primary.customOpacity(0.8),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.check, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: GoogleFonts.inter(
                  color: const Color(0xFF64748B),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GlassCard extends StatelessWidget {
  final Widget child;
  const _GlassCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.customOpacity(0.7),
        boxShadow: [
          BoxShadow(
            blurRadius: 40,
            color: Colors.black.customOpacity(0.1),
            offset: const Offset(0, 20),
          ),
        ],
        border: Border.all(color: Colors.white.customOpacity(0.8)),
      ),
      child: child,
    );
  }
}

class _TrustStatsStrip extends StatelessWidget {
  const _TrustStatsStrip();

  @override
  Widget build(BuildContext context) {
    final isMobile = R.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 40,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFF8FAFC),
            const Color(0xFFF1F5F9),
          ],
        ),
      ),
      child: Wrap(
        spacing: 40,
        runSpacing: 30,
        alignment: WrapAlignment.spaceAround,
        children: const [
          _KpiTile(title: 'Опыт', value: '6+ лет'),
          _KpiTile(title: 'Команда', value: '~50 экспертов'),
          _KpiTile(title: 'Клиенты', value: '300+'),
          _KpiTile(title: 'Офисы', value: 'Ташкент / Самарканд / Москва'),
        ],
      ),
    );
  }
}

class _KpiTile extends StatelessWidget {
  final String title;
  final String value;
  const _KpiTile({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.customOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.customOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.verified_rounded,
              color: Theme.of(context).colorScheme.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0F172A),
                ),
              ),
              Text(
                title,
                style: GoogleFonts.inter(
                  color: const Color(0xFF64748B),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}



class _SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  const _SectionTitle({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 36,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          subtitle,
          style: GoogleFonts.inter(
            fontSize: 18,
            color: const Color(0xFF64748B),
            height: 1.5,
          ),
        ),
      ],
    );
  }
}



class _AdvantagesSection extends StatelessWidget {
  const _AdvantagesSection();

  @override
  Widget build(BuildContext context) {
    final isMobile = R.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF0F172A),
            const Color(0xFF1E293B),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Почему выбирают нас',
            style: GoogleFonts.inter(
              fontSize: 36,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '6+ лет экспертного опыта в e-commerce с 300+ успешными клиентами',
            style: GoogleFonts.inter(
              fontSize: 18,
              color: Colors.white70,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: const [
              _AdvCard(
                title: 'Экспертный опыт',
                desc: '6+ лет e-commerce, 300+ клиентов, глубокое знание нюансов всех площадок',
              ),
              _AdvCard(
                title: 'Индивидуальная стратегия',
                desc: 'Без шаблонов: под нишу, бюджет и цели клиента с персональным менеджером',
              ),
              _AdvCard(
                title: 'Минимизация рисков',
                desc: 'Предотвращение блокировок и штрафов через знание правил площадок',
              ),
              _AdvCard(
                title: 'Полная поддержка',
                desc: 'От запуска до масштабирования и выхода на новые рынки с гарантией результата',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AdvCard extends StatelessWidget {
  final String title;
  final String desc;
  const _AdvCard({required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 380,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white.customOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.customOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.customOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.star_rounded,
              color: Theme.of(context).colorScheme.primary,
              size: 24,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            desc,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: Colors.white70,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _CasesSection extends StatelessWidget {
  const _CasesSection();

  @override
  Widget build(BuildContext context) {
    final isMobile = R.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle(
            title: 'Кейсы успеха',
            subtitle: 'Реальные результаты наших клиентов на маркетплейсах',
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: const [
              _CaseCard(
                title: 'Текстиль — Wildberries',
                metric: '+150% продаж за 6 месяцев',
                desc: 'Производитель домашнего текстиля увеличил продажи благодаря оптимизации карточек и грамотной рекламной стратегии',
              ),
              _CaseCard(
                title: 'Косметика — Ozon / WB',
                metric: '\$1M оборот за 1 год',
                desc: 'Российский производитель косметики успешно вышел на рынок через Ozon и Wildberries',
              ),
              _CaseCard(
                title: 'Электроника — Я.Маркет',
                metric: '+50–60% конверсия',
                desc: 'Интернет-магазин электроники увеличил конверсию после внедрения рекомендаций по работе с отзывами',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CaseCard extends StatelessWidget {
  final String title;
  final String metric;
  final String desc;
  const _CaseCard({required this.title, required this.metric, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 380,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.customOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(color: Colors.grey.customOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  const Color(0xFF0EA5E9),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.rocket_launch_rounded, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            metric,
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            desc,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: const Color(0xFF64748B),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}




class _ContactCtaSection extends StatelessWidget {
  const _ContactCtaSection();

  @override
  Widget build(BuildContext context) {
    final isMobile = R.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      child: _GlassCard(
        child: Padding(
          padding: const EdgeInsets.all(48),
          child: Column(
            children: [
              Text(
                'Готовы увеличить продажи и выйти на новые рынки?',
                style: GoogleFonts.inter(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF0F172A),

                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Бесплатная консультация с анализом потенциала вашего бизнеса',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  color: const Color(0xFF64748B),

                ),
              ),
              const SizedBox(height: 32),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: [
                  _PrimaryBtn(
                    label: 'Позвонить',
                    onTap: () => _launchTel('+998952537007'),
                    isLarge: true,
                  ),
                  _GhostBtn(
                    label: 'Написать на email',
                    onTap: () => _launchEmail('market.pro.academy2025@gmail.com'),
                    isLarge: true,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final isMobile = R.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 60,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF0F172A),
            Color(0xFF1E293B),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          if (!isMobile)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Logo(),
                      const SizedBox(height: 20),
                      Text(
                        'Ваш стратегический партнёр на маркетплейсах. Более 6 лет успешной работы в e-commerce с 300+ клиентами в России.',
                        style: GoogleFonts.inter(
                          color: Colors.white70,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 60),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _FooterColumn(
                        title: 'Услуги',
                        items: [
                          'Комплексное сопровождение',
                          'Наставничество (2 мес.)',
                          'Годовое наставничество (VIP)',
                        ],
                      ),
                      _FooterColumn(
                        title: 'Контакты',
                        items: [
                          '+998 (95) 253 70 07',
                          'market.pro.academy2025@gmail.com',
                          'Ташкент / Самарканд / Москва',
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: _Logo()),
                const SizedBox(height: 30),
                _FooterColumn(
                  title: 'Услуги',
                  items: [
                    'Комплексное сопровождение',
                    'Наставничество (2 мес.)',
                    'Годовое наставничество (VIP)',
                  ],
                ),
                const SizedBox(height: 30),
                _FooterColumn(
                  title: 'Контакты',
                  items: [
                    '+998 (95) 253 70 07',
                    'market.pro.academy2025@gmail.com',
                    'Ташкент / Самарканд / Москва',
                  ],
                ),
              ],
            ),
          const SizedBox(height: 40),
          const Divider(color: Colors.white24),
          const SizedBox(height: 20),
          Text(
            '© 2024 Market Pro Academy. Все права защищены.',
            style: GoogleFonts.inter(
              color: Colors.white54,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterColumn extends StatelessWidget {
  final String title;
  final List<String> items;

  const _FooterColumn({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              item,
              style: GoogleFonts.inter(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ),
      ],
    );
  }
}

// Enhanced Primary Button with better styling
class _PrimaryBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isLarge;
  final bool inverted;

  const _PrimaryBtn({
    required this.label,
    required this.onTap,
    this.isLarge = false,
    this.inverted = false,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isLarge ? 32 : 24,
            vertical: isLarge ? 16 : 12,
          ),
          decoration: BoxDecoration(
            gradient: inverted
                ? null
                : LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                const Color(0xFF0EA5E9),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            color: inverted ? Colors.white : null,
            borderRadius: BorderRadius.circular(12),
            boxShadow: inverted
                ? null
                : [
              BoxShadow(
                color: Theme.of(context).colorScheme.primary.customOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: isLarge ? 16 : 14,
              fontWeight: FontWeight.w600,
              color: inverted ? Theme.of(context).colorScheme.primary : Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

// Enhanced Ghost Button
class _GhostBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isLarge;

  const _GhostBtn({
    required this.label,
    required this.onTap,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isLarge ? 32 : 24,
            vertical: isLarge ? 16 : 12,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Theme.of(context).colorScheme.primary,
              width: 2,
            ),
          ),
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: isLarge ? 16 : 14,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}

// Enhanced Hero Section with PDF content
class _DesktopHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SuperTitle(text: 'Ваш стратегический партнёр на маркетплейсах'),
              const SizedBox(height: 20),
              Text(
                'Более 6 лет успешной работы в e-commerce. 300+ клиентов в России. Гарантируем выход в ТОП продаж за 2 месяца. Команда из 50 экспертов в Узбекистане и России.',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  height: 1.6,
                  color: const Color(0xFF64748B),
                ),
              ),
              const SizedBox(height: 30),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _PrimaryBtn(
                    label: 'Получить консультацию',
                    onTap: () => _launchTel('+998952537007'),
                    isLarge: true,
                  ),
                  _GhostBtn(
                    label: 'Скачать КП (PDF)',
                    onTap: () => _launchEmail('market.pro.academy2025@gmail.com'),
                    isLarge: true,
                  ),
                ],
              ),
              const SizedBox(height: 40),
              // Trust badges from PDF
              Row(
                children: [
                  _TrustBadge(icon: Icons.verified_user, text: '6+ лет опыта'),
                  const SizedBox(width: 20),
                  _TrustBadge(icon: Icons.people, text: '300+ клиентов'),
                  const SizedBox(width: 20),
                  _TrustBadge(icon: Icons.location_city, text: '3 офиса'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 60),
        Expanded(
          child: _HeroMetrics(),
        ),
      ],
    );
  }
}

class _TrustBadge extends StatelessWidget {
  final IconData icon;
  final String text;

  const _TrustBadge({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary, size: 20),
        const SizedBox(width: 8),
        Text(
          text,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF64748B),
          ),
        ),
      ],
    );
  }
}

// Enhanced Services Section with PDF content
class _ServicesSection extends StatelessWidget {
  const _ServicesSection();

  @override
  Widget build(BuildContext context) {
    final isMobile = R.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFF8FAFC),
            const Color(0xFFF1F5F9),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle(
            title: 'Полное сопровождение «под ключ»',
            subtitle: 'От создания магазина до аналитики и рекламы на Wildberries, Ozon, Яндекс.Маркет, Uzum. Быстрый вывод в ТОП за 15 дней.',
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: const [
              _ServiceCard(
                icon: Icons.store_rounded,
                title: 'Создание и настройка магазина',
                desc: 'Регистрация, структура, оформление профиля на всех маркетплейсах. Оптимальная настройка аккаунтов.',
                features: ['Все маркетплейсы', 'Полная настройка', 'Оптимизация'],
              ),
              _ServiceCard(
                icon: Icons.photo_library_rounded,
                title: 'Оптимизация карточек товаров',
                desc: 'SEO-оптимизация, качественные фото, продающие описания для максимальной конверсии.',
                features: ['SEO-оптимизация', 'Фото/контент', 'Высокая конверсия'],
              ),
              _ServiceCard(
                icon: Icons.analytics_rounded,
                title: 'Глубокая аналитика продаж',
                desc: 'ABC/XYZ анализ, конверсия, юнит-экономика, регулярная отчётность и корректировка стратегии.',
                features: ['ABC/XYZ анализ', 'Регулярная отчётность', 'Корректировка'],
              ),
              _ServiceCard(
                icon: Icons.shopping_cart_rounded,
                title: 'Подбор товара и аналитика ниши',
                desc: 'Анализ ниши, подбор товара под бюджет, проверка поставщиков, формирование тестовой партии.',
                features: ['Анализ ниши', 'Подбор товара', 'Проверка поставщиков'],
              ),
              _ServiceCard(
                icon: Icons.local_shipping_rounded,
                title: 'Закуп товара и логистика',
                desc: 'Полный цикл закупок, логистика, сертификация, документооборот и сопровождение поставок.',
                features: ['Полный цикл', 'Логистика', 'Сертификация'],
              ),
              _ServiceCard(
                icon: Icons.campaign_rounded,
                title: 'Реклама и продвижение',
                desc: 'Запуск кампаний, тестирование стратегий, масштабирование эффективных рекламных инструментов.',
                features: ['Запуск кампаний', 'Тестирование', 'Масштабирование'],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  final List<String> features;

  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.desc,
    required this.features,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 380,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.customOpacity(0.08),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(color: Colors.grey.customOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  const Color(0xFF0EA5E9),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            desc,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: const Color(0xFF64748B),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: features.map((feature) => _FeatureChip(text: feature)).toList(),
          ),
        ],
      ),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final String text;

  const _FeatureChip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.customOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

// Enhanced Packages Section with exact pricing from PDF
class _PackagesSection extends StatelessWidget {
  const _PackagesSection();

  @override
  Widget build(BuildContext context) {
    final isMobile = R.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 80,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF0F172A),
            const Color(0xFF1E293B),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Тарифы и форматы работы',
            style: GoogleFonts.inter(
              fontSize: 36,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Прозрачно и по результату. Гарантия выхода в ТОП за 2 месяца',
            style: GoogleFonts.inter(
              fontSize: 18,
              color: Colors.white70,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: const [
              _PriceCard(
                title: 'Комплексное сопровождение',
                subtitle: 'Долгосрочная работа по договору',
                price: '1000 USD/мес + 2% KPI',
                originalPrice: null,
                bullets: [
                  'Создание и настройка магазина на маркетплейсе',
                  'Аналитика конкурентов и расчёт юнит-экономики',
                  'Создание карточек товара с SEO-оптимизацией',
                  'Разработка и реализация плана продвижения',
                  'Анализ и оптимизация продаж (ABC/XYZ анализ)',
                  'Финансовая аналитика и регулярная отчётность',
                  'Взаимодействие с техподдержкой площадки',
                  'Оптимизация поставок и отгрузок',
                ],
                highlight: false,
              ),
              _PriceCard(
                title: 'Наставничество',
                subtitle: 'Интенсивная программа на 2 месяца',
                price: '3000 USD',
                originalPrice: null,
                bullets: [
                  'Личные сессии с наставником',
                  'План продвижения и контроль KPI',
                  'Аудит и корректировки в реальном времени',
                  'Обучение вашей команды',
                  'Персональное сопровождение',
                  'Стратегия масштабирования',
                  'Оптимизация бизнес-процессов',
                  'Поддержка после завершения',
                ],
                highlight: true,
              ),
              _PriceCard(
                title: 'Годовое наставничество (VIP)',
                subtitle: 'Премиум сопровождение от CEO',
                price: '10 000 USD',
                originalPrice: '18 000 USD',
                bullets: [
                  'Наставник - Генеральный директор',
                  'Стратегия на 12 месяцев с CEO',
                  'Ежемесячные стратегические сессии',
                  'Постоянный контроль ключевых показателей',
                  'Персональное сопровождение на каждом этапе',
                  'Обучение и укрепление вашей команды',
                  'Система управления бизнесом под вас',
                  'Приоритетная поддержка 24/7',
                ],
                highlight: false,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PriceCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;
  final String? originalPrice;
  final List<String> bullets;
  final bool highlight;

  const _PriceCard({
    required this.title,
    required this.subtitle,
    required this.price,
    this.originalPrice,
    required this.bullets,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final bg = highlight
        ? Theme.of(context).colorScheme.primary
        : Colors.white.customOpacity(0.05);
    final fg = highlight ? Colors.white : Colors.white;
    final sub = highlight ? Colors.white70 : Colors.white60;

    return Container(
      width: 380,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.customOpacity(highlight ? 0.3 : 0.2),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
        border: highlight
            ? Border.all(color: Colors.white.customOpacity(0.3))
            : Border.all(color: Colors.white.customOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (highlight)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.customOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'РЕКОМЕНДУЕМ',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          if (highlight) const SizedBox(height: 16),

          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: fg,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: sub,
            ),
          ),
          const SizedBox(height: 20),

          if (originalPrice != null)
            Row(
              children: [
                Text(
                  originalPrice!,
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    color: Colors.red,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    'Экономия ${(int.parse(originalPrice!.replaceAll(RegExp(r'[^0-9]'), '')) - int.parse(price.replaceAll(RegExp(r'[^0-9]'), '')))} USD',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

          Text(
            price,
            style: GoogleFonts.inter(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: fg,
            ),
          ),
          const SizedBox(height: 24),

          for (final bullet in bullets) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  size: 20,
                  color: highlight ? Colors.white : Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    bullet,
                    style: GoogleFonts.inter(
                      color: sub,
                      height: 1.5,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],

          const SizedBox(height: 24),
          _PrimaryBtn(
            label: 'Оставить заявку',
            onTap: () => _launchEmail('market.pro.academy2025@gmail.com'),
            inverted: !highlight,
            isLarge: true,
          ),
        ],
      ),
    );
  }
}

// Utility functions for launching external apps
void _launchTel(String phone) async {
  final url = 'tel:$phone';
  if (await canLaunchUrl(Uri.parse(url))) {
    await launchUrl(Uri.parse(url));
  }
}

void _launchEmail(String email) async {
  final url = 'mailto:$email';
  if (await canLaunchUrl(Uri.parse(url))) {
    await launchUrl(Uri.parse(url));
  }
}

// Add this import at the top of the file
