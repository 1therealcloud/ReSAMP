.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13FxEmitterBP_cD2Ev:near
extern _ZdlPv:near
public _ZN13FxEmitterBP_cD0Ev
public loc_4a2b38
.text segment byte public use32 'CODE'
_ZN13FxEmitterBP_cD0Ev:
push esi
mov esi, ecx
call near ptr _ZN13FxEmitterBP_cD2Ev
test byte ptr [esp + 8], 1
je short loc_4a2b38
push esi
call near ptr _ZdlPv
add esp, 4
loc_4a2b38:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
