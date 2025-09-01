import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../firebase_utils.dart';
import '../model/event_data.dart';
import '../ui/auth/snackbarservice.dart';
import '../ui/home/add_event/widget/date_or_time_widget.dart';
import '../ui/home/tabs/home_tabs/widget/event_tab_item.dart';
import '../ui/home/tabs/manager/app_manager.dart';
import '../ui/home/tabs/widgets/custom_elevated_buttons.dart';
import '../ui/home/tabs/widgets/custom_text_form_field.dart';
import '../utils/app_colors.dart';
import '../utils/app_routes.dart';
import '../utils/app_styles.dart';
import '../providers/app_theme_provider.dart'; // افتراضياً اسم البروفايدر

// مثال لقائمة أسماء وصور الأحداث
List<String> eventsNameList = ['Birthday', 'Meeting', 'Anniversary', 'Party'];

List<String> eventImagesList = [
  'assets/images/birthday.png',
  'assets/images/meeting.png',
  'assets/images/anniversary.png',
  'assets/images/party.png',
];

class EventEditScreen extends StatefulWidget {
  final Event event;

  const EventEditScreen({required this.event, Key? key}) : super(key: key);

  @override
  _EventEditScreenState createState() => _EventEditScreenState();
}

class _EventEditScreenState extends State<EventEditScreen> {
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  String? selectedName;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String? selectedImage;
  int selectedIndex = 0;
  late AppThemeProvider themeProvider;

  @override
  void initState() {
    super.initState();
    themeProvider = Provider.of<AppThemeProvider>(context, listen: false);

    titleController.text = widget.event.title;
    descriptionController.text = widget.event.description;
    selectedName = widget.event.eventName;
    selectedDate = widget.event.dateTime;
    selectedTime = _stringToTimeOfDay(widget.event.time);
    selectedImage = widget.event.image;

    selectedIndex = eventsNameList.indexOf(widget.event.eventName);

    // التأكد من أن selectedIndex قيمة صحيحة ضمن النطاق
    if (selectedIndex == -1) {
      selectedIndex =
          0; // تعيين فهرس افتراضي إذا كانت القيمة غير موجودة في القائمة
    }
  }

  TimeOfDay? _stringToTimeOfDay(String? time) {
    if (time == null) return null;
    final parts = time.split(":");
    if (parts.length != 2) return null;
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }

  Future<void> chooseDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> chooseTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  Future<void> editEvent() async {
    if (formKey.currentState?.validate() == true) {
      final appProvider = Provider.of<AppProvider>(context, listen: false);

      Event event = Event(
        id: widget.event.id,
        image: selectedImage ?? widget.event.image,
        title: titleController.text,
        description: descriptionController.text,
        eventName: selectedName ?? widget.event.eventName,
        dateTime: selectedDate ?? widget.event.dateTime,
        time:
            selectedTime != null
                ? "${selectedTime!.hour}:${selectedTime!.minute}"
                : widget.event.time,
        lat: appProvider.eventLocation?.latitude ?? widget.event.lat,
        long: appProvider.eventLocation?.longitude ?? widget.event.long,
      );

      try {
        await FirebaseUtils.updateEventInFireStore(event);
        SnackBarService.showSuccessMessage("✅ Event updated successfully");
        Navigator.pop(context);
      } catch (e) {
        SnackBarService.showErrorMessage("❌ Failed to update: $e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.primaryLight),
        backgroundColor: AppColors.transparentColor,
        title: Center(
          child: Text(
            AppLocalizations.of(context)!.editevent,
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
                          setState(() {
                            selectedIndex = index;
                            selectedName = eventsNameList[index];
                          });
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
                  hintText: widget.event.title,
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
                  hintText: widget.event.description,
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
                        (context, appProvider, child) => OutlinedButton(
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
                                'location: ${widget.event.lat}, ${widget.event.long}',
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
                  onPressed: editEvent,
                  text: AppLocalizations.of(context)!.editevent,
                ),
                SizedBox(height: height * .02),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
