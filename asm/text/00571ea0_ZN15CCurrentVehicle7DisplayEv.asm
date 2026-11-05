.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN4CHud14SetVehicleNameEPc:near
extern _ZN5CText3GetEPKc:near
public _ZN15CCurrentVehicle7DisplayEv
public loc_571ec9
.text segment byte public use32 'CODE'
_ZN15CCurrentVehicle7DisplayEv:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_571ec9
movsx eax, word ptr [eax + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
add eax, 032h
push eax
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN4CHud14SetVehicleNameEPc
add esp, 4
ret
loc_571ec9:
push 0
call near ptr _ZN4CHud14SetVehicleNameEPc
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
