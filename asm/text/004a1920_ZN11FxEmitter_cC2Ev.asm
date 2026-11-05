.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8FxPrim_cC2Ev:near
extern _ZTV11FxEmitter_c:byte
public _ZN11FxEmitter_cC2Ev
.text segment byte public use32 'CODE'
_ZN11FxEmitter_cC2Ev:
push esi
mov esi, ecx
call near ptr _ZN8FxPrim_cC2Ev
mov dword ptr [esi], offset _ZTV11FxEmitter_c
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
