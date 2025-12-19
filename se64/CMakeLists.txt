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
        QML_FILES
        QML_FILES ui/components/AppFrame64.qml
        QML_FILES
        QML_FILES
        QML_FILES ui/pages/Home64.qml
        QML_FILES ui/pages/Template64.qml
        QML_FILES ui/pages/Excel64.qml
        QML_FILES ui/pages/SQL64.qml
        QML_FILES ui/pages/Settings64.qml
        QML_FILES ui/pages/Help64.qml
        QML_FILES
        QML_FILES
        QML_FILES
        QML_FILES ui/pages/components/excel/ExcelMatching64.qml
        QML_FILES
        QML_FILES ui/components/Button64.qml
        SOURCES logic/generator/igenerator.h
        SOURCES logic/reader/ireader.h
        SOURCES logic/reader/excelreader.h logic/reader/excelreader.cpp
        SOURCES logic/storage/storage.h logic/storage/storage.cpp
        SOURCES logic/presenter/factorypresenter.h logic/presenter/factorypresenter.cpp
        SOURCES logic/presenter/excel/pexcel.h logic/presenter/excel/pexcel.cpp
        SOURCES logic/presenter/excel/matching/pexcelmathcing.h logic/presenter/excel/matching/pexcelmathcing.cpp
        QML_FILES ui/pages/components/excel/ExcelRangeColumn64.qml
        QML_FILES ui/components/ComboBox64.qml
        QML_FILES ui/components/TextField64.qml
        QML_FILES ui/pages/components/excel/ExcelAddMatching64.qml
)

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

target_include_directories(appse64 PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}/logic"
    "${CMAKE_CURRENT_SOURCE_DIR}/logic/generator"
    "${CMAKE_CURRENT_SOURCE_DIR}/logic/reader"
    "${CMAKE_CURRENT_SOURCE_DIR}/logic/storage"
    "${CMAKE_CURRENT_SOURCE_DIR}/logic/presenter"
    "${CMAKE_CURRENT_SOURCE_DIR}/logic/presenter/excel"
    "${CMAKE_CURRENT_SOURCE_DIR}/logic/presenter/excel/matching"
)

include(GNUInstallDirs)
install(TARGETS appse64
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
