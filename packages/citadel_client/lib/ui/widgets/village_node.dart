import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/village_provider.dart';

class VillageNode extends ConsumerWidget {
  final String villageId;
  const VillageNode({super.key, required this.villageId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watching the specific generated provider for this ID
    final villageAsync = ref.watch(villageProvider(villageId));

    return villageAsync.maybeWhen(
      data: (village) {
        print(
          "DEBUG: IDs found in sector: $village",
        ); // If this is [], the map will be empty.
        if (village == null) return const SizedBox.shrink();
        return Positioned(
          left: village.x - 100, // Centers the 200px container on coordinate
          top: village.y - 100,
          child: SizedBox(
            width: 200,
            height: 200,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    debugPrint("Inspecting: ${village.name}");
                    // Logic to open radial menu or tech tree for THIS village
                  },
                  child: Icon(
                    Icons.hexagon,
                    color: Colors.cyanAccent.withOpacity(0.8),
                    size: 40,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    village.name.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      orElse: () => const SizedBox.shrink(),
    );
  }
}
