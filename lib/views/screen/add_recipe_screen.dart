import 'package:flutter/material.dart';
import 'package:my_first_app_master_rsx_2024_2025/models/recipe.dart';

class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _ingredientsController = TextEditingController();
  final _instructionsController = TextEditingController();
  final _preparationTimeController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _ingredientsController.dispose();
    _instructionsController.dispose();
    _preparationTimeController.dispose();
    super.dispose();
  }

  void _saveRecipe() {
    print("_saveRecipe ");
    if(_formKey.currentState!.validate()) {
      final ingredients = _ingredientsController.text
          .split('\n')
          .where((ingredient) => ingredient.trim().isNotEmpty).toList();

      final recipe = Recipe(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          title: _titleController.text,
          description: _descriptionController.text,
          ingredients: ingredients,
          instructions: _instructionsController.text,
          preparationTime: int.tryParse(_preparationTimeController.text) ?? 0
      );

      print("recipe $recipe");

      Navigator.pop(context, recipe);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ajouter une Recette"),
        titleTextStyle: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.bold
        ),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'Titre de la recette',
                  prefixIcon: Icon(Icons.restaurant),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                  )
                ),
                validator: (value) {
                  if(value == null || value.isEmpty) {
                    return 'Veuillez entrer un titre';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15,),
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(
                    labelText: 'Description',
                    prefixIcon: Icon(Icons.description),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)
                    )
                ),
                maxLines: 3,
                validator: (value) {
                  if(value == null || value.isEmpty) {
                    return 'Veuillez entrer une description';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15,),
              TextFormField(
                controller: _ingredientsController,
                decoration: InputDecoration(
                    labelText: 'Ingrédients (un par ligne)',
                    prefixIcon: Icon(Icons.list),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)
                    ),
                  helperText: 'Séparez chaque ingrédient par une nouvelle ligne'
                ),
                maxLines: 5,
                validator: (value) {
                  if(value == null || value.isEmpty) {
                    return 'Veuillez entrer les ingrédients';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15,),
              TextFormField(
                controller: _instructionsController,
                decoration: InputDecoration(
                    labelText: 'Instructions',
                    prefixIcon: Icon(Icons.assignment),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)
                    )
                ),
                maxLines: 5,
                validator: (value) {
                  if(value == null || value.isEmpty) {
                    return 'Veuillez entrer les instructions';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15,),
              TextFormField(
                controller: _preparationTimeController,
                keyboardType: TextInputType.numberWithOptions(),
                decoration: InputDecoration(
                    labelText: 'Temps de préparation (minutes)',
                    prefixIcon: Icon(Icons.timer),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)
                    )
                ),
                validator: (value) {
                  if(value == null || value.isEmpty) {
                    return 'Veuillez entrer le temps de préparation';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20,),
              ElevatedButton(
                  onPressed: _saveRecipe,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)
                    )
                  ),
                  child: Text(
                    'Enregister la recette',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                    ),
                  )
              )
            ],
          ),
        ),
      ),
    );
  }
}