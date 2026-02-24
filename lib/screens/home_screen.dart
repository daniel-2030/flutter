import 'package:flutter/material.dart';
import '../main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  int _selectedTab = 0;
  int _selectedSport = 0;
  late final AnimationController _animCtrl;
  late final Animation<double> _fade;

  final List<_SportCategory> _sports = const [
    _SportCategory(
      label: 'Fútbol',
      icon: Icons.sports_soccer_rounded,
      color: Color(0xFF4CAF50),
      courts: ['Cancha A', 'Cancha B', 'Cancha C'],
    ),
    _SportCategory(
      label: 'Tenis',
      icon: Icons.sports_tennis_rounded,
      color: Color(0xFFFFD600),
      courts: ['Pista 1', 'Pista 2'],
    ),
    _SportCategory(
      label: 'Básquetbol',
      icon: Icons.sports_basketball_rounded,
      color: Color(0xFF00C853),
      courts: ['Cancha Norte', 'Cancha Sur'],
    ),
  ];

  final List<_Booking> _upcoming = const [
    _Booking(
        sport: 'Fútbol',
        court: 'Cancha B',
        date: 'Hoy',
        time: '18:00 - 19:30',
        icon: Icons.sports_soccer_rounded,
        color: Color(0xFF4CAF50)),
    _Booking(
        sport: 'Tenis',
        court: 'Pista 1',
        date: 'Mañana',
        time: '10:00 - 11:00',
        icon: Icons.sports_tennis_rounded,
        color: Color(0xFFFFD600)),
  ];

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _fade = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: FadeTransition(
        opacity: _fade,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── TOP BAR
                _buildTopBar(),

                // ── HERO BANNER
                _buildHeroBanner(),

                const SizedBox(height: 28),

                // ── STATS ROW
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _buildStatsRow(),
                ),
                const SizedBox(height: 28),

                // ── SECCIÓN DEPORTES
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _SectionHeader(
                    title: 'RESERVAR CANCHA',
                    action: 'Ver todo',
                    onAction: () {},
                  ),
                ),
                const SizedBox(height: 14),
                _buildSportSelector(),
                const SizedBox(height: 16),
                _buildCourtGrid(),

                const SizedBox(height: 28),

                // ── PRÓXIMAS RESERVAS
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _SectionHeader(
                    title: 'MIS RESERVAS',
                    action: 'Todas',
                    onAction: () {},
                  ),
                ),
                const SizedBox(height: 14),
                _buildUpcomingBookings(),
                const SizedBox(height: 90),
              ],
            ),
          ),
        ),
      ),

      // ── BOTTOM NAV
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ─── TOP BAR ──────────────────────────────────────────────────────────────
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '¡Hola, Jugador! 👋',
                style: TextStyle(
                    color: AppColors.muted,
                    fontSize: 13,
                    fontWeight: FontWeight.w500),
              ),
              const Text(
                'GOSPORT',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3,
                  height: 1.1,
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(Icons.notifications_outlined,
                color: Colors.white70, size: 22),
          ),
          const SizedBox(width: 10),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.accent, AppColors.accentSoft],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.person_rounded,
                color: Colors.white, size: 24),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  backgroundColor: AppColors.card,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(color: AppColors.border),
                  ),
                  title: const Text(
                    'Cerrar sesión',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                    ),
                  ),
                  content: Text(
                    '¿Estás seguro que quieres salir?',
                    style: TextStyle(color: AppColors.muted, fontSize: 14),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: Text('Cancelar',
                          style: TextStyle(color: AppColors.muted)),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(ctx);
                        Navigator.pushNamedAndRemoveUntil(
                            context, '/', (route) => false);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF00C853), Color(0xFF00E676)],
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'Salir',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.withOpacity(0.3)),
              ),
              child: const Icon(Icons.logout_rounded,
                  color: Colors.redAccent, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  // ─── HERO BANNER ──────────────────────────────────────────────────────────
  Widget _buildHeroBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      height: 175,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A0A2E), Color(0xFF0D1A30)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
        children: [
          // Glow decorativo
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent.withOpacity(0.12),
              ),
            ),
          ),
          // Líneas de cancha decorativas
          CustomPaint(
            size: const Size(double.infinity, 170),
            painter: _BannerPatternPainter(),
          ),
          // Contenido
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                        color: AppColors.accent.withOpacity(0.4), width: 1),
                  ),
                  child: const Text(
                    '🔥  OFERTA HOY',
                    style: TextStyle(
                      color: AppColors.accentSoft,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  '30% OFF en\nreservas nocturnas',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    height: 1.2,
                    letterSpacing: 0.3,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.accent, AppColors.accentSoft],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'RESERVAR AHORA  →',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Ícono flotante derecha
          Positioned(
            right: 20,
            bottom: 20,
            child: Icon(
              Icons.sports_soccer_rounded,
              size: 70,
              color: Colors.white.withOpacity(0.06),
            ),
          ),
        ],
      ),
      ),
    );
  }

  // ─── STATS ROW ────────────────────────────────────────────────────────────
  Widget _buildStatsRow() {
    return Row(
      children: [
        _StatCard(value: '12', label: 'Reservas', icon: Icons.calendar_month_rounded),
        const SizedBox(width: 12),
        _StatCard(value: '3', label: 'Deportes', icon: Icons.emoji_events_rounded, color: AppColors.gold),
        const SizedBox(width: 12),
        _StatCard(value: '48h', label: 'Jugadas', icon: Icons.timer_rounded, color: const Color(0xFF4CAF50)),
      ],
    );
  }

  // ─── SPORT SELECTOR ───────────────────────────────────────────────────────
  Widget _buildSportSelector() {
    return SizedBox(
      height: 46,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _sports.length,
        itemBuilder: (ctx, i) {
          final s = _sports[i];
          final selected = _selectedSport == i;
          return Padding(
            padding: EdgeInsets.only(right: i < _sports.length - 1 ? 10 : 0),
            child: GestureDetector(
              onTap: () => setState(() => _selectedSport = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color:
                      selected ? s.color.withOpacity(0.15) : AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: selected ? s.color : AppColors.border,
                    width: selected ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(s.icon,
                        color: selected ? s.color : AppColors.muted, size: 18),
                    const SizedBox(width: 7),
                    Text(
                      s.label,
                      style: TextStyle(
                        color: selected ? s.color : AppColors.muted,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ─── COURT GRID ───────────────────────────────────────────────────────────
  Widget _buildCourtGrid() {
    final sport = _sports[_selectedSport];
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: sport.courts.length,
        itemBuilder: (ctx, i) {
          return Container(
            width: 160,
            margin: EdgeInsets.only(right: i < sport.courts.length - 1 ? 12 : 0),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Stack(
              children: [
                // Glow
                Positioned(
                  top: -10,
                  right: -10,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: sport.color.withOpacity(0.1),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(sport.icon, color: sport.color, size: 28),
                      const Spacer(),
                      Text(
                        sport.courts[i],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFF4CAF50),
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Text(
                            'Disponible',
                            style: TextStyle(
                                color: Color(0xFF4CAF50),
                                fontSize: 10,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ─── UPCOMING BOOKINGS ────────────────────────────────────────────────────
  Widget _buildUpcomingBookings() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: _upcoming
            .map((b) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _BookingCard(booking: b),
                ))
            .toList(),
      ),
    );
  }

  // ─── BOTTOM NAV ──────────────────────────────────────────────────────────
  Widget _buildBottomNav() {
    final items = [
      [Icons.home_rounded, 'Inicio'],
      [Icons.search_rounded, 'Buscar'],
      [Icons.calendar_today_rounded, 'Reservas'],
      [Icons.person_rounded, 'Perfil'],
    ];
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Row(
        children: List.generate(items.length, (i) {
          final item = items[i];
          final selected = _selectedTab == i;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedTab = i),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.accent.withOpacity(0.15)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      item[0] as IconData,
                      color: selected ? AppColors.accent : AppColors.muted,
                      size: 22,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item[1] as String,
                    style: TextStyle(
                      color: selected ? AppColors.accent : AppColors.muted,
                      fontSize: 10,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ─── DATA CLASSES ────────────────────────────────────────────────────────────

class _SportCategory {
  final String label;
  final IconData icon;
  final Color color;
  final List<String> courts;

  const _SportCategory(
      {required this.label,
      required this.icon,
      required this.color,
      required this.courts});
}

class _Booking {
  final String sport, court, date, time;
  final IconData icon;
  final Color color;

  const _Booking({
    required this.sport,
    required this.court,
    required this.date,
    required this.time,
    required this.icon,
    required this.color,
  });
}

// ─── COMPONENTS ──────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title, action;
  final VoidCallback onAction;

  const _SectionHeader(
      {required this.title, required this.action, required this.onAction});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 16,
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: onAction,
          child: Text(
            action,
            style: const TextStyle(
                color: AppColors.accent,
                fontSize: 12,
                fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value, label;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.value,
    required this.label,
    required this.icon,
    this.color = AppColors.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w900,
                height: 1,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style:
                  const TextStyle(color: AppColors.muted, fontSize: 10, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  final _Booking booking;
  const _BookingCard({required this.booking});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: booking.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
              border:
                  Border.all(color: booking.color.withOpacity(0.3), width: 1),
            ),
            child: Icon(booking.icon, color: booking.color, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${booking.sport} · ${booking.court}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.calendar_today_rounded,
                        color: AppColors.muted, size: 12),
                    const SizedBox(width: 4),
                    Text(
                      '${booking.date}  ·  ${booking.time}',
                      style: const TextStyle(
                          color: AppColors.muted, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF4CAF50).withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                  color: const Color(0xFF4CAF50).withOpacity(0.3), width: 1),
            ),
            child: const Text(
              'Activa',
              style: TextStyle(
                color: Color(0xFF4CAF50),
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── PAINTERS ────────────────────────────────────────────────────────────────

class _BannerPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.025)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    for (double x = 0; x < size.width + 40; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x - 40, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}