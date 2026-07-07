find_package(GTest REQUIRED)

add_executable(camera_client_tests
    test_main.cpp
)

target_link_libraries(camera_client_tests PRIVATE GTest::gtest_main)

add_test(NAME camera_client_tests COMMAND camera_client_tests)
