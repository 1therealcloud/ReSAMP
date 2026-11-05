.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unknown_libname_108:near
public unknown_libname_111
public loc_831b8f
public loc_831bac
.text segment byte public use32 'CODE'
unknown_libname_111:
push eax
mov eax, dword ptr [esp + 0Ch]
and eax, 07FF00000h
cmp eax, 07FF00000h
je short loc_831bac
fnstsw ax
and eax, 03800h
je short loc_831b8f
fld qword ptr [esp + 8]
call near ptr unknown_libname_108
pop eax
ret 8
loc_831b8f:
fxch st(1)
sub esp, 0Ch
fstp tbyte ptr [esp]
fld qword ptr [esp + 014h]
call near ptr unknown_libname_108
fld tbyte ptr [esp]
fxch st(1)
add esp, 0Ch
pop eax
ret 8
loc_831bac:
fdiv qword ptr [esp + 8]
pop eax
ret 8
.text ends
end
