import 'package:flutter/cupertino.dart';
import '../../../../core/theme/cupertino_colors.dart';
import '../../../../core/theme/cupertino_spacing.dart';
import '../../data/models/flashcard_model.dart';

class FlashcardWidget extends StatelessWidget {
  final FlashcardModel card;
  final bool isFlipped;
  final VoidCallback onTap;

  const FlashcardWidget({
    super.key,
    required this.card,
    required this.isFlipped,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (Widget child, Animation<double> animation) {
          final rotate = Tween(begin: 0.0, end: 1.0).animate(animation);
          return AnimatedBuilder(
            animation: rotate,
            child: child,
            builder: (context, child) {
              final angle = rotate.value * 3.14159;
              final transform = Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(angle);
              return Transform(
                transform: transform,
                alignment: Alignment.center,
                child: child,
              );
            },
          );
        },
        child: isFlipped
            ? _buildCardFace(
                context,
                card.back,
                card.romaji,
                CupertinoAppColors.secondaryPink,
                'back',
              )
            : _buildCardFace(
                context,
                card.front,
                null,
                CupertinoAppColors.primaryPurple,
                'front',
              ),
      ),
    );
  }

  Widget _buildCardFace(
    BuildContext context,
    String mainText,
    String? subtitle,
    Color accentColor,
    String key,
  ) {
    return Container(
      key: ValueKey(key),
      constraints: const BoxConstraints(
        maxWidth: 400,
        maxHeight: 500,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            accentColor,
            accentColor.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: CupertinoAppSpacing.borderRadiusLarge,
        boxShadow: [
          BoxShadow(
            color: accentColor.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: CupertinoAppSpacing.paddingAllXL,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Hint Text
              Text(
                isFlipped ? 'हिंदी अर्थ' : 'जापानी',
                style: CupertinoTheme.of(context).textTheme.tabLabelTextStyle.copyWith(
                      color: CupertinoColors.white.withOpacity(0.7),
                    ),
              ),
              const SizedBox(height: 24),

              // Main Text
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    mainText,
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                      color: CupertinoColors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              if (subtitle != null) ...[
                const SizedBox(height: 16),
                Text(
                  'Romaji: $subtitle',
                  style: CupertinoTheme.of(context).textTheme.actionTextStyle.copyWith(
                        color: CupertinoColors.white.withOpacity(0.7),
                      ),
                ),
              ],

              const SizedBox(height: 32),

              // Tap to flip hint
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.hand_point_left,
                    color: CupertinoColors.white.withOpacity(0.7),
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    isFlipped
                        ? 'जापानी देखने के लिए टैप करें'
                        : 'हिंदी देखने के लिए टैप करें',
                    style: CupertinoTheme.of(context).textTheme.tabLabelTextStyle.copyWith(
                          color: CupertinoColors.white.withOpacity(0.7),
                        ),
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

