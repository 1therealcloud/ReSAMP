.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleDuckD2Ev:near
extern _ZTV33CTaskSimpleDuckWhileShotsWhizzing:byte
public _ZN33CTaskSimpleDuckWhileShotsWhizzingD2Ev
.text segment byte public use32 'CODE'
_ZN33CTaskSimpleDuckWhileShotsWhizzingD2Ev:
mov dword ptr [ecx], offset _ZTV33CTaskSimpleDuckWhileShotsWhizzing
jmp near ptr _ZN15CTaskSimpleDuckD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
