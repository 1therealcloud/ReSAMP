.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarGenerator__SetLicensePlate:near
extern unk_c279d8:byte
public _sub_479D70
.text segment byte public use32 'CODE'
_sub_479D70:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push eax
push ecx
mov ecx, offset unk_c279d8
call near ptr CCarGenerator__SetLicensePlate
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
