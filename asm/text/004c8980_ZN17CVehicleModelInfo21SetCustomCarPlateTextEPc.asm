.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strncpy:near
public _ZN17CVehicleModelInfo21SetCustomCarPlateTextEPc
public loc_4c899a
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo21SetCustomCarPlateTextEPc:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_4c899a
push 8
push eax
add ecx, 028h
push ecx
call near ptr strncpy
add esp, 0Ch
ret 4
loc_4c899a:
mov byte ptr [ecx + 028h], 0
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
