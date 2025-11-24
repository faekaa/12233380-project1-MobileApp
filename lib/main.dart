import 'package:flutter/material.dart';

void main() {
  runApp(const PawPortionApp());
}

class PawPortionApp extends StatelessWidget {
  const PawPortionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PawPortion',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
        textTheme: const TextTheme(
          headlineSmall: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      home: const FeedingCalculatorPage(),
    );
  }
}

class FeedingCalculatorPage extends StatefulWidget {
  const FeedingCalculatorPage({super.key});

  @override
  State<FeedingCalculatorPage> createState() => _FeedingCalculatorPageState();
}

class _FeedingCalculatorPageState extends State<FeedingCalculatorPage> {
  String petType = 'Dog';
  double weight = 10;
  String ageGroup = 'Adult';
  String activityLevel = 'Normal';
  bool isNeutered = false;
  double? result;

  void calculatePortion() {
    double basePercent = 0.03;

    if (petType == 'Dog') {
      if (ageGroup == 'Puppy') basePercent = 0.05;
      if (ageGroup == 'Senior') basePercent = 0.025;
    } else {
      if (ageGroup == 'Kitten') basePercent = 0.05;
      if (ageGroup == 'Adult') basePercent = 0.03;
      if (ageGroup == 'Senior') basePercent = 0.025;
    }

    if (activityLevel == 'Low') basePercent -= 0.005;
    if (activityLevel == 'High') basePercent += 0.005;

    if (isNeutered) basePercent *= 0.9;

    setState(() {
      result = weight * 1000 * basePercent;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🐾 PawPortion'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(
                child: Text(
                  'Your Pet\'s Perfect Daily Meal!',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),

              // Pet Type
              DropdownButtonFormField<String>(
                initialValue: petType,
                items: ['Dog', 'Cat']
                    .map(
                      (p) => DropdownMenuItem(
                    value: p,
                    child: Row(
                      children: [
                        Icon(
                          p == 'Dog'
                              ? Icons.pets
                              : Icons.pets_outlined,
                          color: Colors.orange,
                        ),
                        const SizedBox(width: 8),
                        Text(p),
                      ],
                    ),
                  ),
                )
                    .toList(),
                onChanged: (v) => setState(() => petType = v!),
                decoration: const InputDecoration(
                  labelText: 'Pet Type',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // Weight slider
              Text('Weight: ${weight.toStringAsFixed(1)} kg'),
              Slider(
                min: 1,
                max: 60,
                divisions: 59,
                value: weight,
                activeColor: Colors.orange,
                onChanged: (v) => setState(() => weight = v),
              ),
              const SizedBox(height: 20),

              // Age Group
              DropdownButtonFormField<String>(
                initialValue: ageGroup,
                items: (petType == 'Dog'
                    ? ['Puppy', 'Adult', 'Senior']
                    : ['Kitten', 'Adult', 'Senior'])
                    .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                    .toList(),
                onChanged: (v) => setState(() => ageGroup = v!),
                decoration: const InputDecoration(
                  labelText: 'Age Group',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // Activity level
              DropdownButtonFormField<String>(
                initialValue: activityLevel,
                items: ['Low', 'Normal', 'High']
                    .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                    .toList(),
                onChanged: (v) => setState(() => activityLevel = v!),
                decoration: const InputDecoration(
                  labelText: 'Activity Level',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // Neutered switch
              SwitchListTile(
                title: const Text('Spayed / Neutered'),
                value: isNeutered,
                onChanged: (v) => setState(() => isNeutered = v),
              ),
              const SizedBox(height: 20),

              // Calculate button
              ElevatedButton.icon(
                onPressed: calculatePortion,
                icon: const Icon(Icons.restaurant_menu),
                label: const Text(
                  'Calculate Portion',
                  style: TextStyle(fontSize: 18),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Result
              if (result != null)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Text(
                    '🍽️ Recommended Daily Food: ${result!.toStringAsFixed(0)} grams 🐾',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
    
      
