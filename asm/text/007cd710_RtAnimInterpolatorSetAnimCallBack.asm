.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RtAnimInterpolatorSetAnimCallBack
.text segment byte public use32 'CODE'
_RtAnimInterpolatorSetAnimCallBack:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 010h], ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
