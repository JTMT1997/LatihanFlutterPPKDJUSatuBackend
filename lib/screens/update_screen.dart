import 'package:flutter/material.dart';
import 'package:manajemen_kuangan/db/database_instance.dart';
import 'package:manajemen_kuangan/models/tranksaksi_model.dart';

class UpdateScreen extends StatefulWidget {
  final TransaksiModel transaksiModel;
  const UpdateScreen({Key? key, required this.transaksiModel})
  : super (key:key);

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {



 DatabaseInstance databaseInstance = DatabaseInstance();
  TextEditingController nameController = TextEditingController();
  TextEditingController totalController = TextEditingController();
  int _value = 1;

  void initState(){
    databaseInstance.database();
    nameController.text = widget.transaksiModel.name!;
    totalController.text = widget.transaksiModel.total!.toString();
    _value = widget.transaksiModel.type!;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text("Halaman Ubah",),
          backgroundColor: Colors.green,
          //leading widget kiri
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white,),
            onPressed: (){
              Navigator.pop(context);//Kembali ke halaman sebelumnya
            },
            
          ), 
          foregroundColor: Colors.white,),
        // body: SafeArea(child: Column(
        //diubah jadi child: Padding dengan block kemudian pilih padding.
        body: SafeArea(child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
          
            //untuk supaya children nama di sebelah mana(start = kiri)
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Nama" ,style: TextStyle(color: Colors.blue),),
              TextField( controller: nameController, style: TextStyle(color: Colors.red),),
              SizedBox(
                height: 20,
              ),
              Text("Tipe Transaksi"),
              ListTile(
                title: Text("Pemasukkan"),
                leading:Radio(groupValue:_value ,value: 1, onChanged: (value) => {
                    setState(() {
                    _value = int.parse(value.toString());
                  })
                },)
              ),
              ListTile(
                title: Text("Pengeluaran"),
                leading:Radio(groupValue:_value ,value: 2, onChanged: (value) => {
                                      setState(() {
                    _value = int.parse(value.toString());
                  })
                },)
              ),
                          SizedBox(
                height: 20,
              ),
              Text("Total"),
              SizedBox(height: 20,),
              TextField(
                controller : totalController
              ),
              
ElevatedButton(
               onPressed: () async{
                  await databaseInstance.update(widget.transaksiModel.id!,{
                  'name': nameController.text,
                  'type': _value,
                  'total': totalController.text,
                  // 'created_At': DateTime.now().toString(),
                  'update_At': DateTime.now().toString(),
                 }) ;
                 
                 Navigator.pop(context);

               },
               
              child: Text("Update"))
            ],
          
          ),
        )),
    );
  }
}
