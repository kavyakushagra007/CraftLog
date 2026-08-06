## 📝 Development Notes

### Approach

I built CraftLog using SwiftUI and SwiftData with a focus on clean architecture, responsive layouts, and offline-first local data storage. The app provides two primary screens: a list of leatherworking projects and an add/edit screen where users can create and modify entries. SwiftData is used to persist data locally, ensuring the application remains fully functional without an internet connection.

### ✅ Completed

- SwiftUI user interface
- Two-screen workflow (List and Add/Edit)
- CRUD operations (Create, Read, Update, Delete)
- Local persistence using SwiftData
- Empty state for first-time users
- Responsive layout tested for different iPhone screen sizes
- Fully functional while offline

### ⏳ Not Completed

The following features were not implemented:

- CloudKit synchronization across devices
- Last synced indicator
  
Because I do not have an active Apple Developer Program membership. CloudKit requires iCloud capabilities, which are only available with a paid Apple Developer account. The application has been built with local persistence using SwiftData, and CloudKit integration can be added once the required developer account is available.

### ⚠️ Known Issues

- Entries are stored locally on the device and do not synchronize across multiple devices.
- Since CloudKit integration was not available, the app cannot display an accurate "Last Synced" timestamp.
