.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3ae0:byte
extern unknown_libname_43:near
extern unknown_libname_92:near
public unknown_libname_87
public unknown_libname_88
public unknown_libname_89
.text segment byte public use32 'CODE'
unknown_libname_87:
push ebp
mov ebp, esp
add esp, 0FFFFFD30h
push ebx
wait
fnstcw word ptr [ebp - 0A4h]
cmp dword ptr ds:[unk_8e3ae0], 0
je short unknown_libname_89
unknown_libname_88:
call near ptr unknown_libname_43
or byte ptr [ebp - 02C8h], 1
and byte ptr [ebp - 02C8h], 0FDh
call near ptr unknown_libname_92
pop ebx
leave
ret
unknown_libname_89:
fst qword ptr [ebp - 086h]
jmp short unknown_libname_88
.text ends
end
