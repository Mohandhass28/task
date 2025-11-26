import 'package:flutter/material.dart';
import 'package:flutter_task/core/asset/app_images.dart';
import 'package:flutter_task/core/network/dio_client.dart';
import 'package:flutter_task/core/theme/app_color.dart';
import 'package:flutter_task/presentation/details/page/datails_page.dart';
import 'package:flutter_task/presentation/home/controller/home_Comtroller.dart';
import 'package:flutter_task/presentation/home/model/apiary_user_model.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final homeController = Get.put(HomeComtroller(Get.find<DioClient>()));
    return Scaffold(
      backgroundColor: AppColor.backGroundWhite,

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => DatailsPage(),
            ),
          );
        },
        backgroundColor: AppColor.primaryColor,
        shape: CircleBorder(),
        child: Icon(
          Icons.add,
          size: 30,
        ),
      ),
      body: Obx(() {
        return SingleChildScrollView(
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
                        "Personnel Details List",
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
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Row(
                      spacing: 10,
                      children: [
                        _searchBar(),
                        TextButton(
                          onPressed: () {
                            homeController.search(_searchController.text);
                          },
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll(
                              AppColor.primaryColor,
                            ),
                            minimumSize: WidgetStatePropertyAll(Size(50, 50)),
                          ),
                          child: Text(
                            "Go",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    if (homeController.isLoading.value)
                      Center(child: CircularProgressIndicator()),

                    if (!homeController.isLoading.value)
                      ListView.builder(
                        padding: EdgeInsets.all(0),
                        physics: NeverScrollableScrollPhysics(),

                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return _apiaryUserItem(
                            homeController.filtedApiaryUser[index],
                          );
                        },
                        itemCount: homeController.filtedApiaryUser.length,
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget? _apiaryUserItem(ApiaryUser? data) {
    if (data == null) {
      return null;
    }
    return Container(
      margin: EdgeInsets.only(top: 20),
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            spreadRadius: 6,
            blurRadius: 20,
            offset: const Offset(0, 0),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            spreadRadius: 6,
            blurRadius: 20,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColor.primaryColor,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Center(
                  child: Icon(
                    Icons.people_outline,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  spacing: 4,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            "${data.fullName} ${data.lastName ?? ""}",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: data.isActive
                                ? const Color.fromARGB(255, 192, 251, 194)
                                : const Color.fromARGB(255, 251, 194, 192),
                            border: Border.all(
                              color: data.isActive
                                  ? const Color.fromARGB(
                                      255,
                                      22,
                                      157,
                                      13,
                                    )
                                  : const Color.fromARGB(
                                      255,
                                      157,
                                      37,
                                      13,
                                    ),
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Row(
                              spacing: 6,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(),
                                  child: Icon(
                                    Icons.circle,
                                    size: 8,
                                    color: data.isActive
                                        ? const Color.fromARGB(
                                            255,
                                            22,
                                            157,
                                            13,
                                          )
                                        : const Color.fromARGB(
                                            255,
                                            157,
                                            37,
                                            13,
                                          ),
                                  ),
                                ),
                                Text(
                                  data.isActive ? "Active" : "Inactive",
                                  style: TextStyle(
                                    color: data.isActive
                                        ? const Color.fromARGB(
                                            255,
                                            22,
                                            157,
                                            13,
                                          )
                                        : const Color.fromARGB(
                                            255,
                                            157,
                                            37,
                                            13,
                                          ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          spacing: 5,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.phone,
                              size: 20,
                              color: Colors.grey,
                            ),
                            Text(data.contactNumber ?? ""),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Icon(
                            Icons.circle,
                            size: 8,
                            color: Colors.grey,
                          ),
                        ),
                        Expanded(
                          child: Row(
                            spacing: 5,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.person,
                                size: 22,
                                color: Colors.grey,
                              ),
                              Expanded(
                                child: Text(
                                  overflow: TextOverflow.ellipsis,
                                  data.roleDetails
                                      .map(
                                        (e) => e.role,
                                      )
                                      .join("/"),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Divider(
            color: const Color.fromARGB(101, 158, 158, 158),
          ),
          Row(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(
                Icons.location_on,
                color: Colors.grey,
              ),
              Expanded(
                child: Text(
                  data.address ?? "",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _searchBar() {
    final homeController = Get.find<HomeComtroller>();

    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              spreadRadius: 6,
              blurRadius: 20,
              offset: const Offset(0, 0),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              spreadRadius: 6,
              blurRadius: 20,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          onChanged: (value) {
            if (value.isEmpty) {
              homeController.search("");
            }
          },
          decoration: InputDecoration(
            hintText: "Search",

            hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
            fillColor: Colors.transparent,
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          style: TextStyle(),
        ),
      ),
    );
  }
}
