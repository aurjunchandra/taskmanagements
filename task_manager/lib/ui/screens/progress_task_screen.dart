import 'package:flutter/material.dart';
import 'package:task_manager/ui/screens/task_card.dart';

import '../../data/models/task_model.dart';
import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';
import '../widget/snack_bar.dart';
import '../widget/tm_app_bar.dart';

class ProgressTaskScreen extends StatefulWidget {
  const ProgressTaskScreen({super.key});

  @override
  State<ProgressTaskScreen> createState() => _ProgressTaskScreenState();
}

class _ProgressTaskScreenState extends State<ProgressTaskScreen> {

  List<TaskModel> _progressTaskList = [];
  bool _getProgressTaskProgress = false;

  Future<void> _getAllTasks() async {
    _getProgressTaskProgress = true;
    setState(() {});


    final APIResponse response = await APICaller.getRequest(
      url: Urls.progressTaskUrl,
    );
    _getProgressTaskProgress = false;
    setState(() {});
    List<TaskModel> list = [];

    if (response.isSuccess) {
      for (Map<String, dynamic> jsonData in response.responseData['data']) {
        list.add(TaskModel.fromJson(jsonData));
      }
    } else{
      showSnackBarMessage(context, response.errorMessage.toString());
    }
    _progressTaskList = list;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getAllTasks();
  }

  @override
  Widget build(BuildContext context) {
    return       Scaffold(
      appBar: TMAppBar(),
    body: Visibility(
      visible: _getProgressTaskProgress == false,
      replacement: Center(child: CircularProgressIndicator()),
      child: ListView.separated(
        itemCount: _progressTaskList.length,
        itemBuilder: (context, index) {
          return TaskCard(
            taskModel: _progressTaskList[index],
            cardColor: Colors.blue,
            refreshParent: (){
                _getAllTasks();

            },
          );

        },
        separatorBuilder: (context, index) {
          return SizedBox(height: 5);
        },
      ),
    ),
    );
  }
}
