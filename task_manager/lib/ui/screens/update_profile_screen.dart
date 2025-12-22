import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_manager/ui/widget/screen_background.dart';
import 'package:task_manager/ui/widget/tm_app_bar.dart';
import '../widget/photo_picker.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {

  final ImagePicker _imagePicker = ImagePicker();
  XFile? _selectedImage;

  Future<void> _pickImage() async {
    final XFile? image = await _imagePicker.pickImage(source: ImageSource.gallery); //gallery
    if(image!=null){
      _selectedImage = image;
      setState(() {

      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TMAppBar(),
      body: ScreenBackground(child:
      Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 70,),
              Text('Update Profile',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: 30,),
              PhotoPicker(onTab: _pickImage, selectedPhoto: _selectedImage,),
              SizedBox(height: 10,),
              TextFormField(
                  decoration:InputDecoration(
                    hintText: 'Email',
                  )
              ),
              SizedBox(height: 10,),
              TextFormField(
                  decoration:InputDecoration(
                    hintText: 'First Name',
                  )
              ),
              SizedBox(height: 10,),
              TextFormField(
                  decoration:InputDecoration(
                    hintText: 'Last Name',
                  )
              ),
              SizedBox(height: 10,),
              TextFormField(
                  decoration:InputDecoration(
                    hintText: 'Mobile No',
                  )
              ),
              SizedBox(height: 10,),
              TextFormField(
                  decoration:InputDecoration(
                    hintText: 'Password',
                  )
              ),
              SizedBox(height: 10,),

              FilledButton(
                  onPressed: (){ },
                  child: Icon(
                    Icons.arrow_circle_right_outlined,
                    size: 30,)),
              SizedBox(height: 40,),
              Center(
                child: Column(
                  children: [
                    SizedBox(height: 10,),
                    RichText(text: TextSpan(
                        text:("Have an account?  "),
                        children: [
                          TextSpan(
                              text: 'Sign In',
                              style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)
                          )
                        ],
                        style: TextStyle(
                            color: Colors.black,  fontWeight: FontWeight.bold
                        )
                    )
                    )
                  ],
                ),
              ),

            ],
          ),
        ),
      )
      )
    );
  }
}


