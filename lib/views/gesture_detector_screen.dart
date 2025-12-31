import 'package:flutter/material.dart';
import 'package:gesture_detector/models/gesture_model.dart';
import 'package:provider/provider.dart';
import '../view_models/gesture_view_model.dart';
import '../widgets/gesture_history_widget.dart';

class GestureDetectorScreen extends StatelessWidget {
  const GestureDetectorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ChangeNotifierProvider(
          create: (context) => GestureViewModel(),
          child: Consumer<GestureViewModel>(
            builder: (context, viewModel, child) {
              return Column(
                children: [
                  _buildCounterSection(viewModel),

                  Expanded(child: _GestureArea(viewModel: viewModel)),

                  _buildHistorySection(viewModel),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCounterSection(GestureViewModel viewModel) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Text(
        'Количество жестов: ${viewModel.gestureCount}',
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildHistorySection(GestureViewModel viewModel) {
    return GestureHistoryWidget(gestureHistory: viewModel.gestureHistory);
  }
}

class _GestureArea extends StatefulWidget {
  final GestureViewModel viewModel;

  const _GestureArea({required this.viewModel});

  @override
  _GestureAreaState createState() => _GestureAreaState();
}

class _GestureAreaState extends State<_GestureArea> {
  bool _swipeDetected = false;
  bool _scaleDetected = false;
  Offset? _startPosition;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.viewModel.backgroundColor,
      child: GestureDetector(
        onTap: () => widget.viewModel.handleTap(),
        onLongPress: () => widget.viewModel.handleLongPress(),
        onScaleStart: (details) {
          setState(() {
            _swipeDetected = false;
            _scaleDetected = false;
            _startPosition = details.focalPoint;
          });
        },
        onScaleUpdate: (details) {
          // Обрабатываем масштабирование
          if (!_scaleDetected && details.scale != 1.0) {
            setState(() {
              _scaleDetected = true;
            });
            if (details.scale > 1.0) {
              widget.viewModel.handleScale(true);
            } else if (details.scale < 1.0) {
              widget.viewModel.handleScale(false);
            }
            return;
          }

          // Обрабатываем свайпы (только если не было масштабирования)
          if (!_scaleDetected && !_swipeDetected) {
            final currentPosition = details.focalPoint;
            final startPosition = _startPosition;

            if (startPosition != null) {
              final offset = currentPosition - startPosition;
              final distance = offset.distance;

              // Минимальная дистанция для определения свайпа - 40 пикселей
              if (distance > 40) {
                setState(() {
                  _swipeDetected = true;
                });

                // Определяем направление
                if (offset.dx.abs() > offset.dy.abs()) {
                  // Горизонтальные свайпы
                  if (offset.dx > 0) {
                    widget.viewModel.handleSwipe(GestureType.swipeRight);
                  } else {
                    widget.viewModel.handleSwipe(GestureType.swipeLeft);
                  }
                } else {
                  // Вертикальные свайпы
                  if (offset.dy > 0) {
                    widget.viewModel.handleSwipe(GestureType.swipeDown);
                  } else {
                    widget.viewModel.handleSwipe(GestureType.swipeUp);
                  }
                }
              }
            }
          }
        },
        onScaleEnd: (_) {
          setState(() {
            _swipeDetected = false;
            _scaleDetected = false;
            _startPosition = null;
          });
        },
        child: Container(
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 2),
            borderRadius: BorderRadius.circular(12),
            color: Colors.white.withOpacity(0.8),
          ),
          child: Center(
            child: AnimatedScale(
              scale: widget.viewModel.isAnimating ? 1.2 : 1.0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.elasticOut,
              child: Text(
                widget.viewModel.lastGesture?.name ?? 'Выполните жест',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color:
                      widget.viewModel.lastGesture?.type.color ?? Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
