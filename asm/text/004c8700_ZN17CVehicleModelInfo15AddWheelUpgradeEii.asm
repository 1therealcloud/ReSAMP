.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo16ms_upgradeWheelsE:byte
extern _ZN17CVehicleModelInfo19ms_numWheelUpgradesE:byte
public _ZN17CVehicleModelInfo15AddWheelUpgradeEii
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo15AddWheelUpgradeEii:
mov eax, dword ptr [esp + 4]
mov edx, eax
imul edx, edx, 0Fh
xor ecx, ecx
mov cx, word ptr [eax*2 + _ZN17CVehicleModelInfo16ms_upgradeWheelsE]
push esi
movsx esi, cx
add edx, esi
mov si, word ptr [esp + 0Ch]
inc ecx
mov word ptr [edx*2 + _ZN17CVehicleModelInfo19ms_numWheelUpgradesE], si
mov word ptr [eax*2 + _ZN17CVehicleModelInfo16ms_upgradeWheelsE], cx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
