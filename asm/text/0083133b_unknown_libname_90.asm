.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unknown_libname_103:near
extern unknown_libname_44:near
extern unknown_libname_91:near
public unknown_libname_90
.text segment byte public use32 'CODE'
unknown_libname_90:
push ebp
mov ebp, esp
add esp, 0FFFFFD30h
push ebx
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr unknown_libname_103
add esp, 8
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
call near ptr unknown_libname_103
add esp, 8
wait
fnstcw word ptr [ebp - 0A4h]
or byte ptr [ebp - 02C8h], 2
mov byte ptr [ebp - 08Fh], 1
call near ptr unknown_libname_44
call near ptr unknown_libname_91
pop ebx
leave
ret
.text ends
end
