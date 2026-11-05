.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ClumpCallBack:near
public _RpClumpGetCallBack
.text segment byte public use32 'CODE'
_RpClumpGetCallBack:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 028h]
mov eax, ecx
sub eax, offset _ClumpCallBack
neg eax
sbb eax, eax
and eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
