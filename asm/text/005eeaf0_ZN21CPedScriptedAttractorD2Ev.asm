.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorD2Ev:near
extern _ZTV21CPedScriptedAttractor:byte
public _ZN21CPedScriptedAttractorD2Ev
.text segment byte public use32 'CODE'
_ZN21CPedScriptedAttractorD2Ev:
mov dword ptr [ecx], offset _ZTV21CPedScriptedAttractor
jmp near ptr _ZN13CPedAttractorD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
