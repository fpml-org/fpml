@echo off
rem Author:  Brian Lynn, Gem Soup LLC for ISDA
rem March. 2003
rem copyright ISDA, 2003
rem

rem call all validation for each directory to check examples

rem copy xml files to target locations
call copyxml

rem check each directory
call check-dir eqd
call check-dir eqs
call check-dir ird
call check-dir fx
call check-dir cd
call check-dir msg
call check-dir eqf
call check-dir pr
call check-dir eqvs