import 'package:Elbarakamarket/auth/auth_util.dart';
import 'package:Elbarakamarket/auth/firebase_user_provider.dart';
import 'package:Elbarakamarket/backend/backend.dart';
import 'package:Elbarakamarket/backend/schema/order_details/order_details_record.dart';
import 'package:Elbarakamarket/backend/schema/order_item/order_item_record.dart';
import 'package:Elbarakamarket/backend/schema/product/product_record.dart';
import 'package:Elbarakamarket/backend/schema/user/user_record.dart';
import 'package:Elbarakamarket/components/default_button.dart';
import 'package:Elbarakamarket/tools/app_state.dart';
import 'package:Elbarakamarket/tools/custom_functions.dart';
import 'package:Elbarakamarket/tools/enums.dart';
import 'package:Elbarakamarket/tools/nav/routes.dart';
import 'package:Elbarakamarket/tools/nav/serializer.dart';
import 'package:Elbarakamarket/tools/nav/theme.dart';
import 'package:Elbarakamarket/tools/size_config.dart';
import 'package:Elbarakamarket/tools/util.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import 'components/header.dart';

class ManageOrders extends StatefulWidget {
  const ManageOrders({super.key});

  @override
  State<ManageOrders> createState() => _ManageOrdersState();
}

class _ManageOrdersState extends State<ManageOrders> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Body(),
    );
  }
}

class Body extends StatefulWidget {
  const Body({
    super.key,
  });

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  String updateStatue = '';
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<AppState>();
    print("#################");
    return SafeArea(
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            CustomAppBar(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      height: SizeConfig().screenHeight / 1.5,
                      child: DefaultTabController(
                        length: 3,
                        initialIndex: 0,
                        child: Column(
                          children: [
                            TabBar(
                              isScrollable: true,
                              labelColor: MyTheme.of(context).primary,
                              unselectedLabelColor:
                                  MyTheme.of(context).grayLight,
                              labelPadding: EdgeInsets.symmetric(
                                  horizontal:
                                      getProportionateScreenWidth(context, 20)),
                              labelStyle:
                                  MyTheme.of(context).titleMedium.copyWith(
                                        fontFamily: 'Outfit',
                                      ),
                              indicatorColor: MyTheme.of(context).primary,
                              indicatorWeight: 3.0,
                              tabs: [
                                Tab(
                                  text: 'pending'.toUpperCase(),
                                ),
                                Tab(
                                  text: 'delivered'.toUpperCase(),
                                ),
                                Tab(
                                  text: 'completed'.toUpperCase(),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: getProportionateScreenWidth(context, 10),
                            ),
                            Expanded(
                              // Use Expanded here to occupy remaining height
                              child: StreamBuilder(
                                  stream: queryOrderDetailsRecord(
                                      queryBuilder: (q) => q.where("user_id",
                                          isEqualTo: currentUserReference)),
                                  builder: (_, snapshot) {
                                    if (snapshot.connectionState ==
                                        ConnectionState.waiting)
                                      return loadingIndicator(context);

                                    if (!snapshot.hasData ||
                                        snapshot.data!.isEmpty)
                                      return Container(
                                        width: MediaQuery.sizeOf(context).width,
                                        height: getProportionateScreenHeight(
                                            context, 300),
                                        child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Container(
                                                width:
                                                    getProportionateScreenWidth(
                                                        context, 100),
                                                height:
                                                    getProportionateScreenHeight(
                                                        context, 100),
                                                decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.all(
                                                            Radius.circular(
                                                                50))),
                                                child: Container(
                                                  padding: EdgeInsets.all(20),
                                                  width: 30,
                                                  height: 30,
                                                  child: SvgPicture.asset(
                                                    'assets/icons/cart.svg',
                                                    color: MyTheme.of(context)
                                                        .primary,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(
                                                height:
                                                    getProportionateScreenHeight(
                                                        context, 20),
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    'You have no pending orders',
                                                    style: MyTheme.of(context)
                                                        .titleMedium
                                                        .copyWith(
                                                            fontFamily:
                                                                'Open Sans',
                                                            color: MyTheme.of(
                                                                    context)
                                                                .primaryText,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                  )
                                                ],
                                              ),
                                              SizedBox(
                                                height:
                                                    getProportionateScreenHeight(
                                                        context, 10),
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      'Your orders will be saved here to access their status at any time',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: MyTheme.of(context)
                                                          .bodyLarge
                                                          .copyWith(
                                                            fontFamily:
                                                                'Open Sans',
                                                            color: MyTheme.of(
                                                                    context)
                                                                .primaryText,
                                                          ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                              SizedBox(
                                                height:
                                                    getProportionateScreenHeight(
                                                        context, 20),
                                              ),
                                              Container(
                                                width: double.infinity,
                                                height:
                                                    getProportionateScreenHeight(
                                                        context, 50),
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 10),
                                                child: DefaultButton(
                                                    text: 'Start Shopping',
                                                    press: () {
                                                      context
                                                          .pushReplacementNamed(
                                                              'NavBarPage',
                                                              queryParameters: {
                                                            'initialPage':
                                                                serializeParam(
                                                              'CategoriesPage',
                                                              ParamType.String,
                                                            ),
                                                          },
                                                              extra: {
                                                            kTransitionInfoKey:
                                                                TransitionInfo(
                                                                    hasTransition:
                                                                        true,
                                                                    duration:
                                                                        250.ms,
                                                                    transitionType:
                                                                        PageTransitionType
                                                                            .bottomToTop)
                                                          });
                                                    }),
                                              ),
                                            ]),
                                      );
                                    final ordersDetails = snapshot.data!
                                        as List<OrderDetailsRecord>;
                                    final orderPending = ordersDetails
                                        .where((o) =>
                                            o.status == OrderStatus.pending)
                                        .toList();
                                    final orderDelivered = ordersDetails
                                        .where((o) =>
                                            o.status == OrderStatus.delivered)
                                        .toList();
                                    final orderCompleted = ordersDetails
                                        .where((o) =>
                                            o.status == OrderStatus.completed)
                                        .toList();
                                    return TabBarView(
                                      physics:
                                          ClampingScrollPhysics(), // Use ClampingScrollPhysics here

                                      children: [
                                        Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    getProportionateScreenWidth(
                                                        context, 10)),
                                            child: Container(
                                                child: ListView.builder(
                                                    itemCount:
                                                        orderPending.length,
                                                    itemBuilder: (_, index) {
                                                      final orderDetPending =
                                                          orderPending[index];

                                                      return FutureBuilder<
                                                              List<
                                                                  OrderItemRecord?>>(
                                                          future: queryOrderItemsRecordOnce(
                                                              queryBuilder: (q) => q.where(
                                                                  'order_details_id',
                                                                  isEqualTo:
                                                                      orderDetPending
                                                                          .ffRef)),
                                                          builder:
                                                              (_, snapshot) {
                                                            if (snapshot
                                                                    .connectionState ==
                                                                ConnectionState
                                                                    .waiting)
                                                              return loadingIndicator(
                                                                  context);

                                                            final orderitems =
                                                                snapshot.data!;

                                                            return Container(
                                                              height: 170,
                                                              child: ListView
                                                                  .builder(
                                                                itemCount:
                                                                    orderitems
                                                                        .length,
                                                                itemBuilder:
                                                                    (_, index) {
                                                                  final item =
                                                                      orderitems[
                                                                          index];
                                                                  return FutureBuilder<
                                                                          ProductRecord?>(
                                                                      future: ProductRecord
                                                                          .getDocumentOnce(item!
                                                                              .productId!),
                                                                      builder:
                                                                          (context,
                                                                              snapshot) {
                                                                        if (snapshot.connectionState ==
                                                                            ConnectionState.waiting)
                                                                          return Container();

                                                                        if (!snapshot
                                                                            .hasData)
                                                                          return Container();

                                                                        final product =
                                                                            snapshot.data;

                                                                        return Container(
                                                                          width:
                                                                              300,
                                                                          height:
                                                                              200,
                                                                          child:
                                                                              Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.end,
                                                                            children: [
                                                                              Row(
                                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                                children: [
                                                                                  Container(width: 100, child: CachedNetworkImage(imageUrl: product!.image!)),
                                                                                  SizedBox(
                                                                                    width: 10,
                                                                                  ),
                                                                                  Column(
                                                                                    children: [
                                                                                      Container(
                                                                                        width: 100,
                                                                                        child: Text(
                                                                                          'title ${product.title!}',
                                                                                          style: TextStyle(fontSize: 18),
                                                                                        ),
                                                                                      ),
                                                                                      Container(
                                                                                        width: 100,
                                                                                        child: Text('price : ${product.price}', style: TextStyle(fontSize: 16)),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                              Form(
                                                                                child: Row(
                                                                                  mainAxisSize: MainAxisSize.max,
                                                                                  mainAxisAlignment: MainAxisAlignment.end,
                                                                                  children: [
                                                                                    Padding(
                                                                                      padding: const EdgeInsets.only(right: 20),
                                                                                      child: Container(
                                                                                        width: 100,
                                                                                        height: 50,
                                                                                        child: DefaultButton(
                                                                                          text: 'Update',
                                                                                          press: () async {
                                                                                            print(updateStatue);
                                                                                            if (updateStatue != "") {
                                                                                              await orderDetPending.reference.update({
                                                                                                'status': updateStatue
                                                                                              });
                                                                                              var user = await UserRecord.getDocumentOnce(orderDetPending.userId!);
                                                                                              sendNotification(user.token!, "Delivered Order", "Admin'has delivered your order");
                                                                                              ScaffoldMessenger.of(context).showSnackBar(
                                                                                                SnackBar(
                                                                                                  backgroundColor: MyTheme.of(context).alternate,
                                                                                                  content: Text(
                                                                                                    'Your order\'ve been delivered by administator with success!',
                                                                                                    style: MyTheme.of(context).bodyMedium.override(fontFamily: 'Roboto', fontSize: 18, fontWeight: FontWeight.bold, color: MyTheme.of(context).primary),
                                                                                                    textAlign: TextAlign.center,
                                                                                                  ),
                                                                                                  duration: Duration(seconds: 3), // Set the duration for the SnackBar
                                                                                                ),
                                                                                              );
                                                                                            }
                                                                                          },
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                    Container(
                                                                                      width: 150,
                                                                                      height: 70,
                                                                                      child: Container(
                                                                                        width: MediaQuery.of(context).size.width,
                                                                                        child: CustomDropDownMenu(
                                                                                            hint: "Select a status",
                                                                                            value: orderDetPending.status!.name,
                                                                                            items: [...OrderStatus.values.map((e) => e.name)],
                                                                                            validator: (value) {
                                                                                              return null;
                                                                                            },
                                                                                            onSaved: (value) {
                                                                                              setState(() {
                                                                                                updateStatue = value!;
                                                                                              });
                                                                                            },
                                                                                            onChange: (_) {}),
                                                                                      ),
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                              )
                                                                            ],
                                                                          ),
                                                                        );
                                                                      });
                                                                },
                                                              ),
                                                            );
                                                          });
                                                    }))),
                                        Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    getProportionateScreenWidth(
                                                        context, 10)),
                                            child: Container(
                                                child: ListView.builder(
                                                    itemCount:
                                                        orderCompleted.length,
                                                    itemBuilder: (_, index) {
                                                      final orderDetCompleted =
                                                          orderCompleted[index];

                                                      return FutureBuilder<
                                                              List<
                                                                  OrderItemRecord?>>(
                                                          future: queryOrderItemsRecordOnce(
                                                              queryBuilder: (q) => q.where(
                                                                  'order_details_id',
                                                                  isEqualTo:
                                                                      orderDetCompleted
                                                                          .ffRef)),
                                                          builder:
                                                              (_, snapshot) {
                                                            if (snapshot
                                                                    .connectionState ==
                                                                ConnectionState
                                                                    .waiting)
                                                              return loadingIndicator(
                                                                  context);

                                                            final orderitems =
                                                                snapshot.data!;

                                                            return Container(
                                                              height: 170,
                                                              child: ListView
                                                                  .builder(
                                                                itemCount:
                                                                    orderitems
                                                                        .length,
                                                                itemBuilder:
                                                                    (_, index) {
                                                                  final item =
                                                                      orderitems[
                                                                          index];
                                                                  return FutureBuilder<
                                                                          ProductRecord?>(
                                                                      future: ProductRecord
                                                                          .getDocumentOnce(item!
                                                                              .productId!),
                                                                      builder:
                                                                          (context,
                                                                              snapshot) {
                                                                        if (snapshot.connectionState ==
                                                                            ConnectionState.waiting)
                                                                          return Container();

                                                                        if (!snapshot
                                                                            .hasData)
                                                                          return Container();

                                                                        final product =
                                                                            snapshot.data;

                                                                        return Container(
                                                                          width:
                                                                              300,
                                                                          height:
                                                                              200,
                                                                          child:
                                                                              Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.end,
                                                                            children: [
                                                                              Row(
                                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                                children: [
                                                                                  Container(width: 100, child: CachedNetworkImage(imageUrl: product!.image!)),
                                                                                  SizedBox(
                                                                                    width: 10,
                                                                                  ),
                                                                                  Column(
                                                                                    children: [
                                                                                      Container(
                                                                                        width: 100,
                                                                                        child: Text(
                                                                                          'title ${product.title!}',
                                                                                          style: TextStyle(fontSize: 18),
                                                                                        ),
                                                                                      ),
                                                                                      Container(
                                                                                        width: 100,
                                                                                        child: Text('price : ${product.price}', style: TextStyle(fontSize: 16)),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        );
                                                                      });
                                                                },
                                                              ),
                                                            );
                                                          });
                                                    }))),
                                        Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    getProportionateScreenWidth(
                                                        context, 10)),
                                            child: Container(
                                                child: ListView.builder(
                                                    itemCount:
                                                        orderDelivered.length,
                                                    itemBuilder: (_, index) {
                                                      final orderDetPending =
                                                          orderDelivered[index];

                                                      return FutureBuilder<
                                                              List<
                                                                  OrderItemRecord?>>(
                                                          future: queryOrderItemsRecordOnce(
                                                              queryBuilder: (q) => q.where(
                                                                  'order_details_id',
                                                                  isEqualTo:
                                                                      orderDetPending
                                                                          .ffRef)),
                                                          builder:
                                                              (_, snapshot) {
                                                            if (snapshot
                                                                    .connectionState ==
                                                                ConnectionState
                                                                    .waiting)
                                                              return loadingIndicator(
                                                                  context);

                                                            final orderitems =
                                                                snapshot.data!;

                                                            return Container(
                                                              height: 170,
                                                              child: ListView
                                                                  .builder(
                                                                itemCount:
                                                                    orderitems
                                                                        .length,
                                                                itemBuilder:
                                                                    (_, index) {
                                                                  final item =
                                                                      orderitems[
                                                                          index];
                                                                  return FutureBuilder<
                                                                          ProductRecord?>(
                                                                      future: ProductRecord
                                                                          .getDocumentOnce(item!
                                                                              .productId!),
                                                                      builder:
                                                                          (context,
                                                                              snapshot) {
                                                                        if (snapshot.connectionState ==
                                                                            ConnectionState.waiting)
                                                                          return Container();

                                                                        if (!snapshot
                                                                            .hasData)
                                                                          return Container();

                                                                        final product =
                                                                            snapshot.data;

                                                                        return Container(
                                                                          width:
                                                                              300,
                                                                          height:
                                                                              200,
                                                                          child:
                                                                              Column(
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.end,
                                                                            children: [
                                                                              Row(
                                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                                children: [
                                                                                  Container(width: 100, child: CachedNetworkImage(imageUrl: product!.image!)),
                                                                                  SizedBox(
                                                                                    width: 10,
                                                                                  ),
                                                                                  Column(
                                                                                    children: [
                                                                                      Container(
                                                                                        width: 100,
                                                                                        child: Text(
                                                                                          'title ${product.title!}',
                                                                                          style: TextStyle(fontSize: 18),
                                                                                        ),
                                                                                      ),
                                                                                      Container(
                                                                                        width: 100,
                                                                                        child: Text('price : ${product.price}', style: TextStyle(fontSize: 16)),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        );
                                                                      });
                                                                },
                                                              ),
                                                            );
                                                          });
                                                    }))),
                                      ],
                                    );
                                  }),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
