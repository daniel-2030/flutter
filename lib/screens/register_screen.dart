import 'package:flutter/material.dart';
import '../main.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with SingleTickerProviderStateMixin {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _loading = false;
  int? _selectedSport; // 0=Fútbol, 1=Tenis, 2=Básquetbol

  late final AnimationController _animCtrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  final List<Map<String, dynamic>> _sports = [
    {'label': 'Fútbol', 'icon': Icons.sports_soccer_rounded, 'color': const Color(0xFF4CAF50)},
    {'label': 'Tenis', 'icon': Icons.sports_tennis_rounded, 'color': AppColors.gold},
    {'label': 'Básquetbol', 'icon': Icons.sports_basketball_rounded, 'color': const Color.fromARGB(255, 5, 92, 206)},
  ];

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _fade = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutCubic));
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    _animCtrl.dispose();
    super.dispose();
  }

  void _handleRegister() async {
    if ([_nameCtrl, _emailCtrl, _passCtrl, _confirmCtrl]
        .any((c) => c.text.trim().isEmpty)) {
      _snack('Completa todos los campos', error: true);
      return;
    }
    if (_passCtrl.text != _confirmCtrl.text) {
      _snack('Las contraseñas no coinciden', error: true);
      return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1000));
    if (!mounted) return;
    setState(() => _loading = false);
    Navigator.pushReplacementNamed(context, '/home');
  }

  void _snack(String msg, {bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: error ? Colors.red[700] : AppColors.accent,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          // Decoración fondo
          _buildBgDecor(),

          SafeArea(
            child: FadeTransition(
              opacity: _fade,
              child: SlideTransition(
                position: _slide,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 16),

                      // ── Botón volver estilizado
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(12),
                                border:
                                    Border.all(color: AppColors.border),
                              ),
                              child: const Icon(Icons.arrow_back_ios_new_rounded,
                                  color: Colors.white70, size: 18),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),

                      // ── Encabezado
                      Row(
                        children: [
                          Container(
                            width: 6,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppColors.accent,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'CREAR CUENTA',
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  letterSpacing: 2,
                                  height: 1,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Únete a la comunidad GoSport',
                                style: TextStyle(
                                    color: AppColors.muted, fontSize: 13),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),

                      // ── Sport selector
                      const Text(
                        'TU DEPORTE FAVORITO',
                        style: TextStyle(
                          color: AppColors.muted,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: List.generate(_sports.length, (i) {
                          final s = _sports[i];
                          final selected = _selectedSport == i;
                          final col = s['color'] as Color;
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                  right: i < _sports.length - 1 ? 10 : 0),
                              child: GestureDetector(
                                onTap: () =>
                                    setState(() => _selectedSport = i),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14),
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? col.withOpacity(0.15)
                                        : AppColors.surface,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: selected
                                          ? col
                                          : AppColors.border,
                                      width: selected ? 1.5 : 1,
                                    ),
                                    boxShadow: selected
                                        ? [
                                            BoxShadow(
                                              color: col.withOpacity(0.25),
                                              blurRadius: 16,
                                              spreadRadius: 1,
                                            )
                                          ]
                                        : [],
                                  ),
                                  child: Column(
                                    children: [
                                      Icon(s['icon'] as IconData,
                                          color:
                                              selected ? col : AppColors.muted,
                                          size: 26),
                                      const SizedBox(height: 6),
                                      Text(
                                        s['label'] as String,
                                        style: TextStyle(
                                          color: selected
                                              ? col
                                              : AppColors.muted,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 28),

                      // ── Campos
                      const _FieldLabel(label: 'NOMBRE COMPLETO'),
                      const SizedBox(height: 8),
                      _RegField(
                          ctrl: _nameCtrl,
                          hint: 'ej. Carlos García',
                          icon: Icons.person_outline_rounded),
                      const SizedBox(height: 18),

                      const _FieldLabel(label: 'CORREO ELECTRÓNICO'),
                      const SizedBox(height: 8),
                      _RegField(
                          ctrl: _emailCtrl,
                          hint: 'correo@ejemplo.com',
                          icon: Icons.alternate_email_rounded,
                          type: TextInputType.emailAddress),
                      const SizedBox(height: 18),

                      const _FieldLabel(label: 'CONTRASEÑA'),
                      const SizedBox(height: 8),
                      _RegField(
                        ctrl: _passCtrl,
                        hint: 'Mínimo 8 caracteres',
                        icon: Icons.lock_outline_rounded,
                        obscure: _obscurePass,
                        suffix: _eyeBtn(
                            _obscurePass,
                            () => setState(
                                () => _obscurePass = !_obscurePass)),
                      ),
                      const SizedBox(height: 18),

                      const _FieldLabel(label: 'CONFIRMAR CONTRASEÑA'),
                      const SizedBox(height: 8),
                      _RegField(
                        ctrl: _confirmCtrl,
                        hint: 'Repite tu contraseña',
                        icon: Icons.lock_outline_rounded,
                        obscure: _obscureConfirm,
                        suffix: _eyeBtn(
                            _obscureConfirm,
                            () => setState(
                                () => _obscureConfirm = !_obscureConfirm)),
                      ),
                      const SizedBox(height: 32),

                      // ── Botón registro
                      _RegisterButton(
                          loading: _loading, onTap: _handleRegister),
                      const SizedBox(height: 20),

                      // ── Términos
                      Text(
                        'Al registrarte aceptas nuestros Términos de Servicio y Política de Privacidad.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: AppColors.muted.withOpacity(0.6),
                            fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _eyeBtn(bool obscure, VoidCallback onTap) => IconButton(
        icon: Icon(
          obscure
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
          color: AppColors.muted,
          size: 20,
        ),
        onPressed: onTap,
      );

  Widget _buildBgDecor() {
    return Stack(children: [
      Positioned(
          top: -60, left: -60,
          child: Container(
              width: 200, height: 200,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.accent.withOpacity(0.07)))),
      Positioned(
          bottom: 0, right: -80,
          child: Container(
              width: 260, height: 260,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF3F51B5).withOpacity(0.06)))),
    ]);
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.muted,
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: 2,
      ),
    );
  }
}

class _RegField extends StatelessWidget {
  final TextEditingController ctrl;
  final String hint;
  final IconData icon;
  final TextInputType type;
  final bool obscure;
  final Widget? suffix;

  const _RegField({
    required this.ctrl,
    required this.hint,
    required this.icon,
    this.type = TextInputType.text,
    this.obscure = false,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: TextField(
        controller: ctrl,
        keyboardType: type,
        obscureText: obscure,
        style: const TextStyle(
            color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle:
              TextStyle(color: AppColors.muted.withOpacity(0.5), fontSize: 14),
          prefixIcon: Icon(icon, color: AppColors.accent, size: 20),
          suffixIcon: suffix,
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        ),
      ),
    );
  }
}

class _RegisterButton extends StatelessWidget {
  final bool loading;
  final VoidCallback onTap;
  const _RegisterButton({required this.loading, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: loading ? null : onTap,
      child: Container(
        height: 58,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF00C853), Color(0xFF00E676)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withOpacity(0.4),
              blurRadius: 22,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Center(
          child: loading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2.5))
              : const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.rocket_launch_rounded,
                        color: Colors.white, size: 20),
                    SizedBox(width: 10),
                    Text(
                      'CREAR MI CUENTA',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
