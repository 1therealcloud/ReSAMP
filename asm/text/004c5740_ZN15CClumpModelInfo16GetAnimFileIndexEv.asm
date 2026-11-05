.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CClumpModelInfo16GetAnimFileIndexEv
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo16GetAnimFileIndexEv:
mov eax, dword ptr [ecx + 020h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
