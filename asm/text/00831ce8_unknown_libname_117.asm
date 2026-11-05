.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unknown_libname_109:near
public unknown_libname_117
public loc_831cff
.text segment byte public use32 'CODE'
unknown_libname_117:
push eax
fnstsw ax
and eax, 03800h
je short loc_831cff
fild dword ptr [esp + 8]
call near ptr unknown_libname_109
pop eax
ret 4
loc_831cff:
fxch st(1)
sub esp, 0Ch
fstp tbyte ptr [esp]
fild dword ptr [esp + 014h]
call near ptr unknown_libname_109
fld tbyte ptr [esp]
fxch st(1)
add esp, 0Ch
pop eax
ret 4
.text ends
end
