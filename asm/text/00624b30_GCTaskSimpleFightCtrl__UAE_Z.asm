.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskSimpleFightCtrl@@UAE@XZ:near
extern _ZN5CTaskdlEPv:near
public ??_GCTaskSimpleFightCtrl@@UAE@Z
public loc_624b48
.text segment byte public use32 'CODE'
??_GCTaskSimpleFightCtrl@@UAE@Z:
push esi
mov esi, ecx
call near ptr ??1CTaskSimpleFightCtrl@@UAE@XZ
test byte ptr [esp + 8], 1
je short loc_624b48
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_624b48:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
