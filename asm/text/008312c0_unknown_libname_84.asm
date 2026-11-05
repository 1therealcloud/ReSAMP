.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3ae0:byte
extern unknown_libname_44:near
extern unknown_libname_92:near
public unknown_libname_84
public unknown_libname_85
public unknown_libname_86
.text segment byte public use32 'CODE'
unknown_libname_84:
push ebp
mov ebp, esp
add esp, 0FFFFFD30h
push ebx
wait
fnstcw word ptr [ebp - 0A4h]
wait
cmp dword ptr ds:[unk_8e3ae0], 0
je short unknown_libname_86
unknown_libname_85:
call near ptr unknown_libname_44
or byte ptr [ebp - 02C8h], 3
call near ptr unknown_libname_92
pop ebx
leave
ret
unknown_libname_86:
fxch st(1)
fst qword ptr [ebp - 086h]
fxch st(1)
fst qword ptr [ebp - 07Eh]
jmp short unknown_libname_85
.text ends
end
