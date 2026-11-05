.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK16CPedIntelligence14GetEffectInUseEv
.text segment byte public use32 'CODE'
_ZNK16CPedIntelligence14GetEffectInUseEv:
mov eax, dword ptr [ecx + 01B8h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
