add_library(propagate_const INTERFACE)
target_include_directories(
    propagate_const
    INTERFACE $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>)
