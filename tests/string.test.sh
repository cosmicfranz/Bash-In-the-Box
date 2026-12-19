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
    ["extract"]=0
    ["index"]=1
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
