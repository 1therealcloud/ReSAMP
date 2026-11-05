.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPlaceable__SetPositionVector
public loc_4241e5
.text segment byte public use32 'CODE'
CPlaceable__SetPositionVector:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
fld dword ptr [eax]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_4241e5
fstp dword ptr [eax + 030h]
mov eax, dword ptr [ecx + 014h]
fstp dword ptr [eax + 034h]
mov ecx, dword ptr [ecx + 014h]
fstp dword ptr [ecx + 038h]
ret 4
loc_4241e5:
fstp dword ptr [ecx + 4]
fstp dword ptr [ecx + 8]
fstp dword ptr [ecx + 0Ch]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
