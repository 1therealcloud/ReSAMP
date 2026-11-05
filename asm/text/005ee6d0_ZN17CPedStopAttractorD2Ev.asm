.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorD2Ev:near
extern _ZTV17CPedStopAttractor:byte
public _ZN17CPedStopAttractorD2Ev
.text segment byte public use32 'CODE'
_ZN17CPedStopAttractorD2Ev:
mov dword ptr [ecx], offset _ZTV17CPedStopAttractor
jmp near ptr _ZN13CPedAttractorD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
