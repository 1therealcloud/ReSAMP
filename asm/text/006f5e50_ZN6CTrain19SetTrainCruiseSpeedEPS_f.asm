.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
public _ZN6CTrain19SetTrainCruiseSpeedEPS_f
.text segment byte public use32 'CODE'
_ZN6CTrain19SetTrainCruiseSpeedEPS_f:
fld dword ptr [esp + 8]
call near ptr __ftol2
mov ecx, dword ptr [esp + 4]
mov byte ptr [ecx + 03D0h], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
