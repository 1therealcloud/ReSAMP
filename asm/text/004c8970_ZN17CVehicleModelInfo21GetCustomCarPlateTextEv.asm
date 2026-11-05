.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CVehicleModelInfo21GetCustomCarPlateTextEv
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo21GetCustomCarPlateTextEv:
lea eax, [ecx + 028h]
mov cl, byte ptr [eax]
neg cl
sbb ecx, ecx
and eax, ecx
ret
db 090h,090h,090h,090h
.text ends
end
