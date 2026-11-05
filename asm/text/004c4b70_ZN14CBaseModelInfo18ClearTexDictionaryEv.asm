.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CBaseModelInfo18ClearTexDictionaryEv
.text segment byte public use32 'CODE'
_ZN14CBaseModelInfo18ClearTexDictionaryEv:
mov word ptr [ecx + 0Ah], 0FFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
