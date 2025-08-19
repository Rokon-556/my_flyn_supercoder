import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'campaign_model.dart';

class CampaignsController extends GetxController with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  final RxInt selectedTab = 0.obs;
  final RxList<Campaign> filteredCampaigns = <Campaign>[].obs;
  
  final List<Campaign> allCampaigns = [
    Campaign(
      id: '1',
      title: '새로운 스포츠 브랜드 인스타그램 홍보',
      imageUrl: 'https://picsum.photos/id/1/200',
      dateRange: '2023.06.01 - 2023.06.30',
      reward: '300,000원',
      status: '신청',
    ),
    Campaign(
      id: '2',
      title: '여름 신상품 언박싱 및 리뷰 콘텐츠 제작',
      imageUrl: 'https://picsum.photos/id/2/200',
      dateRange: '2023.06.15 - 2023.07.15',
      reward: '500,000원',
      status: '진행중',
    ),
    Campaign(
      id: '3',
      title: '뷰티 제품 사용 후기 및 메이크업 튜토리얼',
      imageUrl: 'https://picsum.photos/id/3/200',
      dateRange: '2023.05.01 - 2023.05.31',
      reward: '400,000원',
      status: '완료',
    ),
    Campaign(
      id: '4',
      title: '신규 앱 출시 기념 리뷰 및 홍보',
      imageUrl: 'https://picsum.photos/id/4/200',
      dateRange: '2023.07.01 - 2023.07.31',
      reward: '350,000원',
      status: '신청',
    ),
    Campaign(
      id: '5',
      title: '여행 상품 체험 및 콘텐츠 제작',
      imageUrl: 'https://picsum.photos/id/5/200',
      dateRange: '2023.06.10 - 2023.07.10',
      reward: '600,000원',
      status: '진행중',
    ),
    Campaign(
      id: '6',
      title: '식품 브랜드 레시피 콘텐츠 제작',
      imageUrl: 'https://picsum.photos/id/6/200',
      dateRange: '2023.04.15 - 2023.05.15',
      reward: '450,000원',
      status: '완료',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    final initialTab = Get.arguments as int? ?? 0;
    tabController = TabController(length: 3, vsync: this, initialIndex: initialTab);
    selectedTab.value = initialTab;
    _filterCampaigns();
    
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        selectedTab.value = tabController.index;
        _filterCampaigns();
      }
    });
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  void _filterCampaigns() {
    final status = selectedTab.value == 0
        ? '신청'
        : selectedTab.value == 1
            ? '진행중'
            : '완료';
    
    filteredCampaigns.value = allCampaigns.where((campaign) => campaign.status == status).toList();
  }
}