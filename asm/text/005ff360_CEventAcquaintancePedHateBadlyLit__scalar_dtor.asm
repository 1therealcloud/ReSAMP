.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventAcquaintancePedHateBadlyLit__dtor:near
extern _ZN6CEventdlEPv:near
public CEventAcquaintancePedHateBadlyLit__scalar_dtor
public loc_5ff378
.text segment byte public use32 'CODE'
CEventAcquaintancePedHateBadlyLit__scalar_dtor:
push esi
mov esi, ecx
call near ptr CEventAcquaintancePedHateBadlyLit__dtor
test byte ptr [esp + 8], 1
je short loc_5ff378
push esi
call near ptr _ZN6CEventdlEPv
add esp, 4
loc_5ff378:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
