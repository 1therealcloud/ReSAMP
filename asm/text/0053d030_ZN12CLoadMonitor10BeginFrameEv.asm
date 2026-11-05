.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CLoadMonitor10BeginFrameEv
.text segment byte public use32 'CODE'
_ZN12CLoadMonitor10BeginFrameEv:
xor eax, eax
mov dword ptr [ecx + 03Ch], eax
mov dword ptr [ecx + 040h], eax
mov dword ptr [ecx + 044h], eax
mov dword ptr [ecx + 048h], eax
mov dword ptr [ecx], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
