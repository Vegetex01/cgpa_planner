# CGPA Planner

A Flutter GPA/CGPA calculator that will grow into an academic planner.

## Run
    flutter create . --platforms=android,web,windows
    flutter pub get
    flutter test
    flutter run

## Works now
- Add and delete semesters; add, edit and delete courses
- Automatic totals, grades, GPA and unit-weighted CGPA (5-point scale)
- Repeated-course policy, input validation, light and dark themes

Records are **not saved** after the app closes yet.

## Phases
- [x] 1 Architecture and setup
- [ ] 2 Database (Drift)
- [ ] 3 Calculation engine (core done; yearly GPA and custom grading to do)
- [ ] 4 Dashboard and navigation (tab bar done)
- [ ] 5 Course and semester management (basics done)
- [ ] 6 Academic planner
- [ ] 7 Prediction and simulation
- [ ] 8 Analytics and charts
- [ ] 9 Notifications and productivity
- [ ] 10 PDF reports
- [ ] 11 Authentication and cloud sync (Firebase setup notes go here)
- [ ] 12 Advanced features
- [ ] 13 Testing and optimisation
