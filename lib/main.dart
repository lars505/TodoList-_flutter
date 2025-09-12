import 'package:flutter/material.dart';

void main(){
  runApp(Listado());
}

class Listado extends StatelessWidget {
  const Listado({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "To do app",
      home: TodoList(),
    );
  }
}

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {

  final List<String> _items = ["lavar", "Corre", "Comer", "prueba"];

  final TextEditingController _controller = TextEditingController();

  void _addItem(){

    final text = _controller.text.trim();

    if(text.isEmpty) return;
    setState(() {
      _items.add(text);
      _controller.clear();
    });

  }


  void _removeItem(int index) {
      setState(() {
        _items.removeAt(index);
      });
  }


  Future <void>_editItem(int index) async{
    final controller = TextEditingController(text: _items[index]);

    final newText = await showDialog<String>(
      context: context, 
      builder: (context) => AlertDialog(
        title: const Text("Editar Elemento"),
        content: TextField(
          controller: controller,
          autofocus: true,
          onSubmitted: (value) => Navigator.of(context).pop(value) ,
        ),
        actions: [
          TextButton(
            onPressed: ()=> Navigator.of(context).pop(),
            child: const Text("Cancelar")
            ),
          
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(controller.text.trim()),
            child: const Text("Guardar")
          )
        ],
      )
    );
    if(newText != null && newText.isNotEmpty){
      setState(() {
        _items[index] = newText;
      });
    }
  }

  




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Listado"),
      ),

      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: "Agregar nueva tarea!",
                  border: OutlineInputBorder()
                  ),
                  onSubmitted: (_) => _addItem(),
                ),  
            ),
            const SizedBox(width:8.0),
            ElevatedButton(onPressed: _addItem, child: const Text("Añadir")
              ),
            ],

          ),

          Expanded(child: 
                ListView.builder(
                  itemCount: _items.length,
                  itemBuilder: (context, index) {
                    return Dismissible(
                      key: ValueKey(_items[index] ),
                      direction: DismissDirection.endToStart,
                      onDismissed: (_)=> _removeItem(index),
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      child: ListTile(
                            title: Text(_items[index]),
                            onTap: () => _editItem(index),
                      ),
                    );
                  },

                  


                 ),
          
          ),
        ],
      )

    );
  }
}