import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app/app_theme.dart';
import '../../core/widgets/segmented_tabs.dart';
import 'campaign_card.dart';
import 'campaigns_controller.dart';

class CampaignsPage extends GetView<CampaignsController> {
  const CampaignsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('캠페인'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          SegmentedTabs(
            controller: controller.tabController,
            tabs: const ['신청', '진행중', '완료'],
          ),
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              children: [
                _buildCampaignList(),
                _buildCampaignList(),
                _buildCampaignList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCampaignList() {
    return Obx(
      () => controller.filteredCampaigns.isEmpty
          ? const Center(child: Text('캠페인이 없습니다.'))
          : ListView.separated(
              padding: const EdgeInsets.all(AppTheme.spacing16),
              itemCount: controller.filteredCampaigns.length,
              separatorBuilder: (context, index) => const SizedBox(height: AppTheme.spacing12),
              itemBuilder: (context, index) {
                final campaign = controller.filteredCampaigns[index];
                return CampaignCard(campaign: campaign);
              },
            ),
    );
  }
}