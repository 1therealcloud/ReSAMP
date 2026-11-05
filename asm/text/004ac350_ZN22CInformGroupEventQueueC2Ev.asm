.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN22CInformGroupEventQueueC2Ev
.text segment byte public use32 'CODE'
_ZN22CInformGroupEventQueueC2Ev:
mov eax, ecx
mov dword ptr [eax], 0
mov dword ptr [eax + 8], 0
mov dword ptr [eax + 0Ch], 0FFFFFFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
