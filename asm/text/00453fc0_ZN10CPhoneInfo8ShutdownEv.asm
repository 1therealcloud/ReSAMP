.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10CPhoneInfo8ShutdownEv
.text segment byte public use32 'CODE'
_ZN10CPhoneInfo8ShutdownEv:
mov dword ptr [ecx], 0
mov dword ptr [ecx + 4], 0
ret
db 090h,090h
.text ends
end
