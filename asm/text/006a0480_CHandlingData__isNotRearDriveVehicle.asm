.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CHandlingData__isNotRearDriveVehicle
.text segment byte public use32 'CODE'
_CHandlingData__isNotRearDriveVehicle:
movzx eax, byte ptr [esp + 4]
imul eax, eax, 0E0h
push ebx
mov bl, byte ptr [eax + ecx*1 + 088h]
xor edx, edx
cmp bl, 052h
setne dl
mov al, dl
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
