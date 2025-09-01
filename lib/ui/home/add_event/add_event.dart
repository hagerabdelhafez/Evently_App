import 'package:event_planning_app/firebase_utils.dart';
import 'package:event_planning_app/model/event_data.dart';
import 'package:event_planning_app/providers/app_theme_provider.dart';
import 'package:event_planning_app/providers/event_list_provider.dart';
import 'package:event_planning_app/ui/home/add_event/widget/date_or_time_widget.dart';
import 'package:event_planning_app/ui/home/tabs/home_tabs/widget/event_tab_item.dart';
import 'package:event_planning_app/ui/home/tabs/manager/app_manager.dart';
import 'package:event_planning_app/ui/home/tabs/widgets/custom_elevated_buttons.dart';
import 'package:event_planning_app/ui/home/tabs/widgets/custom_text_form_field.dart';
import 'package:event_planning_app/utils/app_assets.dart';
import 'package:event_planning_app/utils/app_colors.dart';
import 'package:event_planning_app/utils/app_routes.dart';
import 'package:event_planning_app/utils/app_styles.dart';
import 'package:event_planning_app/utils/toast_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class AddEvent extends StatefulWidget {
  const AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  int selectedIndex = 0;
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String selectedImage = '';
  String selectedName = '';
  late EventListProvider eventListProvider;
  late AppProvider appProvider;

  var formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    AppProvider appProvider = Provider.of<AppProvider>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    eventListProvider = Provider.of<EventListProvider>(context);

    List<String> eventsNameList = [
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.workshop,
      AppLocalizations.of(context)!.bookClub,
      AppLocalizations.of(context)!.exhibition,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,
    ];

    List<String> eventImagesList = [
      AppAssets.sport,
      AppAssets.birthday,
      AppAssets.meeting,
      AppAssets.gaming,
      AppAssets.workshop,
      AppAssets.book,
      AppAssets.exhibition,
      AppAssets.holiday,
      AppAssets.eating,
    ];

    selectedImage = eventImagesList[selectedIndex];
    selectedName = eventsNameList[selectedIndex];

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.primaryLight),
        backgroundColor: AppColors.transparentColor,
        title: Center(
          child: Text(
            AppLocalizations.of(context)!.createEvent,
            style: AppStyles.bold14primary,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * .04),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Image.asset(eventImagesList[selectedIndex]),
                ),
                SizedBox(height: height * .02),
                SizedBox(
                  height: height * .04,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          selectedIndex = index;
                          setState(() {});
                        },
                        child: EventTabItem(
                          selectedTextStyle:
                              Theme.of(context).textTheme.headlineSmall,
                          unSelectedTextStyle:
                              Theme.of(context).textTheme.headlineMedium,
                          borderColor: AppColors.primaryLight,
                          isSelected: selectedIndex == index,
                          eventName: eventsNameList[index],
                          selectedBgColor: AppColors.primaryLight,
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(width: width * .02);
                    },
                    itemCount: eventsNameList.length,
                  ),
                ),
                SizedBox(height: height * .02),
                Text(
                  AppLocalizations.of(context)!.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: height * .01),
                CustomTextFormField(
                  controller: titleController,
                  borderSideColor:
                      themeProvider.appTheme == ThemeMode.dark
                          ? AppColors.primaryLight
                          : AppColors.greyColor,
                  hintText: AppLocalizations.of(context)!.eventTitle,
                  hintStyle: AppStyles.medium16Gray,
                  prefixIcon: Icon(Icons.edit_calendar_rounded),
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please enter title';
                    }
                    return null;
                  },
                ),
                SizedBox(height: height * .01),
                Text(
                  AppLocalizations.of(context)!.description,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: height * .01),
                CustomTextFormField(
                  controller: descriptionController,
                  borderSideColor:
                      themeProvider.appTheme == ThemeMode.dark
                          ? AppColors.primaryLight
                          : AppColors.greyColor,
                  hintText: AppLocalizations.of(context)!.eventDescription,
                  hintStyle: AppStyles.medium16Gray,
                  maxLines: 5,
                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please enter description';
                    }
                    return null;
                  },
                ),
                SizedBox(height: height * .02),
                DateOrTime(
                  iconColor: Theme.of(context).dividerColor,
                  iconDateOrTime: Icons.calendar_month_outlined,
                  textDateOrTime: AppLocalizations.of(context)!.eventDate,
                  chooseDateOrTime:
                      selectedDate == null
                          ? AppLocalizations.of(context)!.chooseDate
                          : '${selectedDate?.day}/${selectedDate?.month}/${selectedDate?.year}',
                  onChooseClicked: chooseDate,
                ),
                DateOrTime(
                  iconColor: Theme.of(context).dividerColor,
                  iconDateOrTime: Icons.access_time,
                  textDateOrTime: AppLocalizations.of(context)!.eventTime,
                  chooseDateOrTime:
                      selectedTime == null
                          ? AppLocalizations.of(context)!.chooseTime
                          : '${selectedTime?.hour}:${selectedTime?.minute}',
                  onChooseClicked: chooseTime,
                ),
                SizedBox(height: height * .02),
                Text(
                  AppLocalizations.of(context)!.location,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: height * .02),
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: height * .01,
                    horizontal: width * .01,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.primaryLight, width: 1),
                  ),
                  child: Consumer<AppProvider>(
                    builder:
                        (BuildContext context, Provider, child) =>
                            OutlinedButton(
                              onPressed: () {
                                Navigator.of(
                                  context,
                                ).pushNamed(AppRoutes.pickMapRouteName);
                              },
                              child: Row(
                                children: [
                                  Container(
                                    margin: EdgeInsets.symmetric(
                                      horizontal: width * .02,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: AppColors.primaryLight,
                                    ),
                                    padding: EdgeInsets.all(8),
                                    child: Icon(
                                      Icons.location_disabled,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    AppLocalizations.of(
                                      context,
                                    )!.chooseEventLocation,

                                    style: AppStyles.medium16Primary,
                                  ),
                                  Spacer(),
                                  Icon(
                                    Icons.arrow_forward_ios,
                                    color: AppColors.primaryLight,
                                  ),
                                ],
                              ),
                            ),
                  ),
                ),
                SizedBox(height: height * .02),
                CustomElevatedButtons(
                  onPressed: addEvent,
                  text: AppLocalizations.of(context)!.addEvent,
                ),
                SizedBox(height: height * .02),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void chooseDate() async {
    var chooseDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 365)),
    );
    selectedDate = chooseDate;
    setState(() {});
  }

  void chooseTime() async {
    var chooseTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    selectedTime = chooseTime;
    setState(() {});
  }

  void addEvent() {
    if (formKey.currentState?.validate() == true) {
      Event event = Event(
        image: selectedImage,
        title: titleController.text,
        description: descriptionController.text,
        eventName: selectedName,
        dateTime: selectedDate!,
        time:
            selectedTime != null
                ? "${selectedTime!.hour}:${selectedTime!.minute}"
                : "",
      );

      FirebaseUtils.addEventToFireStore(event).timeout(
        Duration(milliseconds: 500),
        onTimeout: () {
          ToastUtils.toastMsg(
            msg: 'Event added successfully',
            backGround: AppColors.primaryLight,
            textColor: AppColors.whiteColor,
          );
          eventListProvider.getAllEvents();
          Navigator.pop(context);
        },
      );
    }
  }
}
