import json
import os

new_keys = {
  "home_tab": "Home",
  "calendar_tab": "Calendar",
  "insights_tab": "Insights",
  "community_tab": "Community",
  "profile_tab": "Profile",
  "your_cycle_caps": "YOUR CYCLE",
  "day_label": "Day",
  "no_cycle_logged": "No cycle logged",
  "starts_in_days": "Your next period is estimated in {} days.",
  "log_first_period": "Log your first period to start tracking your cycle.",
  "personalized_data": "Personalized with your cycle data",
  "tap_calendar_log": "Tap calendar to log your cycle",
  "your_calendar": "Your calendar",
  "community_title": "Community",
  "community_subtitle": "Share experiences. Learn together. Support other.",
  "community_desc": "Discuss periods, symptoms, self-care, and more.",
  "period_tracker_tagline": "Your cycle, your wellbeing 💖",
  "no_new_notifications": "No new notifications",
  "quick_check_in": "Quick check-in",
  "flow": "Flow",
  "symptoms": "Symptoms",
  "mood": "Mood",
  "edit": "Edit",
  "log": "+ Log",
  "gentle_reminder": "A gentle reminder",
  "gentle_reminder_desc": "Your daily experience matters. Keep tracking to learn more about your own patterns over time.",
  "select_period_start": "Select your period START date.",
  "select_period_end": "Now select your period END date.",
  "period_dates_selected": "Period dates selected. You can save or select a new range.",
  "legend_period": "Period",
  "legend_fertile": "Fertile",
  "legend_ovulation": "Ovulation",
  "legend_next_period": "Next Period",
  "selected_period": "Selected Period",
  "start_date": "Start Date",
  "end_date": "End Date",
  "save_period": "Save Period",
  "your_tracking_history": "Your Tracking History",
  "flow_logged": "Flow Logged",
  "symptoms_logged": "Symptoms Logged",
  "mood_logged": "Mood Logged",
  "symptom_trends": "Symptom Trends",
  "no_symptom_logs": "No symptom logs recorded in this period yet.",
  "mood_history": "Mood History",
  "no_mood_logs": "No mood logs recorded in this period yet.",
  "personal_observations": "Personal Observations",
  "factual_summary": "Factual Summary",
  "avg_cycle_length": "Avg Cycle Length",
  "total_logged": "Total Logged",
  "my_profile": "My Profile",
  "wellness_journey": "Your wellness journey, your way",
  "edit_profile": "Edit profile",
  "average_cycle": "Average cycle",
  "period_duration": "Period duration",
  "personal_information": "Personal information",
  "full_name": "Full name",
  "date_of_birth": "Date of birth",
  "not_added": "Not added",
  "cycle_preferences": "Cycle preferences",
  "manage_cycle_details": "Manage cycle details",
  "account_security": "Account security",
  "manage_signin_details": "Manage your sign-in details",
  "export_my_data": "Export my data",
  "copy_of_records": "Get a copy of your records",
  "personalize_experience": "Personalize your experience",
  "app_lock": "App lock",
  "protect_health_info": "Protect private health information",
  "privacy_controls": "Privacy controls",
  "manage_data_permissions": "Manage your data and permissions",
  "help_faq": "Help & FAQ",
  "get_assistance": "Get assistance and answers",
  "today_checkin": "Today's check-in",
  "daily_wellbeing": "Your daily wellbeing",
  "cycle_predictions": "Cycle Predictions"
}

files = ['en.json', 'bn.json', 'hi.json', 'ur.json']
base_dir = 'assets/translations'

for file in files:
    path = os.path.join(base_dir, file)
    with open(path, 'r', encoding='utf-8') as f:
        data = json.load(f)

    for k, v in new_keys.items():
        if k not in data:
            data[k] = v

    with open(path, 'w', encoding='utf-8') as f:
        json.dump(data, f, indent=2, ensure_ascii=False)
    print('Updated', file)
