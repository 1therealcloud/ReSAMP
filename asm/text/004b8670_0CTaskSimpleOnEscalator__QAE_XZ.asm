.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0_7CTaskSimpleOnEscalator@@6B@:byte
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
public ??0CTaskSimpleOnEscalator@@QAE@XZ
.text segment byte public use32 'CODE'
??0CTaskSimpleOnEscalator@@QAE@XZ:
push esi
push 041000000h
push 0
push 1
push 0
mov esi, ecx
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov dword ptr [esi], offset ??0_7CTaskSimpleOnEscalator@@6B@
mov eax, esi
pop esi
ret
db 090h,090h,090h
.text ends
end
