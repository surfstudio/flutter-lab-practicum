import 'package:surf_mad_teacher_training/assets/images/app_svg_icons.dart';
import 'package:surf_mad_teacher_training/feature/common/domain/entities/place_type.dart';
import 'package:surf_mad_teacher_training/l10n/generated/app_localizations.dart';

extension PlaceTypeExtension on PlaceType {
  String get icon {
    switch (this) {
      case PlaceType.museum:
        return AppSvgIcons.icMuseum;
      case PlaceType.park:
        return AppSvgIcons.icPark;
      case PlaceType.cafe:
        return AppSvgIcons.icCafe;
      case PlaceType.restaurant:
        return AppSvgIcons.icRestaurant;
      case PlaceType.hotel:
        return AppSvgIcons.icHotel;
      case PlaceType.temple:
        return AppSvgIcons.icTemple;
      case PlaceType.monument:
        return AppSvgIcons.icMonument;
      case PlaceType.theatre:
        return AppSvgIcons.icTheatre;
      case _:
        return AppSvgIcons.icOther;
    }
  }

  String label(AppLocalizations l10n) {
    switch (this) {
      case PlaceType.museum:
        return l10n.placeTypeMuseum;
      case PlaceType.park:
        return l10n.placeTypePark;
      case PlaceType.cafe:
        return l10n.placeTypeCafe;
      case PlaceType.restaurant:
        return l10n.placeTypeRestaurant;
      case PlaceType.hotel:
        return l10n.placeTypeHotel;
      case PlaceType.temple:
        return l10n.placeTypeTemplate;
      case PlaceType.monument:
        return l10n.placeTypeMonument;
      case PlaceType.theatre:
        return l10n.placeTypeTheatre;
      case _:
        return l10n.placeTypeOther;
    }
  }
}
