.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6f6cc0:near
public _ZN6CTrain19SetNewTrainPositionEPS_7CVector
public loc_6f716b
.text segment byte public use32 'CODE'
_ZN6CTrain19SetNewTrainPositionEPS_7CVector:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_6f716b
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 030h], edx
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 034h], edx
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 038h], edx
jmp near ptr sub_6f6cc0
loc_6f716b:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], eax
jmp near ptr sub_6f6cc0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
