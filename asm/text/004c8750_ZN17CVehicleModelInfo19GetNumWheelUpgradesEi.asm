.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo19ms_numWheelUpgradesE:byte
public _ZN17CVehicleModelInfo19GetNumWheelUpgradesEi
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo19GetNumWheelUpgradesEi:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
imul eax, eax, 0Fh
add eax, ecx
movsx eax, word ptr [eax*2 + _ZN17CVehicleModelInfo19ms_numWheelUpgradesE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
