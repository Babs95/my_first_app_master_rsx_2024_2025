import 'package:flutter/material.dart';
import 'package:my_first_app_master_rsx_2024_2025/views/screen/add_recipe_screen.dart';

import '../../models/recipe.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Recipe> recipes = [];

  void _addRecipe(Recipe recipe) {
    setState(() {
      recipes.add(recipe);
    });
  }

  void _deleteRecipe(int index) {
    setState(() {
      recipes.removeAt(index);
    });
  }

  void _naviagteToAddRecipe() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddRecipeScreen())
    );

    if(result != null && result is Recipe) {
      _addRecipe(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: recipes.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
             Icons.restaurant_menu,
              size: 80,
              color: Colors.grey,
            ),
            SizedBox(height: 20,),
            Text(
              'Aucune recette ajoutée',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(height: 10,),
            Text(
              'Appuyer sur le bouton + pour ajouter votrte première recette',
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,

              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      )
          : ListView.builder(
          padding: EdgeInsets.all(16.4),
          itemCount: recipes.length,
          itemBuilder: (context, index) {
            final recipe = recipes[index];
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: Icon(
                    Icons.restaurant,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                    recipe.title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                  ),
                ),
                subtitle: Column(
                  children: [
                    Text(
                      recipe.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 8,),
                    Row(
                      children: [
                        Icon(Icons.timer, size: 16, color: Colors.grey),
                        SizedBox(width: 4,),
                        Text(
                          '${recipe.preparationTime} min',
                          style: TextStyle(color: Colors.grey),
                        ),
                        SizedBox(width: 15,),
                        Icon(Icons.list, size: 16, color: Colors.grey),
                        SizedBox(width: 4,),
                        Text(
                          '${recipe.ingredients.length} ingrédients',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    )
                  ],
                ),
                trailing: IconButton(
                    onPressed: () => _deleteRecipe(index),
                    icon: Icon(
                      Icons.delete,
                      color: Colors.redAccent,
                    ),
                ),
                onTap: () => _showRecipeDetails(recipe),
              ),
            );
          },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _naviagteToAddRecipe,
        backgroundColor: Colors.blue,
        child: Icon(Icons.add, color: Colors.white,),
      ),
    );
  }

  void _showRecipeDetails (Recipe recipe) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) => Container(
          height: MediaQuery.of(context).size.height * 0.8,
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      recipe.title,
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                  IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.close))
                ],
              ),
              SizedBox(height: 10,),
              Text(
                recipe.description,
                style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600]
                ),
              ),
              SizedBox(height: 10,),
              Row(
                children: [
                  Icon(Icons.timer, color: Colors.blue,),
                  SizedBox(width: 10,),
                  Text(
                    'Temps de préparation: ${recipe.preparationTime} minutes',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 20,),
              Text(
                'Ingrédients',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                ),
              ),
              SizedBox(height: 10,),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...recipe.ingredients.map((ingredient) => Padding(
                        padding: EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          children: [
                            Icon(Icons.circle, size: 8 ,color: Colors.blue,),
                            SizedBox(width: 10,),
                            Text(
                              ingredient,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      )),
                      SizedBox(height: 10,),
                      Text(
                        recipe.instructions,
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        )
    );
  }
}