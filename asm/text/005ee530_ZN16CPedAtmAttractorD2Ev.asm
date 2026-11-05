.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorD2Ev:near
extern _ZTV16CPedAtmAttractor:byte
public _ZN16CPedAtmAttractorD2Ev
.text segment byte public use32 'CODE'
_ZN16CPedAtmAttractorD2Ev:
mov dword ptr [ecx], offset _ZTV16CPedAtmAttractor
jmp near ptr _ZN13CPedAttractorD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
