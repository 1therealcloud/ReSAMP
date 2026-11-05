.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPlayerCommandToGroupGather__dtor:near
extern _ZN6CEventdlEPv:near
public CEventPlayerCommandToGroupGather__scalar_dtor
public loc_6092f8
.text segment byte public use32 'CODE'
CEventPlayerCommandToGroupGather__scalar_dtor:
push esi
mov esi, ecx
call near ptr CEventPlayerCommandToGroupGather__dtor
test byte ptr [esp + 8], 1
je short loc_6092f8
push esi
call near ptr _ZN6CEventdlEPv
add esp, 4
loc_6092f8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
