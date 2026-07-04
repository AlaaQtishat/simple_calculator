import 'package:flutter/material.dart';
import 'package:new_calculator/core/constants/app_colors.dart';
import 'package:new_calculator/core/utilities/device.dart';
import 'package:new_calculator/features/calculator/viewmodels/calculator_viewmodel.dart';
import 'package:new_calculator/features/calculator/views/widgets/calculator_button.dart';

class CalculatorView extends StatefulWidget {
  const CalculatorView({super.key});

  @override
  State<CalculatorView> createState() => _CalculatorViewState();
}

class _CalculatorViewState extends State<CalculatorView> {
  final CalculatorViewModel logic = CalculatorViewModel();

  void onBtnPressed(String text) {
    setState(() {
      logic.buttonPressed(text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              SizedBox(height: Device.screenHeight(context) * 0.07),
              Container(
                height: Device.screenHeight(context) * 0.2076,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.displayPanel,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.centerRight,
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 24),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      maxLines: 1,
                      logic.display,
                      style: TextStyle(
                        color: AppColors.displayText,
                        fontSize: logic.display.length <= 11
                            ? 40.0
                            : logic.display.length <= 15
                            ? 30.0
                            : 24.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: Device.screenHeight(context) * 0.055),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.displayPanel,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 24.0,
                    horizontal: 16,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: CalculatorButton(
                              text: "7",
                              onPressed: () {
                                onBtnPressed("7");
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CalculatorButton(
                              text: "8",
                              onPressed: () {
                                onBtnPressed("8");
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CalculatorButton(
                              text: "9",
                              onPressed: () {
                                onBtnPressed("9");
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CalculatorButton(
                              text: "DEL",
                              onPressed: () {
                                onBtnPressed("DEL");
                              },
                              backgroundColor: AppColors.actionButton,
                              textColor: AppColors.actionButtonText,
                              fontSize: 20,
                              shadowColor: AppColors.actionButtonShadow,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: CalculatorButton(
                              text: "4",
                              onPressed: () {
                                onBtnPressed("4");
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CalculatorButton(
                              text: "5",
                              onPressed: () {
                                onBtnPressed("5");
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CalculatorButton(
                              text: "6",
                              onPressed: () {
                                onBtnPressed("6");
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CalculatorButton(
                              text: "+",
                              onPressed: () {
                                onBtnPressed("+");
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: CalculatorButton(
                              text: "1",
                              onPressed: () {
                                onBtnPressed("1");
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CalculatorButton(
                              text: "2",
                              onPressed: () {
                                onBtnPressed("2");
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CalculatorButton(
                              text: "3",
                              onPressed: () {
                                onBtnPressed("3");
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CalculatorButton(
                              text: "-",
                              onPressed: () {
                                onBtnPressed("-");
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: CalculatorButton(
                              text: ".",
                              onPressed: () {
                                onBtnPressed(".");
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CalculatorButton(
                              text: "0",
                              onPressed: () {
                                onBtnPressed("0");
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CalculatorButton(
                              text: "/",
                              onPressed: () {
                                onBtnPressed("/");
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CalculatorButton(
                              text: "x",
                              onPressed: () {
                                onBtnPressed("x");
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: CalculatorButton(
                              text: "RESET",
                              onPressed: () {
                                onBtnPressed("RESET");
                              },
                              fontSize: 20,
                              textColor: AppColors.actionButtonText,
                              backgroundColor: AppColors.actionButton,
                              shadowColor: AppColors.actionButtonShadow,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CalculatorButton(
                              text: "=",
                              onPressed: () {
                                onBtnPressed("=");
                              },
                              backgroundColor: AppColors.equalButton,
                              textColor: AppColors.actionButtonText,
                              shadowColor: AppColors.equalButtonShadow,
                            ),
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
  }
}
