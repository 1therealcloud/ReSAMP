.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6513a0:near
public CTaskSimpleCarOpenLockedDoorFromOutside__m20
.text segment byte public use32 'CODE'
CTaskSimpleCarOpenLockedDoorFromOutside__m20:
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [ecx + 010h]
mov ecx, dword ptr [ecx + 018h]
push eax
mov eax, dword ptr [esp + 8]
push edx
push eax
call near ptr sub_6513a0
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
