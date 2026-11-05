.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxPrimBP_cC2Ev:near
extern _ZTV13FxEmitterBP_c:byte
public _ZN13FxEmitterBP_cC2Ev
.text segment byte public use32 'CODE'
_ZN13FxEmitterBP_cC2Ev:
push esi
mov esi, ecx
call near ptr _ZN10FxPrimBP_cC2Ev
mov dword ptr [esi], offset _ZTV13FxEmitterBP_c
mov byte ptr [esi + 4], 0
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
