.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _FreeListCreate:near
public __rwFreeListCreate
.text segment byte public use32 'CODE'
__rwFreeListCreate:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
push eax
mov eax, dword ptr [esp + 8]
push 0
push 1
push ecx
push edx
push eax
call near ptr _FreeListCreate
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
