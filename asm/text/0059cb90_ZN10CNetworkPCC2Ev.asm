.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV10CNetworkPC:byte
public _ZN10CNetworkPCC2Ev
.text segment byte public use32 'CODE'
_ZN10CNetworkPCC2Ev:
mov eax, ecx
mov dword ptr [eax], offset _ZTV10CNetworkPC
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
