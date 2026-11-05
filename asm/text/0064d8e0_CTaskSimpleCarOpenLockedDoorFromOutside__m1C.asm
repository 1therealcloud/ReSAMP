.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_64ae00:near
public CTaskSimpleCarOpenLockedDoorFromOutside__m1C
public loc_64d8ee
public loc_64d8f3
public loc_64d904
.text segment byte public use32 'CODE'
CTaskSimpleCarOpenLockedDoorFromOutside__m1C:
mov al, byte ptr [ecx + 8]
test al, al
jne short loc_64d8ee
mov eax, dword ptr [ecx + 010h]
test eax, eax
jne short loc_64d8f3
loc_64d8ee:
mov al, 1
ret 4
loc_64d8f3:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_64d904
mov eax, dword ptr [esp + 4]
push eax
call near ptr sub_64ae00
loc_64d904:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
