.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZTV15CBugstarNetwork:byte
public _ZN15CBugstarNetworkD2Ev
.text segment byte public use32 'CODE'
_ZN15CBugstarNetworkD2Ev:
mov dword ptr [ecx], offset _ZTV15CBugstarNetwork
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
