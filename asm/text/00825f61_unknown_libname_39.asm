.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __local_unwind2:near
public unknown_libname_39
.text segment byte public use32 'CODE'
unknown_libname_39:
push ebp
mov ecx, dword ptr [esp + 8]
mov ebp, dword ptr [ecx]
mov eax, dword ptr [ecx + 01Ch]
push eax
mov eax, dword ptr [ecx + 018h]
push eax
call near ptr __local_unwind2
add esp, 8
pop ebp
ret 4
.text ends
end
