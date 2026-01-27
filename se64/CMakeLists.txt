cmake_minimum_required(VERSION 3.16)

project(se64 VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTORCC ON)
set(QT_QML_GENERATE_QMLLS_INI ON)
# Set the build output location to a common directory
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/build)
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/build)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/build)

find_package(Qt6 REQUIRED COMPONENTS Quick)
find_package(Qt6 REQUIRED COMPONENTS Core)
find_package(Qt6 REQUIRED COMPONENTS WebSockets)
find_package(Qt6 REQUIRED COMPONENTS Core)
find_package(Qt6 REQUIRED COMPONENTS Core)
find_package(Qt6 REQUIRED COMPONENTS Core)
find_package(Qt6 REQUIRED COMPONENTS Core)
find_package(Qt6 REQUIRED COMPONENTS Core)
find_package(Qt6 REQUIRED COMPONENTS Core)
find_package(Qt6 REQUIRED COMPONENTS Core)
find_package(Qt6 REQUIRED COMPONENTS Core)
find_package(Qt6 REQUIRED COMPONENTS Core)

qt_standard_project_setup(REQUIRES 6.8)

set_source_files_properties(ui/style/Dark64.qml
    PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_executable(appse64
    logic/main.cpp
)

qt_add_qml_module(appse64
    URI se64
    VERSION 1.0
    QML_FILES
        ui/Main.qml
        ui/style/Dark64.qml
    RESOURCES
        RESOURCES res/res.qrc
        QML_FILES ui/components/AppFrame64.qml
        QML_FILES ui/components/Button64.qml
        SOURCES logic/storage/storage.h logic/storage/storage.cpp
        QML_FILES ui/components/ComboBox64.qml
        QML_FILES ui/components/TextField64.qml
        QML_FILES ui/components/MenuItem64.qml
        QML_FILES ui/components/InputBlock64.qml
        QML_FILES ui/components/Tooltip64.qml
        QML_FILES ui/components/Popup64.qml
        QML_FILES ui/pages/home/HomeMain.qml
        SOURCES logic/ws/wsserver.h logic/ws/wsserver.cpp
        SOURCES logic/generator/generator.h logic/generator/generator.cpp
        SOURCES ui/presenters/factorypresenter.h ui/presenters/factorypresenter.cpp
        SOURCES ui/presenters/home/homemainpresenter.h ui/presenters/home/homemainpresenter.cpp
        QML_FILES ui/pages/home/SourceDataMain.qml
        QML_FILES ui/pages/home/MatchingMain.qml
        QML_FILES ui/pages/home/SaveFormatMain.qml
        QML_FILES ui/pages/home/CurrentDataMain.qml
        SOURCES
        SOURCES ui/presenters/home/sourcedatamainpresenter.h ui/presenters/home/sourcedatamainpresenter.cpp
        SOURCES logic/reader/ireader.h logic/reader/ireader.cpp
        SOURCES logic/reader/excelreader.h logic/reader/excelreader.cpp
        QML_FILES ui/components/TextFrame64.qml
        SOURCES ui/presenters/home/matchingmainpresenter.h ui/presenters/home/matchingmainpresenter.cpp
        SOURCES ui/listmodels/matchinglistmodel.h ui/listmodels/matchinglistmodel.cpp
        SOURCES logic/generator/matching.h
)

set(QT_ENABLE_QMLCACHEGEN $<NOT:$<CONFIG:Debug>>)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appse64 PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appse64
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

add_subdirectory(${CMAKE_SOURCE_DIR}/libs/OpenXLSX)

target_link_libraries(appse64
    PRIVATE Qt6::Quick OpenXLSX::OpenXLSX
)
target_link_libraries(appse64 PRIVATE Qt6::Core Qt6::WebSockets)
target_link_libraries(appse64 PRIVATE Qt6::Core)
target_link_libraries(appse64 PRIVATE Qt6::Core)
target_link_libraries(appse64 PRIVATE Qt6::Core)
target_link_libraries(appse64 PRIVATE Qt6::Core)
target_link_libraries(appse64 PRIVATE Qt6::Core)
target_link_libraries(appse64 PRIVATE Qt6::Core)
target_link_libraries(appse64 PRIVATE Qt6::Core)
target_link_libraries(appse64 PRIVATE Qt6::Core)
target_link_libraries(appse64 PRIVATE Qt6::Core)

target_include_directories(appse64 PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}/logic"
    "${CMAKE_CURRENT_SOURCE_DIR}/logic/ws"
    "${CMAKE_CURRENT_SOURCE_DIR}/logic/generator"
    "${CMAKE_CURRENT_SOURCE_DIR}/logic/storage"
    "${CMAKE_CURRENT_SOURCE_DIR}/logic/reader"
    "${CMAKE_CURRENT_SOURCE_DIR}/ui/presenters"
    "${CMAKE_CURRENT_SOURCE_DIR}/ui/presenters/home"
    "${CMAKE_CURRENT_SOURCE_DIR}/ui/listmodels"
)

include(GNUInstallDirs)
install(TARGETS appse64
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
