.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CEventAcquaintancePedHate@@UAE@XZ:near
extern _ZN6CEventdlEPv:near
public ??_GCEventAcquaintancePedHate@@UAEPAXI@Z
public loc_420fc8
.text segment byte public use32 'CODE'
??_GCEventAcquaintancePedHate@@UAEPAXI@Z:
push esi
mov esi, ecx
call near ptr ??1CEventAcquaintancePedHate@@UAE@XZ
test byte ptr [esp + 8], 1
je short loc_420fc8
push esi
call near ptr _ZN6CEventdlEPv
add esp, 4
loc_420fc8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
