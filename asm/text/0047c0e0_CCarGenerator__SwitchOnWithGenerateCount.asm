.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CCarGenerator8SwitchOnEv:near
public CCarGenerator__SwitchOnWithGenerateCount
.text segment byte public use32 'CODE'
CCarGenerator__SwitchOnWithGenerateCount:
push esi
mov esi, ecx
call near ptr _ZN13CCarGenerator8SwitchOnEv
mov ax, word ptr [esp + 8]
mov word ptr [esi + 01Ah], ax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
