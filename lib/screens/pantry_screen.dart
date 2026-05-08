import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/pantry_item.dart';
import '../services/pantry_service.dart';

class PantryScreen extends StatefulWidget {
  const PantryScreen({super.key});

  @override
  State<PantryScreen> createState() =>
      _PantryScreenState();
}

class _PantryScreenState
    extends State<PantryScreen> {

  final PantryService _pantryService =
  PantryService();

  /// CONTROLLERS
  final TextEditingController
  nameController =
  TextEditingController();

  final TextEditingController
  quantityController =
  TextEditingController();

  DateTime? selectedDate;

  /// 📅 PICK DATE
  Future<void> pickDate() async {

    final picked =
    await showDatePicker(
      context: context,

      initialDate: DateTime.now(),

      firstDate: DateTime.now(),

      lastDate:
      DateTime.now().add(
        const Duration(days: 365),
      ),
    );

    if (picked != null) {

      setState(() {
        selectedDate = picked;
      });
    }
  }

  /// ➕ ADD ITEM
  Future<void> addItem() async {

    if (nameController.text.isEmpty ||
        quantityController.text.isEmpty ||
        selectedDate == null) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
          Text("Fill all fields"),
        ),
      );

      return;
    }

    final item = PantryItem(
      id: const Uuid().v4(),

      name: nameController.text.trim(),

      quantity:
      quantityController.text.trim(),

      expiryDate: selectedDate!,
    );

    await _pantryService
        .addPantryItem(item);

    nameController.clear();
    quantityController.clear();

    selectedDate = null;

    if (!mounted) return;

    Navigator.pop(context);

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content:
        Text("Item added to pantry 🧊"),
      ),
    );
  }

  /// ➕ ADD DIALOG
  void showAddDialog() {

    showDialog(
      context: context,

      builder: (_) {

        return AlertDialog(
          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(24),
          ),

          title: const Text(
            "Add Pantry Item",
          ),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize:
              MainAxisSize.min,

              children: [

                TextField(
                  controller:
                  nameController,

                  decoration:
                  InputDecoration(
                    labelText:
                    "Ingredient Name",

                    border:
                    OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(
                          16),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                TextField(
                  controller:
                  quantityController,

                  decoration:
                  InputDecoration(
                    labelText:
                    "Quantity",

                    border:
                    OutlineInputBorder(
                      borderRadius:
                      BorderRadius.circular(
                          16),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                GestureDetector(
                  onTap: pickDate,

                  child: Container(
                    width: double.infinity,

                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),

                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey,
                      ),

                      borderRadius:
                      BorderRadius.circular(
                          16),
                    ),

                    child: Text(
                      selectedDate == null

                          ? "Select Expiry Date"

                          : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                    ),
                  ),
                ),
              ],
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: addItem,

              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  /// 🧠 EXPIRY STATUS
  Color getExpiryColor(
      DateTime expiryDate) {

    final daysLeft =
        expiryDate
            .difference(DateTime.now())
            .inDays;

    if (daysLeft <= 1) {
      return Colors.red;
    }

    if (daysLeft <= 3) {
      return Colors.orange;
    }

    return Colors.green;
  }

  String getExpiryText(
      DateTime expiryDate) {

    final daysLeft =
        expiryDate
            .difference(DateTime.now())
            .inDays;

    if (daysLeft <= 1) {
      return "Expiring Soon";
    }

    if (daysLeft <= 3) {
      return "Use Quickly";
    }

    return "Fresh";
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xFFF5F7FB),

      appBar: AppBar(
        title:
        const Text("Smart Pantry 🧊"),

        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      floatingActionButton:
      FloatingActionButton(
        backgroundColor: Colors.green,

        onPressed: showAddDialog,

        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),

      body: StreamBuilder<List<PantryItem>>(

        stream:
        _pantryService.getPantryItems(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child:
              CircularProgressIndicator(),
            );
          }

          final items =
              snapshot.data ?? [];

          if (items.isEmpty) {

            return Center(
              child: Column(
                mainAxisAlignment:
                MainAxisAlignment.center,

                children: [

                  Icon(
                    Icons.kitchen,
                    size: 90,
                    color:
                    Colors.grey.shade400,
                  ),

                  const SizedBox(height: 16),

                  Text(
                    "Your pantry is empty",

                    style: TextStyle(
                      fontSize: 20,
                      fontWeight:
                      FontWeight.w600,

                      color:
                      Colors.grey.shade600,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "Add ingredients to track freshness",

                    style: TextStyle(
                      color:
                      Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding:
            const EdgeInsets.all(16),

            itemCount: items.length,

            itemBuilder:
                (context, index) {

              final item = items[index];

              final color =
              getExpiryColor(
                  item.expiryDate);

              return Container(
                margin:
                const EdgeInsets.only(
                    bottom: 16),

                padding:
                const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                  BorderRadius.circular(
                      24),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black
                          .withOpacity(0.05),

                      blurRadius: 12,
                    ),
                  ],
                ),

                child: Row(
                  children: [

                    /// ICON
                    Container(
                      padding:
                      const EdgeInsets.all(
                          14),

                      decoration:
                      BoxDecoration(
                        color: color
                            .withOpacity(0.12),

                        borderRadius:
                        BorderRadius.circular(
                            18),
                      ),

                      child: Icon(
                        Icons.restaurant,
                        color: color,
                        size: 30,
                      ),
                    ),

                    const SizedBox(width: 16),

                    /// CONTENT
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                        children: [

                          Text(
                            item.name,

                            style:
                            const TextStyle(
                              fontSize: 20,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(
                              height: 6),

                          Text(
                            "Quantity: ${item.quantity}",
                          ),

                          const SizedBox(
                              height: 8),

                          Container(
                            padding:
                            const EdgeInsets
                                .symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),

                            decoration:
                            BoxDecoration(
                              color: color
                                  .withOpacity(
                                  0.12),

                              borderRadius:
                              BorderRadius
                                  .circular(
                                  20),
                            ),

                            child: Text(
                              getExpiryText(
                                  item.expiryDate),

                              style: TextStyle(
                                color: color,
                                fontWeight:
                                FontWeight
                                    .bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// DELETE
                    IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),

                      onPressed: () async {

                        await _pantryService
                            .deletePantryItem(
                            item.id);

                        ScaffoldMessenger.of(
                            context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                                "Item removed"),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}