## Bash-In-the-Box (BItBox)
## Copyright © 2026—2027 Francesco Napoleoni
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


#/**
# * Tools for string manipulation.
# */


########################################


###############
## CONSTANTS ##
###############


####################

## CONSTANTS INITIALIZED AT RUNTIME


########################################


###############
## VARIABLES ##
###############


########################################


###############
## FUNCTIONS ##
###############

#/**
# * Checks for matching substring.
# *
# * Exits with BIB_E_OK if the substring is found at least once, BIB_E_NOK
# * otherwise.
# *
# * This function is implemented as pure Bash code and makes use of wildcards.
# *
# * Syntax: bib.string.contains HAYSTACK NEEDLE
# *
# * @param HAYSTACK the string to be scanned
# * @param NEEDLE the substring to find
# *
# * Exit codes:
# * BIB_E_OK if the substring is found at least once
# * BIB_E_NOK if the substring is not found
# */
function bib.string.contains() {
    local _haystack="${1}"
    local _needle="${2}"
    local -i _status=${BIB_E_OK}
    local -i _position

    (( ${#} < 2 )) && return ${_status}

    _position=$(bib.string.index "${_haystack}" "${_needle}")

    (( _position >= 0 )) || _status=${BIB_E_NOK}
    return ${_status}
}

#/**
# * Finds the first occurrence of a string.
# *
# * This function is heavily inspired by PHP’s strstr(): returns the part of
# * HAYSTACK string starting with the NEEDLE substring.
# *
# * If BEFORE_NEEDLE is set to TRUE, the part of string before the first
# * occurrence of NEEDLE is returned.
# *
# * Syntax: bib.string.strstr HAYSTACK NEEDLE [BEFORE_NEEDLE]
# *
# * @param HAYSTACK the string to scan
# * @param NEEDLE the element to find
# * @param BEFORE_NEEDLE if TRUE, the part of string before the first
# *                      occurrence of NEEDLE is returned. Default: FALSE
# * @return the portion of string if NEEDLE is found
# *
# * Exit codes:
# * * BIB_E_OK if at least one occurrence of NEEDLE is found...
# * * BIB_E_NOK otherwise
# * * BIB_E_ARG if the wrong number of arguments is given
# */
function bib.string.strstr() {
    local _haystack="${1}"
    local _needle="${2}"
    local -i _before_needle=${3:-${BIB_FALSE}}

    [[ ${#} < 2 || -z "${_needle}" ]] && return ${BIB_E_ARG}
    bib.string.contains "${_haystack}" "${_needle}" || return ${BIB_E_NOK}

    if (( _before_needle ))
    then
        echo "${_haystack%%${_needle}*}"
    else
        printf "%s%s" "${_needle}" "${_haystack##*${_needle}}"
    fi

    return ${BIB_E_OK}
}

#/**
# * Returns the position of a substring, if found.
# *
# * Loosely based on similar function in PHP (strpos()), this function looks
# * into HAYSTACK to find the first occurrence of NEEDLE; if it succeeds, the
# * corresponding index (or position, starting from 0) is returned, otherwise
# * -1 is returned.
# *
# * This function is implemented as pure Bash code and makes use of wildcards.
# *
# * Syntax: bib.string.index HAYSTACK NEEDLE
# *
# * @param HAYSTACK the string to scan
# * @param NEEDLE the element to find
# * @return the position of NEEDLE, if found
# *
# * Exit codes:
# * * BIB_E_OK if at least one occurrence of NEEDLE is found...
# * * BIB_E_NOK otherwise.
# */
function bib.string.index() {
    local _haystack="${1}"
    local _needle="${2}"
    local _temp="${_haystack%%"${_needle}"*}"
    local -i _position=-1
    local -i _status=${BIB_E_OK}

    if [[ -z "${_temp}" && -z "${_haystack}" ]]
    then
        _position=0
    elif [[ "${_temp}" != "${_haystack}" ]]
    then
        _position=${#_temp}
    else
        _status=${BIB_E_NOK}
    fi

    printf "%d" ${_position}

    return ${_status}
}


########################################
