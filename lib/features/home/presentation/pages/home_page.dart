import 'package:feature_real_estate_app/core/utils/gradients.dart';
import 'package:feature_real_estate_app/features/home/data/repository/house_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import '../../data/models/house_model.dart';
import '../controllers/home_controller.dart';
import '../../../menu/presentation/pages/menu_page.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/theme/text_theme.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final HomeController controller = Get.put(HomeController(HouseRepository()));

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.textTheme;
    return _buildHomeContent(context, textTheme);
  }

  Widget _buildHomeContent(BuildContext context, TextTheme textTheme) {
    return ZoomDrawer(
        angle: 0,
        mainScreenScale: 0.1,
        borderRadius: 40,
        menuScreen: const MenuScreenPage(),
        menuBackgroundColor: Colors.blue,
        mainScreen: Scaffold(
          body: SafeArea(
            child: Padding(
              padding: ResponsiveHelper.getAdaptivePadding(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _locationHeader(context, textTheme),
                  SizedBox(
                      height: ResponsiveHelper.getAdaptiveSpacing(context, 12)),
                  _searchBar(context),
                  SizedBox(
                      height: ResponsiveHelper.getAdaptiveSpacing(context, 12)),
                  _categorySelector(context, textTheme),
                  SizedBox(
                      height: ResponsiveHelper.getAdaptiveSpacing(context, 12)),
                  _sectionTitle(context, 'Near from you', textTheme),
                  SizedBox(
                      height: ResponsiveHelper.getAdaptiveSpacing(context, 8)),
                  Obx(() =>
                      _nearList(context, controller.housesNearYou, textTheme)),
                  SizedBox(
                      height: ResponsiveHelper.getAdaptiveSpacing(context, 12)),
                  _sectionTitle(context, 'Best for you', textTheme),
                  SizedBox(
                      height: ResponsiveHelper.getAdaptiveSpacing(context, 8)),
                  Expanded(
                      child: Obx(() => _bestList(
                          context, controller.bestForYou, textTheme))),
                ],
              ),
            ),
          ),
        ));
  }

  Widget _locationHeader(BuildContext context, TextTheme textTheme) {
    return Obx(() {
      final locations = controller.availableLocations;
      final selected = controller.selectedLocation.value;
      return Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Location',
                  style: textTheme.bodySmall!.copyWith(color: Colors.grey[600]),
                ),
                SizedBox(
                    height: ResponsiveHelper.getAdaptiveSpacing(context, 4)),
                DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selected,
                    isDense: true,
                    icon: const Icon(Icons.keyboard_arrow_down),
                    style: AppTextTheme.appBarTitle,
                    items: locations
                        .map((loc) => DropdownMenuItem(
                              value: loc,
                              child: Text(loc, style: AppTextTheme.appBarTitle),
                            ))
                        .toList(),
                    onChanged: (value) {
                      if (value != null) controller.changeLocation(value);
                    },
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: ResponsiveHelper.getAdaptiveSpacing(context, 8)),
          Container(
            padding: EdgeInsets.all(
                ResponsiveHelper.getAdaptiveSpacing(context, 10)),
            child: const Icon(Icons.notifications_none_outlined,
                color: Colors.black),
          ),
        ],
      );
    });
  }

  Widget _searchBar(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              fillColor: const Color(0xffF7F7F7),
              hintText: 'Search address, or near you',
              hintStyle: AppTextTheme.searchHint,
              prefixIcon: const Icon(
                Icons.search,
                color: Color(0xff838383),
              ),
            ),
          ),
        ),
        SizedBox(width: ResponsiveHelper.getAdaptiveSpacing(context, 8)),
        Container(
          decoration: BoxDecoration(
              gradient: GradientsHelper.iconGradients,
              borderRadius: BorderRadius.circular(
                  ResponsiveHelper.getAdaptiveSpacing(context, 10))),
          padding:
              EdgeInsets.all(ResponsiveHelper.getAdaptiveSpacing(context, 10)),
          child: const Icon(Icons.filter_list_rounded, color: Colors.white),
        )
      ],
    );
  }

  Widget _categorySelector(BuildContext context, TextTheme textTheme) {
    final categories = ['House', 'Apartment', 'Hotel', 'Villa', 'Cottage'];
    return Obx(() => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Padding(
            padding: EdgeInsets.symmetric(
                vertical: ResponsiveHelper.getAdaptiveSpacing(context, 16)),
            child: Row(
              children: categories.map((c) {
                final selected = controller.selectedCategory.value == c;
                return GestureDetector(
                  onTap: () => controller.changeCategory(c),
                  child: Container(
                    margin: EdgeInsets.only(
                        right:
                            ResponsiveHelper.getAdaptiveSpacing(context, 15)),
                    padding: EdgeInsets.symmetric(
                        vertical:
                            ResponsiveHelper.getAdaptiveSpacing(context, 10),
                        horizontal:
                            ResponsiveHelper.getAdaptiveSpacing(context, 16)),
                    decoration: BoxDecoration(
                      color: selected ? null : Color(0xffF7F7F7),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            spreadRadius: 0.5,
                            blurRadius: 4,
                            offset: Offset(0, 4))
                      ],
                      gradient: selected ? GradientsHelper.iconGradients : null,
                      borderRadius: BorderRadius.circular(
                          ResponsiveHelper.getAdaptiveSpacing(context, 10)),
                    ),
                    child: Text(
                      c,
                      style: (selected)
                          ? AppTextTheme.categoryText
                              .copyWith(color: Colors.white)
                          : AppTextTheme.categoryText,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ));
  }

  Widget _sectionTitle(BuildContext context, String t, TextTheme textTheme) =>
      Padding(
        padding: EdgeInsets.symmetric(
            vertical: ResponsiveHelper.getAdaptiveSpacing(context, 12)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(t, style: textTheme.titleMedium),
            Text('See more',
                style: textTheme.bodySmall!.copyWith(color: Colors.grey[600])),
          ],
        ),
      );

  Widget _nearList(
      BuildContext context, List<HouseModel> items, TextTheme textTheme) {
    return SizedBox(
      height: ResponsiveHelper.getAdaptiveHeight(context, 0.3),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, i) {
          final h = items[i];
          return GestureDetector(
            onTap: () => Get.toNamed('/detail', arguments: h),
            child: Container(
              width: ResponsiveHelper.getAdaptiveWidth(context, 0.5),
              margin: EdgeInsets.only(
                  right: ResponsiveHelper.getAdaptiveSpacing(context, 20)),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                    ResponsiveHelper.getAdaptiveSpacing(context, 20)),
                image: DecorationImage(
                    image: AssetImage(h.image), fit: BoxFit.cover),
              ),
              child: Stack(
                children: [
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(
                          ResponsiveHelper.getAdaptiveSpacing(context, 10)),
                      decoration: BoxDecoration(
                        gradient: GradientsHelper.listGradients,
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(
                                ResponsiveHelper.getAdaptiveSpacing(
                                    context, 20)),
                            bottomRight: Radius.circular(
                                ResponsiveHelper.getAdaptiveSpacing(
                                    context, 20))),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(
                            ResponsiveHelper.getAdaptiveSpacing(context, 8)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(h.title,
                                style: textTheme.titleMedium!
                                    .copyWith(color: Colors.white)),
                            SizedBox(
                                height: ResponsiveHelper.getAdaptiveSpacing(
                                    context, 4)),
                            Text(h.location,
                                style: textTheme.bodySmall!
                                    .copyWith(color: Colors.white70)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (h.distance != null)
                    Positioned(
                      top: ResponsiveHelper.getAdaptiveSpacing(context, 10),
                      right: ResponsiveHelper.getAdaptiveSpacing(context, 10),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical:
                                ResponsiveHelper.getAdaptiveSpacing(context, 6),
                            horizontal: ResponsiveHelper.getAdaptiveSpacing(
                                context, 8)),
                        decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.24),
                            borderRadius: BorderRadius.circular(
                                ResponsiveHelper.getAdaptiveSpacing(
                                    context, 20))),
                        child: Row(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              child: Icon(
                                Icons.location_on_outlined,
                                color: Colors.white,
                                size: ResponsiveHelper.getAdaptiveFontSize(
                                    context, 12),
                              ),
                            ),
                            Text(
                              h.distance!,
                              style: textTheme.bodySmall!.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _bestList(
      BuildContext context, List<HouseModel> items, TextTheme textTheme) {
    final itemHeight = ResponsiveHelper.getAdaptiveHeight(context, 0.08);
    final spacing8 = ResponsiveHelper.getAdaptiveSpacing(context, 8);
    final spacing12 = ResponsiveHelper.getAdaptiveSpacing(context, 12);

    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => SizedBox(height: spacing8),
      itemBuilder: (context, i) {
        final h = items[i];

        return Padding(
          padding: EdgeInsets.symmetric(
              vertical: ResponsiveHelper.getAdaptiveSpacing(context, 8)),
          child: SizedBox(
            height: itemHeight,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(spacing12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: ResponsiveHelper.getAdaptiveWidth(context, 0.25),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(spacing12),
                      image: DecorationImage(
                        image: AssetImage(h.image),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(h.title, style: textTheme.titleLarge),
                          Text(
                            h.price,
                            style: textTheme.bodySmall!.copyWith(
                              fontWeight: FontWeight.w600,
                              color: Color(0xff0A8ED9),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.bed,
                                      size: 16, color: Color(0xff858585)),
                                  Padding(
                                    padding:
                                        ResponsiveHelper.getHorizontalPadding(
                                            context),
                                    child: Text('${h.bedrooms} Bedroom',
                                        style: textTheme.bodySmall!.copyWith(
                                            color: Color(0xff858585))),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(Icons.bathtub,
                                      size: 16, color: Color(0xff858585)),
                                  Padding(
                                    padding:
                                        ResponsiveHelper.getHorizontalPadding(
                                            context),
                                    child: Text('${h.bathrooms} Bathroom',
                                        style: textTheme.bodySmall!.copyWith(
                                            color: Color(0xff858585))),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
