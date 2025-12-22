import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
class PhotoPicker extends StatelessWidget {
  const PhotoPicker({
    super.key, required this.onTab, this.selectedPhoto,
  });

  final VoidCallback onTab;
  final XFile ? selectedPhoto;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTab,
      child: Container(
        width: double.maxFinite,
        height: 50,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5)
        ),
        child: Row(
          children: [
            Container(
              child: Text('Photo',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold
                ),
              ),
              alignment: Alignment.center,
              width: 80,
              height: 50,
              decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomLeft: Radius.circular(10)
                  )
              ),
            ),
            Expanded(
              child: Text(selectedPhoto == null ? "No Photo Selected" : selectedPhoto!.name,
                style: TextStyle(overflow: TextOverflow.ellipsis),
                maxLines: 1,
              ),
            ),


          ],
        ),
      ),
    );
  }
}