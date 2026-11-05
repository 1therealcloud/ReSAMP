.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_57
public loc_828e5c
public loc_828e63
.text segment byte public use32 'CODE'
unknown_libname_57:
fstp tbyte ptr [ebp - 09Eh]
fld tbyte ptr [ebp - 09Eh]
test byte ptr [ebp - 097h], 040h
je short loc_828e5c
fxch st(1)
fstp tbyte ptr [ebp - 09Eh]
fld tbyte ptr [ebp - 09Eh]
test byte ptr [ebp - 097h], 040h
je short loc_828e5c
mov byte ptr [ebp - 090h], 7
jmp short loc_828e63
loc_828e5c:
mov byte ptr [ebp - 090h], 1
loc_828e63:
faddp st(1), st(0)
ret
.text ends
end
