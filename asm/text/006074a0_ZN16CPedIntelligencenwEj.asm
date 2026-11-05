.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CPedIntelligence__allocate:near
extern _ZN6CPools23ms_pPedIntelligencePoolE:byte
public _ZN16CPedIntelligencenwEj
.text segment byte public use32 'CODE'
_ZN16CPedIntelligencenwEj:
mov ecx, dword ptr ds:[_ZN6CPools23ms_pPedIntelligencePoolE]
jmp near ptr _CPool_CPedIntelligence__allocate
db 090h,090h,090h,090h,090h
.text ends
end
