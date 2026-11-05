.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_55
public unknown_libname_56
public loc_828e1d
public loc_828e24
.text segment byte public use32 'CODE'
unknown_libname_55:
fxch st(1)
unknown_libname_56:
fstp tbyte ptr [ebp - 09Eh]
fld tbyte ptr [ebp - 09Eh]
test byte ptr [ebp - 097h], 040h
je short loc_828e1d
mov byte ptr [ebp - 090h], 7
jmp short loc_828e24
loc_828e1d:
mov byte ptr [ebp - 090h], 1
loc_828e24:
faddp st(1), st(0)
ret
.text ends
end
