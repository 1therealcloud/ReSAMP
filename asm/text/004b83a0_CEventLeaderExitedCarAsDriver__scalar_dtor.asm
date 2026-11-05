.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventLeaderExitedCarAsDriver__dtor:near
extern _ZN6CEventdlEPv:near
public CEventLeaderExitedCarAsDriver__scalar_dtor
public loc_4b83b8
.text segment byte public use32 'CODE'
CEventLeaderExitedCarAsDriver__scalar_dtor:
push esi
mov esi, ecx
call near ptr CEventLeaderExitedCarAsDriver__dtor
test byte ptr [esp + 8], 1
je short loc_4b83b8
push esi
call near ptr _ZN6CEventdlEPv
add esp, 4
loc_4b83b8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
