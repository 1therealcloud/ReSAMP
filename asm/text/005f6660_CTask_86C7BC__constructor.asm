.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskComplexBeStill@@6B@:byte
extern _ZN12CTaskComplexC2Ev:near
public CTask_86C7BC__constructor
.text segment byte public use32 'CODE'
CTask_86C7BC__constructor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov dword ptr [esi], offset ??_7CTaskComplexBeStill@@6B@
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
