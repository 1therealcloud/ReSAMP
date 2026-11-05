.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CPedAttractor__allocate:near
extern _ZN6CPools20ms_pPedAttractorPoolE:byte
public _CPedAttractorPool__allocate
.text segment byte public use32 'CODE'
_CPedAttractorPool__allocate:
mov ecx, dword ptr ds:[_ZN6CPools20ms_pPedAttractorPoolE]
jmp near ptr _CPool_CPedAttractor__allocate
db 090h,090h,090h,090h,090h
.text ends
end
