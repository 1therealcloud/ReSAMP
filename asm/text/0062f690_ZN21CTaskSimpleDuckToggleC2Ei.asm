.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZTV21CTaskSimpleDuckToggle:byte
public _ZN21CTaskSimpleDuckToggleC2Ei
.text segment byte public use32 'CODE'
_ZN21CTaskSimpleDuckToggleC2Ei:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 8], eax
mov dword ptr [esi], offset _ZTV21CTaskSimpleDuckToggle
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
