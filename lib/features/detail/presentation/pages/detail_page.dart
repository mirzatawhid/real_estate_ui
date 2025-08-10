import 'package:feature_real_estate_app/features/detail/presentation/widgets/detail_map.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:readmore/readmore.dart';
import '../../../../core/utils/gradients.dart';
import '../../../home/data/models/house_model.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/theme/text_theme.dart';
import '../widgets/detail_gallery.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final HouseModel house = Get.arguments as HouseModel;
    final textTheme = AppTextTheme.textTheme;

    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: Colors.transparent,
      //   elevation: 0,
      //   leading: BackButton(color: Colors.black),
      //   actions: [
      //     IconButton(onPressed: () {}, icon: const Icon(Icons.bookmark_border, color: Colors.black54))
      //   ],
      // ),
      body: SafeArea(
        child: Stack(children: [
          Padding(
            padding: EdgeInsets.only(bottom: ResponsiveHelper.getAdaptiveHeight(context, 0.08)),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  detailHeroSection(house: house, textTheme: textTheme),
                  Padding(
                    padding: ResponsiveHelper.getAdaptivePadding(context),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        detailDescription(textTheme: textTheme, house: house),
                        detailOwnerSection(textTheme: textTheme),
                        detailGallery(textTheme: textTheme, house: house),
                        Container(
                          padding: EdgeInsetsGeometry.symmetric(
                              vertical: ResponsiveHelper.getAdaptiveSpacing(
                                  context, 16)),
                          child:
                              PropertyMap(latitude: 23.8041, longitude: 90.4152),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          detailBottom(textTheme: textTheme, house: house)
        ]),
      ),
    );
  }
}

class detailBottom extends StatelessWidget {
  const detailBottom({
    super.key,
    required this.textTheme,
    required this.house,
  });

  final TextTheme textTheme;
  final HouseModel house;

  @override
  Widget build(BuildContext context) {
    return Positioned(
        left:
        ResponsiveHelper.getAdaptiveSpacing(context, 16),
        right:
        ResponsiveHelper.getAdaptiveSpacing(context, 16),
        bottom: 0,
        child: Container(
          height: ResponsiveHelper.getAdaptiveHeight(
              context, 0.1),
          decoration: BoxDecoration(
              gradient: GradientsHelper.detailButtonGradients
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Price',style: textTheme.bodySmall,),
                  Text(house.price, style: AppTextTheme.priceText,),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: GradientsHelper.iconGradients,
                  borderRadius: BorderRadius.circular(
                      ResponsiveHelper.getAdaptiveSpacing(context, 6)),
                  boxShadow: [BoxShadow(color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 3),)]
                ),
                child: ElevatedButton(onPressed: (){}, child: Text('Rent Now',
                      style: AppTextTheme.buttonText,),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                  ),
                ),
              )
            ],
          ),
        ));
  }
}

class detailGallery extends StatelessWidget {
  const detailGallery({
    super.key,
    required this.textTheme,
    required this.house,
  });

  final TextTheme textTheme;
  final HouseModel house;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsGeometry.symmetric(
              vertical: ResponsiveHelper.getAdaptiveSpacing(context, 16)),
          child: Text('Gallery', style: textTheme.titleLarge),
        ),
        SizedBox(
          height: ResponsiveHelper.getAdaptiveHeight(context, 0.1),
          child: RealEstateGallery(
            assetImages: house.gallery!,
          ),
        ),
      ],
    );
  }
}

class detailOwnerSection extends StatelessWidget {
  const detailOwnerSection({
    super.key,
    required this.textTheme,
  });

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: ResponsiveHelper.getAdaptiveSpacing(context, 8)),
      child: Row(
        children: [
          CircleAvatar(
            radius: ResponsiveHelper.getAdaptiveSpacing(context, 24),
            backgroundColor: Colors.grey[200], // optional
            child: ClipOval(
              child: Image.asset(
                'assets/images/owner.png',
                fit: BoxFit.contain,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
          SizedBox(width: ResponsiveHelper.getAdaptiveSpacing(context, 10)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Garry Allen', style: textTheme.titleLarge),
              Text(
                'Owner',
                style: textTheme.bodySmall,
              )
            ],
          ),
          const Spacer(),
          Container(
            margin:
                EdgeInsets.all(ResponsiveHelper.getAdaptiveSpacing(context, 8)),
            decoration: BoxDecoration(
              color: Color(0xff0A8ED9).withOpacity(0.5),
              borderRadius: BorderRadius.circular(
                  ResponsiveHelper.getAdaptiveSpacing(context, 6)),
            ),
            child: IconButton(
                iconSize: 24,
                onPressed: () {},
                icon: const Icon(
                  Icons.call,
                  color: Colors.white,
                )),
          ),
          Container(
            margin:
                EdgeInsets.all(ResponsiveHelper.getAdaptiveSpacing(context, 8)),
            decoration: BoxDecoration(
              color: Color(0xff0A8ED9).withOpacity(0.5),
              borderRadius: BorderRadius.circular(
                  ResponsiveHelper.getAdaptiveSpacing(context, 6)),
            ),
            child: IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.message,
                  size: 24,
                  color: Colors.white,
                )),
          ),
        ],
      ),
    );
  }
}

class detailDescription extends StatelessWidget {
  const detailDescription({
    super.key,
    required this.textTheme,
    required this.house,
  });

  final TextTheme textTheme;
  final HouseModel house;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Description', style: textTheme.titleLarge),
        SizedBox(height: ResponsiveHelper.getAdaptiveSpacing(context, 6)),
        ReadMoreText(
          house.description,
          trimMode: TrimMode.Line,
          trimLines: 2,
          style: AppTextTheme.descriptionText,
          colorClickableText: Colors.blue,
          trimCollapsedText: 'Show more',
          trimExpandedText: 'Show less',
          moreStyle: AppTextTheme.descriptionText.copyWith(color: Colors.blue),
        ),
      ],
    );
  }
}

class detailHeroSection extends StatelessWidget {
  const detailHeroSection({
    super.key,
    required this.house,
    required this.textTheme,
  });

  final HouseModel house;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: ResponsiveHelper.getAdaptiveHeight(context, 0.4),
      child: Padding(
        padding: ResponsiveHelper.getAdaptivePadding(context),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(
                ResponsiveHelper.getAdaptiveSpacing(context, 20)),
            image: DecorationImage(
                image: AssetImage(house.image), fit: BoxFit.cover),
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
                    gradient: GradientsHelper.detailListGradients,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(
                            ResponsiveHelper.getAdaptiveSpacing(context, 20)),
                        bottomRight: Radius.circular(
                            ResponsiveHelper.getAdaptiveSpacing(context, 20))),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(
                        ResponsiveHelper.getAdaptiveSpacing(context, 8)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(house.title,
                            style: AppTextTheme.houseTitle
                                .copyWith(color: Colors.white)),
                        SizedBox(
                            height: ResponsiveHelper.getAdaptiveSpacing(
                                context, 4)),
                        Text(house.location,
                            style: textTheme.bodySmall!
                                .copyWith(color: Colors.white)),
                        SizedBox(
                            height: ResponsiveHelper.getAdaptiveSpacing(
                                context, 12)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(
                                      ResponsiveHelper.getAdaptiveSpacing(
                                          context, 6)),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(
                                        ResponsiveHelper.getAdaptiveSpacing(
                                            context, 6)),
                                  ),
                                  child: Icon(Icons.bed,
                                      size: 16, color: Colors.white),
                                ),
                                Padding(
                                  padding:
                                      ResponsiveHelper.getHorizontalPadding(
                                          context),
                                  child: Text('${house.bedrooms} Bedroom',
                                      style: textTheme.bodySmall!
                                          .copyWith(color: Colors.white)),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(
                                      ResponsiveHelper.getAdaptiveSpacing(
                                          context, 6)),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.3),
                                    borderRadius: BorderRadius.circular(
                                        ResponsiveHelper.getAdaptiveSpacing(
                                            context, 6)),
                                  ),
                                  child: Icon(Icons.bathtub,
                                      size: 16, color: Colors.white),
                                ),
                                Padding(
                                  padding:
                                      ResponsiveHelper.getHorizontalPadding(
                                          context),
                                  child: Text('${house.bathrooms} bathroom',
                                      style: textTheme.bodySmall!
                                          .copyWith(color: Colors.white)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: ResponsiveHelper.getAdaptiveSpacing(context, 16),
                right: ResponsiveHelper.getAdaptiveSpacing(context, 16),
                child: Container(
                    padding: EdgeInsets.all(
                        ResponsiveHelper.getAdaptiveSpacing(context, 8)),
                    decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.24),
                        borderRadius: BorderRadius.circular(
                            ResponsiveHelper.getAdaptiveSpacing(context, 24))),
                    child: Icon(
                      Icons.bookmark_border_outlined,
                      color: Colors.white,
                    )),
              ),
              Positioned(
                top: ResponsiveHelper.getAdaptiveSpacing(context, 16),
                left: ResponsiveHelper.getAdaptiveSpacing(context, 16),
                child: Container(
                    padding: EdgeInsets.all(
                        ResponsiveHelper.getAdaptiveSpacing(context, 8)),
                    decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.24),
                        borderRadius: BorderRadius.circular(
                            ResponsiveHelper.getAdaptiveSpacing(context, 24))),
                    child: Icon(
                      Icons.arrow_back_ios_rounded,
                      color: Colors.white,
                    )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
