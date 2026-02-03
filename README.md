## Flutter Collections Assignment

This project implements the **Flutter Intern Assignment** screen:

- **Scrollable list** of product collections using an accordion-style UI.
- Each **collection card**:
  - Has a title (e.g. `Collection 1`).
  - Shows a **horizontal row of product images**.
  - Displays a **`+N` overlay** when there are more images than shown in the row.
  - Has **rounded corners and elevation**.
  - Shows an **accordion indicator** for expanded/collapsed state.
- **Accordion behavior**:
  - Tapping a collection expands or collapses it.
  - Only **one collection is expanded** at a time.
  - When expanded, **product images are shown vertically** below the card.
  - Expansion/collapse is **smoothly animated**.
- Uses **Provider** for state management.
- Uses the **Picsum image API** with **pagination (10 images per page)**.

### Project structure

- `lib/main.dart` – App entry point and main screen with the list of collections.
- `lib/models/collection.dart` – `CollectionModel` representing a collection and its images.
- `lib/providers/collection_provider.dart` – Business logic and state (using **Provider**):
  - Initializes 5 sample collections.
  - Fetches images from `https://picsum.photos/v2/list?page=X&limit=10`.
  - Keeps track of **current page**, **images**, and **hasMore** per collection.
  - Ensures only **one collection index** is expanded at any time.
- `lib/widgets/collection_card.dart` – UI for a single collection card:
  - Horizontal image preview row with `+N` overlay.
  - Accordion chevron icon.
  - Animated expansion using `AnimatedCrossFade`.
  - Vertical list of images and a **"Load more images"** button for pagination.

### State management

This app uses **Provider**:

- `CollectionProvider` (a `ChangeNotifier`) holds:
  - List of `CollectionModel` items.
  - Currently expanded collection index.
  - Per-collection pagination state.
- The provider is wired at the top level using `MultiProvider` in `main.dart`.

### Image API & Pagination

- Images are fetched from the **Picsum** API:
  - Endpoint: `https://picsum.photos/v2/list?page=<page>&limit=10`.
  - Each API call returns **10 images** (fulfilling the "10 images per collection" requirement per page).
- Each collection:
  - Starts at page `0` and loads **page 1** initially.
  - "Load more images" loads the **next page (10 more images)**.
  - For demo purposes, each collection is capped at **5 pages** (50 images).

### How to run

1. Ensure you have the **Flutter SDK** installed and configured.
2. From the project root (`assignment` folder), run:

   ```bash
   flutter pub get
   flutter run
   ```

3. The home screen will show the **list of product collections** with the described accordion behavior.                       


