.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CDummyD2Ev:near
extern _ZTV9CDummyPed:byte
public _ZN9CDummyPedD2Ev
.text segment byte public use32 'CODE'
_ZN9CDummyPedD2Ev:
mov dword ptr [ecx], offset _ZTV9CDummyPed
jmp near ptr _ZN6CDummyD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
