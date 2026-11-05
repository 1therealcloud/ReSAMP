.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZTV24CTaskComplexUseAttractor:byte
public _ZN24CTaskComplexUseAttractorD2Ev
.text segment byte public use32 'CODE'
_ZN24CTaskComplexUseAttractorD2Ev:
mov dword ptr [ecx], offset _ZTV24CTaskComplexUseAttractor
jmp near ptr _ZN12CTaskComplexD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
