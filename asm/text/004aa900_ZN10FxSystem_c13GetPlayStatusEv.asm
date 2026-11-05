.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10FxSystem_c13GetPlayStatusEv
.text segment byte public use32 'CODE'
_ZN10FxSystem_c13GetPlayStatusEv:
movsx eax, byte ptr [ecx + 050h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
