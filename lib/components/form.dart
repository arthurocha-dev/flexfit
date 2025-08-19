import 'package:flexfit7/utils/size_screen.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class MyFormInput extends StatefulWidget {
  final String titleInput;
  final String subtileInput;
  final IconData iconInput;
  late TextEditingController input;
  MyFormInput({
    super.key,
    required this.iconInput,
    required this.titleInput,
    required this.subtileInput,
    required this.input,
  });

  @override
  State<MyFormInput> createState() => _MyFormInputState();
}

class _MyFormInputState extends State<MyFormInput> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: SizeScreen.heightScreen * 0.15,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: SizeScreen.widthScreen * 0.06),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  widget.titleInput,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Inter',
                    fontSize: SizeScreen.heightScreen * 0.025,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: SizeScreen.widthScreen * 0.9,
            child: TextFormField(
              style: TextStyle(color: Colors.black),

              controller: widget.input,
              decoration: InputDecoration(
                label: Text(widget.subtileInput),
                errorStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Inter',
                  fontSize: SizeScreen.heightScreen * 0.02,
                ),
                filled: true,
                fillColor: Colors.white,
                prefixIcon: Icon(widget.iconInput),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    width: 3,
                    color: Theme.of(context).colorScheme.primary,
                  ),

                  borderRadius: BorderRadius.circular(16),
                ),
              ),

              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.numberWithOptions(
                decimal: false,
                signed: false,
              ),
              validator: (value) {
                if (value == null) {
                  return null;
                }
                for (int x = 0; x < value.length; x++) {
                  if (value[x] == '.' || value[x] == ',') {
                    return 'Não pode valores decimais';
                  }
                }
                return null;
              },
              
            ),
          ),
        ],
      ),
    );
  }
}
