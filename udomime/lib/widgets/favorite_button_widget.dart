import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../consts/app_colors.dart';
import '../providers/favorites_provider.dart';

class FavoriteButtonWidget extends StatelessWidget {
  const FavoriteButtonWidget({super.key, required this.petId, this.size = 22});
  final String petId;
  final double size;

  @override
  Widget build(BuildContext context) => Selector<FavoritesProvider, bool>(
        selector: (_, provider) => provider.isFavorite(petId),
        builder: (context, favorite, _) => Container(
          decoration: BoxDecoration(
            color: favorite ? AppColors.orangeAccent : AppColors.cardWhite,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.ink, width: 2.2),
            boxShadow: const [
              BoxShadow(
                color: AppColors.ink,
                offset: Offset(2.5, 2.5),
                blurRadius: 0,
              ),
            ],
          ),
          child: IconButton(
            tooltip: favorite ? 'Ukloni iz omiljenih' : 'Sačuvaj u omiljene',
            onPressed: () =>
                context.read<FavoritesProvider>().toggleFavorite(petId),
            icon: Icon(
              favorite ? Icons.favorite : Icons.favorite_border,
              size: size,
              color: favorite ? AppColors.cardWhite : AppColors.ink,
            ),
          ),
        ),
      );
}
