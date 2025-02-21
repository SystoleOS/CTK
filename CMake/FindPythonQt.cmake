# FindPythonQt
# ------------
#
# Find PythonQt, a dynamic Python binding for the Qt framework.
#
# This module uses ``PYTHONQT_INSTALL_DIR`` as the primary hint.
#
# Result variables
# ^^^^^^^^^^^^^^^^
#
# This module will set the following variables in your project:
#
# ``PYTHONQT_FOUND``
#   True if PythonQt was found.
#
# ``PYTHONQT_INCLUDE_DIR``
#   The directory containing PythonQt header files (e.g. PythonQt.h).
#
# ``PYTHONQT_LIBRARIES``
#   List of libraries required to link against PythonQt.
#
# ``PYTHONQT_INSTALL_DIR``
#   The PythonQt installation prefix.  Provide this on input as a hint;
#   the module sets it on output to the detected prefix when it was not
#   already defined.
#
# Hint variables
# ^^^^^^^^^^^^^^
#
# ``PYTHONQT_INSTALL_DIR``
#   Preferred installation prefix for PythonQt.
#

include(FindPackageHandleStandardArgs)

find_path(PYTHONQT_INCLUDE_DIR PythonQt.h
  HINTS
    "${PYTHONQT_INSTALL_DIR}"
  PATH_SUFFIXES
    include/PythonQt
    include
  )

find_library(PYTHONQT_LIBRARY
  NAMES PythonQt
  HINTS
    "${PYTHONQT_INSTALL_DIR}"
  PATH_SUFFIXES
    lib
  )

find_package_handle_standard_args(PythonQt
  REQUIRED_VARS PYTHONQT_INCLUDE_DIR PYTHONQT_LIBRARY
  )

if(PYTHONQT_FOUND)
  set(PYTHONQT_LIBRARIES "${PYTHONQT_LIBRARY}")
  if(NOT PYTHONQT_INSTALL_DIR)
    get_filename_component(PYTHONQT_INSTALL_DIR "${PYTHONQT_INCLUDE_DIR}/../.." ABSOLUTE)
  endif()
endif()

mark_as_advanced(PYTHONQT_INCLUDE_DIR PYTHONQT_LIBRARY)
