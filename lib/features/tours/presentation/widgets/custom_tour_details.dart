import 'package:flutter/material.dart';
import '../../../../generated/l10n.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';

class CustomTourDetails extends StatefulWidget {
  final String title;
  final String body;
  final IconData icon;

  const CustomTourDetails({
    super.key,
    required this.title,
    required this.body,
    required this.icon,
  });

  @override
  State<CustomTourDetails> createState() => _CustomTourDetailsState();
}

class _CustomTourDetailsState extends State<CustomTourDetails> {
  bool _isExpanded = false;
  bool _showToggle = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkTextOverflow());
  }

  void _checkTextOverflow() {
    final span = TextSpan(
      text: widget.body,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        fontSize: AppSizes.fontSizeSm,
        color: ColorRes.grey2,
      ),
    );

    final tp = TextPainter(
      text: span,
      maxLines: 5,
      textDirection: TextDirection.ltr,
    );

    tp.layout(maxWidth: AppSizes.textcontainerwidth);

    if (tp.didExceedMaxLines != _showToggle) {
      setState(() {
        _showToggle = tp.didExceedMaxLines;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: AppSizes.borderRadiusMd,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(AppSizes.padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// Title
          Text(
            widget.title,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: ColorRes.primary,
            ),
          ),

          SizedBox(height: AppSizes.spaceBtwTexts),

          /// Body text
          SizedBox(
            width: AppSizes.textcontainerwidth,
            child: Text(
              widget.body,
              maxLines: _isExpanded ? null : 5,
              overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: AppSizes.fontSizeSm,
                color: ColorRes.grey2,
              ),
            ),
          ),

          /// Read More / Read Less
          if (_showToggle)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
                child: Text(
                  _isExpanded ? S.current.readLess : S.current.readMore,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: ColorRes.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
