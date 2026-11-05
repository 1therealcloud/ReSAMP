.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RtAnimInterpolatorSetAnimLoopCallBack
.text segment byte public use32 'CODE'
_RtAnimInterpolatorSetAnimLoopCallBack:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
