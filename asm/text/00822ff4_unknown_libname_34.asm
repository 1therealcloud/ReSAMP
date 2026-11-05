.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _strcmp:near
public unknown_libname_34
.text segment byte public use32 'CODE'
unknown_libname_34:
mov eax, dword ptr [esp + 4]
add ecx, 9
push ecx
add eax, 9
push eax
call near ptr _strcmp
neg eax
pop ecx
sbb eax, eax
pop ecx
neg eax
ret 4
.text ends
end
