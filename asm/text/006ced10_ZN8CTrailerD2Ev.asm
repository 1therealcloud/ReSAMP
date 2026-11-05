.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobileD2Ev:near
extern _ZTV8CTrailer:byte
public _ZN8CTrailerD2Ev
.text segment byte public use32 'CODE'
_ZN8CTrailerD2Ev:
mov dword ptr [ecx], offset _ZTV8CTrailer
jmp near ptr _ZN11CAutomobileD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
