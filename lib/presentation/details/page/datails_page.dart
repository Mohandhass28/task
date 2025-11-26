import 'package:flutter/material.dart';
import 'package:flutter_task/core/asset/app_images.dart';
import 'package:flutter_task/core/network/dio_client.dart';
import 'package:flutter_task/core/theme/app_color.dart';
import 'package:flutter_task/presentation/details/controller/details_controller.dart';
import 'package:flutter_task/presentation/details/widget/inputFieldWidget/input_field_widfet.dart';
import 'package:get/get.dart';

class DatailsPage extends StatefulWidget {
  const DatailsPage({super.key});

  @override
  State<DatailsPage> createState() => _DatailsPageState();
}

class _DatailsPageState extends State<DatailsPage> {
  final TextEditingController _fullName = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _suburb = TextEditingController();
  final TextEditingController _state = TextEditingController();
  final TextEditingController _pincode = TextEditingController();
  final TextEditingController _contactNumber = TextEditingController();
  final TextEditingController _note = TextEditingController();

  bool _colonyOwner = false;
  bool _chemApplicator = false;
  bool _landOwner = false;
  bool _status = false;
  @override
  Widget build(BuildContext context) {
    final detailsController = Get.put(
      DetailsController(api: Get.find<DioClient>()),
    );
    return Scaffold(
      backgroundColor: AppColor.backGroundWhite,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              constraints: BoxConstraints(
                minHeight: 200,
              ),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    AppAssets.styleImages,
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  children: [
                    SizedBox(
                      height: 60,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.grid_view),
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(
                              Colors.white,
                            ),
                            padding: WidgetStatePropertyAll(
                              EdgeInsetsGeometry.all(12),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.person),
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(
                              Colors.white,
                            ),
                            padding: WidgetStatePropertyAll(
                              EdgeInsetsGeometry.all(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Personnel Details",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 20,
                children: [
                  InputFieldWidfet(
                    title: "Full Name",
                    controller: _fullName,
                  ),
                  InputFieldWidfet(
                    title: "Address",
                    controller: _address,
                  ),
                  InputFieldWidfet(
                    title: "Suburb",
                    controller: _suburb,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: InputFieldWidfet(
                          title: "State",
                          controller: _state,
                        ),
                      ),
                      Expanded(
                        child: InputFieldWidfet(
                          title: "Post code",
                          controller: _pincode,
                        ),
                      ),
                    ],
                  ),
                  InputFieldWidfet(
                    title: "Contact number",
                    controller: _contactNumber,
                  ),
                  _roleWidget(),
                  InputFieldWidfet(
                    title: "Additional Notes",
                    controller: _note,
                    maxLines: 8,
                  ),
                  _statusWidget(),
                ],
              ),
            ),
            SizedBox(
              height: 30,
            ),

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 50,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      const Color.fromARGB(128, 224, 221, 221),
                    ),
                    minimumSize: WidgetStatePropertyAll(Size(150, 60)),
                  ),
                  child: Text(
                    "CANCEL",
                    style: TextStyle(fontSize: 18, color: Colors.black),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    await detailsController.uploadData(
                      address: _address.text,
                      contact_number: _contactNumber.text,
                      first_name: _fullName.text,
                      postcode: _pincode.text,
                      state: _state.text,
                      suburb: _suburb.text,
                      role_ids: _colonyOwner
                          ? 1
                          : _chemApplicator
                          ? 2
                          : _landOwner
                          ? 3
                          : 0,
                      status: _status ? 1 : 0,
                    );
                    Navigator.of(context).pop();
                  },
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      AppColor.primaryColor,
                    ),
                    minimumSize: WidgetStatePropertyAll(Size(150, 60)),
                  ),
                  child: Text(
                    "SAVE",
                    style: TextStyle(fontSize: 18, color: Colors.black),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 50,
            ),
          ],
        ),
      ),
    );
  }

  Widget _roleWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          "Role",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Checkbox(
                    activeColor: AppColor.primaryColor,
                    value: _colonyOwner,
                    onChanged: (value) {
                      setState(() {
                        _colonyOwner = !_colonyOwner;
                      });
                    },
                  ),
                  Text(
                    "Colony Owner",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Checkbox(
                    activeColor: AppColor.primaryColor,
                    value: _chemApplicator,
                    onChanged: (value) {
                      setState(() {
                        _chemApplicator = !_chemApplicator;
                      });
                    },
                  ),
                  Text(
                    "Chem Applicator",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Checkbox(
                    activeColor: AppColor.primaryColor,
                    value: _landOwner,
                    onChanged: (value) {
                      setState(() {
                        _landOwner = !_landOwner;
                      });
                    },
                  ),
                  Text(
                    "Land Owner",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _statusWidget() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Status",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          Switch.adaptive(
            trackColor: _status
                ? WidgetStatePropertyAll(Colors.green)
                : WidgetStatePropertyAll(
                    const Color.fromARGB(255, 246, 142, 142),
                  ),
            inactiveThumbColor: Colors.white,

            trackOutlineColor: WidgetStatePropertyAll(Colors.transparent),
            value: _status,
            onChanged: (value) {
              setState(() {
                _status = !_status;
              });
            },
          ),
        ],
      ),
    );
  }
}
