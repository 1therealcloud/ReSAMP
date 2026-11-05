.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern materialRestoreData:byte
public _ZN17CVehicleModelInfo22ResetEditableMaterialsEP7RpClump
public loc_4c8470
public loc_4c8481
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo22ResetEditableMaterialsEP7RpClump:
mov ecx, dword ptr ds:[materialRestoreData]
test ecx, ecx
mov eax, offset materialRestoreData
je short loc_4c8481
nop
loc_4c8470:
mov edx, dword ptr [eax + 4]
add eax, 4
add eax, 4
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax]
test ecx, ecx
jne short loc_4c8470
loc_4c8481:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
