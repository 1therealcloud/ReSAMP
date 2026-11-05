.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CMenuManager15ResetHelperTextEv
.text segment byte public use32 'CODE'
_ZN12CMenuManager15ResetHelperTextEv:
mov dword ptr [ecx + 01B18h], 0
mov dword ptr [ecx + 01AECh], 012Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
