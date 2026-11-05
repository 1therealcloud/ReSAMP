.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CEventEscalatorD2Ev:near
extern _ZN6CEventdlEPv:near
public _ZN15CEventEscalatorD0Ev
public loc_602bf8
.text segment byte public use32 'CODE'
_ZN15CEventEscalatorD0Ev:
push esi
mov esi, ecx
call near ptr _ZN15CEventEscalatorD2Ev
test byte ptr [esp + 8], 1
je short loc_602bf8
push esi
call near ptr _ZN6CEventdlEPv
add esp, 4
loc_602bf8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
