import 'package:fit_life_mini_new/controllers/onboarding_controller.dart';
import 'package:fit_life_mini_new/widgets/onboarding_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            //page content
            Expanded(
              child: PageView.builder(
                itemCount: controller.onboardingPages.length,
                controller: controller.pageController,
                onPageChanged: controller.onPageChanged,
                itemBuilder: (context, index) {
                  return OnboardingCard(
                    model: controller.onboardingPages[index],
                  );
                },
              ),
            ),
            // Bottom navigation controls
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Column(
                children: [
                  // Progress indicators
                  Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        controller.onboardingPages.length,
                        (index) {
                          final isActive =
                              controller.currentPage.value == index;

                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 8,
                            width: isActive ? 24 : 8,
                            decoration: BoxDecoration(
                              color: isActive
                                  ? colors.primary
                                  : colors.outlineVariant,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Skip and Next/Get Started buttons
                  Obx(() {
                    final isLastPage =
                        controller.currentPage.value ==
                        controller.onboardingPages.length - 1;

                    return Row(
                      children: [
                        TextButton(
                          onPressed: controller.skip,
                          child: Text(
                            'Skip',
                            style: TextStyle(color: colors.onSurfaceVariant),
                          ),
                        ),

                        const Spacer(),

                        FilledButton(
                          onPressed: controller.nextPage,
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 16,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(isLastPage ? 'Get Started' : 'Next'),
                              const SizedBox(width: 8),
                              Icon(
                                isLastPage
                                    ? Icons.arrow_forward_rounded
                                    : Icons.chevron_right_rounded,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
