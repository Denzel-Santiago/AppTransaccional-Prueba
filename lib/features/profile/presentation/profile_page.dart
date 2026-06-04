import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(

      backgroundColor: colorScheme.surface,

      body: SafeArea(

        child: Center(

          child: Container(

            width: 320,

            padding: const EdgeInsets.all(20),

            margin: const EdgeInsets.all(20),

            decoration: BoxDecoration(

              color: colorScheme.surfaceContainerHighest,

              borderRadius: BorderRadius.circular(30),

              boxShadow: [

                BoxShadow(
                  color: colorScheme.shadow.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                )
              ],
            ),

            child: Column(

              mainAxisSize: MainAxisSize.min,

              children: [

                // FOTO
                const CircleAvatar(

                  radius: 50,

                  backgroundImage: AssetImage(
                    "assets/images/Profile.jpg",
                  ),
                ),

                const SizedBox(height: 20),

                // NOMBRE
                Text(

                  'Denzel Santiago',

                  style: textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),

                const SizedBox(height: 8),

                // DESCRIPCION
                Text(

                  'Gear y Spartan clase 4',

                  textAlign: TextAlign.center,

                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),

                const SizedBox(height: 4),

                // TAG
                Text(

                  'GAMER',

                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                // ESTADISTICAS
                Row(

                  mainAxisAlignment: MainAxisAlignment.spaceAround,

                  children: [

                    _buildStat(
                      context,
                      '78',
                      'Logros',
                    ),

                    _buildStat(
                      context,
                      '10',
                      'Victorias',
                    ),

                    _buildStat(
                      context,
                      '2',
                      'Perdidas',
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // BANNER
                buildBanner(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // =========================
  // STATS
  // =========================

  Widget _buildStat(

      BuildContext context,
      String number,
      String label,
      ) {

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(

      children: [

        Text(

          number,

          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.primary,
          ),
        ),

        const SizedBox(height: 4),

        Text(

          label,

          style: textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  // =========================
  // BANNER
  // =========================

  Widget buildBanner(BuildContext context) {

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Stack(

      clipBehavior: Clip.none,

      children: [

        // CARD PRINCIPAL
        Container(

          width: double.infinity,
          height: 100,

          decoration: BoxDecoration(

            borderRadius: BorderRadius.circular(20),

            gradient: LinearGradient(

              colors: [Color(0xFFB52CC6), Color(0xFF1E91D6)],

              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),

          child: Row(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              FlutterLogo(

                size: 40,

                textColor: colorScheme.onPrimary,

                style: FlutterLogoStyle.markOnly,
              ),

              const SizedBox(width: 12),

              Text(

                'ESPARTAN\nIV',

                style: textTheme.headlineSmall?.copyWith(

                  color: colorScheme.onPrimary,
                  fontWeight: FontWeight.bold,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),

        // BADGE
        Positioned(

          top: -15,
          right: -10,

          child: Container(

            width: 70,
            height: 70,

            decoration: BoxDecoration(

              color: Color (0xFFF44336),
              shape: BoxShape.circle,

              boxShadow: [

                BoxShadow(
                  color: colorScheme.shadow.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ],
            ),

            child: Column(

              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                Icon(
                  Icons.star,
                  color: Colors.yellow,
                  size: 18,
                ),

                const SizedBox(height: 2),

                Text(

                  'DESTACADO',

                  textAlign: TextAlign.center,

                  style: textTheme.labelSmall?.copyWith(

                    color: colorScheme.onTertiary,
                    fontWeight: FontWeight.bold,
                    fontSize: 7,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}