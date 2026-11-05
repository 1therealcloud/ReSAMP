.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi:near
public _ZN17CVehicleModelInfo23GetOriginalCompPositionER7CVectori
public loc_4c7dff
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo23GetOriginalCompPositionER7CVectori:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [ecx + 01Ch]
push eax
push ecx
call near ptr _ZN15CClumpModelInfo14GetFrameFromIdEP7RpClumpi
add esp, 8
test eax, eax
je short loc_4c7dff
mov edx, dword ptr [eax + 040h]
mov ecx, dword ptr [esp + 4]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 044h]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 048h]
mov dword ptr [ecx + 8], eax
mov al, 1
ret 8
loc_4c7dff:
xor al, al
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
