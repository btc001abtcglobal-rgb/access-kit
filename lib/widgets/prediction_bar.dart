import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PredictionBar extends StatelessWidget {
  final List<String> predictions;
  final Function(String) onPredictionSelected;
  final Map<String, dynamic> currentTheme;
  final Color textColor;

  const PredictionBar({
    Key? key,
    required this.predictions,
    required this.onPredictionSelected,
    required this.currentTheme,
    required this.textColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(6),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: currentTheme['gradient']),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.auto_awesome_rounded,
                size: 14,
                color: Colors.white,
              ),
            ),
            SizedBox(width: 8),
            Text(
              'Smart Suggestions',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: textColor,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        Container(
          height: 44,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: BouncingScrollPhysics(),
            itemCount: predictions.length,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.only(right: 10),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => onPredictionSelected(predictions[index]),
                    borderRadius: BorderRadius.circular(22),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            currentTheme['primary'].withOpacity(0.1),
                            currentTheme['secondary'].withOpacity(0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: currentTheme['primary'].withOpacity(0.3),
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          Text(
                            predictions[index],
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: currentTheme['primary'],
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 14,
                            color: currentTheme['primary'],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
