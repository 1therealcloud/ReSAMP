.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPlaceable__SetPosition
public loc_420ba5
.text segment byte public use32 'CODE'
CPlaceable__SetPosition:
mov eax, dword ptr [ecx + 014h]
test eax, eax
mov edx, dword ptr [esp + 4]
je short loc_420ba5
mov dword ptr [eax + 030h], edx
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 034h], edx
mov eax, dword ptr [ecx + 014h]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 038h], ecx
ret 0Ch
loc_420ba5:
mov eax, dword ptr [esp + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 0Ch], edx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
