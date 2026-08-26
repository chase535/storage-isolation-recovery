if(NOT DEFINED READELF OR NOT EXISTS "${READELF}")
    message(FATAL_ERROR "READELF does not identify an executable file: ${READELF}")
endif()
if(NOT DEFINED ELF_FILE OR NOT EXISTS "${ELF_FILE}")
    message(FATAL_ERROR "ELF_FILE does not identify a built ELF: ${ELF_FILE}")
endif()
if(NOT DEFINED MIN_LOAD_ALIGNMENT)
    message(FATAL_ERROR "MIN_LOAD_ALIGNMENT is required")
endif()

execute_process(
    COMMAND "${READELF}" -lW "${ELF_FILE}"
    RESULT_VARIABLE readelf_status
    OUTPUT_VARIABLE program_headers
    ERROR_VARIABLE readelf_error
)
if(NOT readelf_status EQUAL 0)
    message(FATAL_ERROR "readelf failed for ${ELF_FILE}: ${readelf_error}")
endif()

string(REPLACE "\n" ";" header_lines "${program_headers}")
set(load_segment_count 0)
foreach(header_line IN LISTS header_lines)
    string(STRIP "${header_line}" header_line)
    if(NOT header_line MATCHES "^LOAD[ \t]")
        continue()
    endif()
    math(EXPR load_segment_count "${load_segment_count} + 1")
    if(NOT header_line MATCHES "0x([0-9a-fA-F]+)$")
        message(FATAL_ERROR
            "cannot parse PT_LOAD alignment for ${ELF_FILE}: ${header_line}")
    endif()
    set(load_alignment "0x${CMAKE_MATCH_1}")
    math(EXPR load_alignment_decimal "${load_alignment}")
    if(load_alignment_decimal LESS MIN_LOAD_ALIGNMENT)
        message(FATAL_ERROR
            "${ELF_FILE} has PT_LOAD alignment ${load_alignment}; "
            "Android 15+ 16 KiB devices require at least 0x4000")
    endif()
endforeach()

if(load_segment_count EQUAL 0)
    message(FATAL_ERROR "no PT_LOAD segments found in ${ELF_FILE}")
endif()
