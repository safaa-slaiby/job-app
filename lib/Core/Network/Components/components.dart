
import 'package:flutter/material.dart';
void navigateTo(context, widget)=> Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => widget,
  ),
);

void navigateAndFinish(context, widget)=> Navigator.pushAndRemoveUntil(
  context,
  MaterialPageRoute(
    builder: (context) => widget,
  ),
  (Route) {
    return
    false;

  }
);


Widget FormInput(
    {
      Function()? onTap,
   // TextEditingController? controller,
     required TextEditingController controller,
      required String label,
      required IconData prefix,
      IconData? suffix,
      Function ? suffixClicked,
      required String? Function(String?) validate,
      required TextInputType type,
      Function(String)? onChange,
      bool hidePassword = false,
      TextInputAction? textInputAction,
    })=> TextFormField(
  textAlignVertical: TextAlignVertical.center,
  onTap: onTap, // safe call
  onChanged: onChange,
      //(){
   // onTap!();

    //  if (onTap!=null){
    // }
 // },
  //onChanged: (value){
   // if(onChange != null){
     // onChange();
  //  }
 // },
  controller: controller,
  decoration: InputDecoration(
    focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: BorderSide(color: Colors.blue)
    ),
    labelText: label,
    labelStyle: TextStyle(color:  Colors.grey),
    border: OutlineInputBorder(),
    prefixIcon: Icon(prefix),
    suffixIcon: suffix != null
        ? IconButton(
      onPressed: () {
        if (suffixClicked != null) suffixClicked!();
      },
      icon: Icon(suffix),
    )
        : null,
  ),


  validator: validate,
  keyboardType: type,
  obscureText:hidePassword,
  textInputAction: textInputAction ?? TextInputAction.next,
);