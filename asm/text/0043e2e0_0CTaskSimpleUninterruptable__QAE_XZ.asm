.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleUninterruptable@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
public ??0CTaskSimpleUninterruptable@@QAE@XZ
.text segment byte public use32 'CODE'
??0CTaskSimpleUninterruptable@@QAE@XZ:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esi], offset ??_7CTaskSimpleUninterruptable@@6B@
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
