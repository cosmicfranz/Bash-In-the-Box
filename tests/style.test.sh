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
    ["style"]=1
    ["unittest.verbose"]=0
)

source ${BIB_HOME}/bitbox/main.lib.sh conf

bib.include unittest.unittest


bib_unittest_tests=(
    ["style"]=1
)


function test_style() {
    local -a _strings=(
        "Nel mezzo del cammin di nostra vita"
        "/Nel mezzo/ del cammin di nostra vita"
        "/Nel -mezzo/ del- *cammin* di _*nostra*_ vita"
        "&GRN/Nel -mezzo/ del- &LRD*cammin* di _*nostra*_&DEF vita"
    )
    local -a _expected=(
        "Nel mezzo del cammin di nostra vita"
        '\e[3mNel mezzo\e[23m del cammin di nostra vita\e[0m'
        '\e[3mNel \e[9mmezzo\e[23m del\e[29m \e[1mcammin\e[21m di \e[4m\e[1mnostra\e[21m\e[24m vita\e[0m'
        '\e[32m\e[3mNel \e[9mmezzo\e[23m del\e[29m \e[91m\e[1mcammin\e[21m di \e[4m\e[1mnostra\e[21m\e[24m\e[39m vita\e[0m'
    )
    local -i _i
    local _string
    local _status=${BIB_E_OK}

    for ((_i=0; _i<${#_strings[@]}; _i++))
    do
        (( BIB_UNITTEST_VERBOSE )) && time bib.print -n "${_strings[${_i}]}\n"
        (( BIB_UNITTEST_VERBOSE )) && time bib.print "${_strings[${_i}]}\n"
        _string="$(bib.style "${_strings[${_i}]}")"
        bib.unittest.assert -m "Test string $(( _i + 1 ))" eq "${_expected[${_i}]}" "${_string}" || _status=${BIB_E_TESTFAIL}
    done

    return ${_status}
}
