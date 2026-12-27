## Bash-In-the-Box (BItBox)
## Copyright © 2026–2027 Francesco Napoleoni
##
## This file is part of “Bash-In-the-Box”.
##
## “Bash-In-the-Box” is free software: you can redistribute it and/or modify
## it under the terms of the GNU General Public License as published by the
## Free Software Foundation, either version 3 of the License, or (at your
## option) any later version.
##
## “Bash-In-the-Box” is distributed in the hope that it will be useful, but
## WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY
## or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
## more details.
##
## You should have received a copy of the GNU General Public License along with
## “Bash-In-the-Box”. If not, see <https://www.gnu.org/licenses/>.


########################################


declare -A conf=(
    ["interactive"]=1
    ["unittest.verbose"]=0
    ["style"]=0
)

source ${BIB_HOME}/bitbox/main.lib.sh conf

bib.include unittest.unittest
bib.include string


bib_unittest_tests=(
    ["contains"]=1
    ["index"]=1
    ["strstr_matching_1"]=1
    ["strstr_matching_2"]=1
    ["strstr_matching_3"]=1
    ["strstr_matching_4"]=1
    ["strstr_matching_5"]=1
    ["strstr_non_matching_1"]=1
    ["strstr_non_matching_2"]=1
)


function test_contains() {
    local -i _status=${BIB_E_OK}
    local _test_string="Sempre caro mi fu quest’ermo colle, e questa siepe"
    local -A _expected=(
        ["aro m"]=${BIB_E_OK}
        ["colle"]=${BIB_E_OK}
        ["Sempre"]=${BIB_E_OK}
        ["siepe"]=${BIB_E_OK}
        ["sempre"]=${BIB_E_NOK}
        ["quest'ermo"]=${BIB_E_NOK}
        ["ciao"]=${BIB_E_NOK}
    )
    local _substring
    local _predicate
    local _matching
    local _func_status

    for _substring in "${!_expected[@]}"
    do
        _predicate="ok"
        _matching="matching"
        bib.ok ${_expected["${_substring}"]} || {
            _predicate="nok"
            _matching="non-matching"
        }

        bib.string.contains "${_test_string}" "${_substring}"
        _func_status=${?}
        bib.unittest.assert \
            -m "Test ${_matching} substring “${_substring}”" \
            ${_predicate} ${_func_status} \
            || _status=${BIB_E_TESTFAIL}
    done

    bib.string.contains "${_test_string}" ""
    _func_status=${?}
    bib.unittest.assert \
        -m "Test empty substring" \
        ok ${_func_status} \
        || _status=${BIB_E_TESTFAIL}

    bib.string.contains "" ""
    _func_status=${?}
    bib.unittest.assert \
        -m "Test empty substring in empty string" \
        ok ${_func_status} \
        || _status=${BIB_E_TESTFAIL}

    return ${_status}
}


function _test_strstr() {
    local -i _status=${BIB_E_OK}
    local -n _test_data="${1}"
    local _arguments
    local _substring
    local _message
    local -i _func_status
    local _comparison_predicate="eq"
    local _exit_code_predicate="ok"

    printf -v _message "Test needle “%s” in haystack “%s” (flag before_needle = %s)" "${_test_data["needle"]}" "${_test_data["haystack"]}" "${__test_data["flag"]:-absent}"
    _arguments="${_test_data["haystack"]}"
    _arguments+=" ${_test_data["needle"]}"
    [[ -v _test_data["flag"] ]] && _arguments+=" ${_test_data["flag"]}"

    _substring="$(bib.string.strstr ${_arguments})"
    _func_status=${?}

    [[ -v _test_data["neq"] ]] && _comparison_predicate="neq"
    [[ -v _test_data["nok"] ]] && _exit_code_predicate="nok"

    bib.unittest.assert \
        -m "${_message}" \
        "${_comparison_predicate}" "${_test_data["expected"]}" "${_substring}" \
        || _status=${BIB_E_TESTFAIL}

    bib.unittest.assert \
        -m "Test exit code" \
        "${_exit_code_predicate}" ${_func_status} \
        || _status=${BIB_E_TESTFAIL}

    return ${_status}
}


function test_strstr_matching_1() {
    local -A _data=(
        ["haystack"]="usr/lib"
        ["needle"]="/"
        ["expected"]="/lib"
    )

    _test_strstr "_data"
}


function test_strstr_matching_2() {
    local -A _data=(
        ["haystack"]="usr/lib"
        ["needle"]="/"
        ["flag"]=${BIB_FALSE}
        ["expected"]="/lib"
    )

    _test_strstr "_data"
}


function test_strstr_matching_3() {
    local -A _data=(
        ["haystack"]="usr/lib"
        ["needle"]="/"
        ["flag"]=${BIB_TRUE}
        ["expected"]="usr"
    )

    _test_strstr "_data"
}


function test_strstr_matching_4() {
    local -A _data=(
        ["haystack"]="hello"
        ["needle"]="hello"
        ["flag"]=${BIB_FALSE}
        ["expected"]="hello"
    )

    _test_strstr "_data"
}


function test_strstr_matching_5() {
    local -A _data=(
        ["haystack"]="hello"
        ["needle"]="hello"
        ["flag"]=${BIB_TRUE}
        ["expected"]=""
    )

    _test_strstr "_data"
}


function test_strstr_non_matching_1() {
    local -A _data=(
        ["haystack"]="www.google.com"
        ["needle"]="g%h"
        ["expected"]=""
        ["nok"]=${BIB_TRUE}
    )

    _test_strstr "_data"
}


function test_strstr_non_matching_2() {
    local -A _data=(
        ["haystack"]="www.google.com"
        ["needle"]="comX"
        ["expected"]=""
        ["nok"]=${BIB_TRUE}
    )

    _test_strstr "_data"
}


function test_index() {
    local -i _status=${BIB_E_OK}
    local -i _func_status=${BIB_E_OK}
    local _value
    local _test_string="So, 2 + 2 = 4, and Μουσακάς is my favorite greek dish!"
    local _test_empty_string=
    local -i _position
    local -A _expected=(
        ["So"]=0
        ["2"]=4
        ["ά"]=25
    )

    for _value in "${!_expected[@]}"
    do
        _position=$(bib.string.index "${_test_string}" "${_value}")
        _func_status=${?}
        bib.unittest.assert \
            -m "Test value “${_value}”" \
            eq ${_position} ${_expected["${_value}"]} \
            || _status=${BIB_E_TESTFAIL}
        bib.unittest.assert \
            -m "Exit status" \
            ok ${_func_status} \
            || _status=${BIB_E_TESTFAIL}
    done

    _position=$(bib.string.index "${_test_string}" "absent")
    _func_status=${?}
    bib.unittest.assert \
        -m "Test inexistent substring “absent”" \
        eq "-1" ${_position} \
        || _status=${BIB_E_TESTFAIL}
    bib.unittest.assert \
        -m "Exit status" \
        nok ${_func_status} \
        || _status=${BIB_E_TESTFAIL}

    _position=$(bib.string.index "${_test_string}" "")
    bib.unittest.assert \
        -m "Test empty substring in non-empty string" \
        eq 0 ${_position} \
        || _status=${BIB_E_TESTFAIL}

    _position=$(bib.string.index "" "")
    bib.unittest.assert \
        -m "Test empty substring in empty string" \
        eq 0 ${_position} \
        || _status=${BIB_E_TESTFAIL}

    return ${_status}
}
