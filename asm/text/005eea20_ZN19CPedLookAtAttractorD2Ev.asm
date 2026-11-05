.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorD2Ev:near
extern _ZTV19CPedLookAtAttractor:byte
public _ZN19CPedLookAtAttractorD2Ev
.text segment byte public use32 'CODE'
_ZN19CPedLookAtAttractorD2Ev:
mov dword ptr [ecx], offset _ZTV19CPedLookAtAttractor
jmp near ptr _ZN13CPedAttractorD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
