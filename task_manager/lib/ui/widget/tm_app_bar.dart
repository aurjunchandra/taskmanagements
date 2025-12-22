import 'package:flutter/material.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';
import 'package:task_manager/ui/screens/update_profile_screen.dart';
class TMAppBar extends StatelessWidget implements PreferredSizeWidget{
  const TMAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>UpdateProfileScreen()));
      },
      child: AppBar(
          backgroundColor: Colors.green,
          title: Row(
            children: [
              //Image.asset('assets/images/me.png', width: 30, height: 30,),
              CircleAvatar(),
              SizedBox(width: 8,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Aurjun Mandal',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.white),
                  ),
                  Text('aurjunbiz@gmail.com',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white),
                  )
                ],
              ),
      
            ],
          ),
          actions: [
            IconButton(onPressed: (){
              AuthController.clearUserData();
              Navigator.pushNamedAndRemoveUntil(context, '/Login', (predicate)=>false);
            },
                icon: Icon(Icons.logout))
          ]
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}