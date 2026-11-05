.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CPatrolRouteD2Ev:near
extern _ZN12CPatrolRoutedlEPv:near
public _ZN12CPatrolRouteD0Ev
public loc_66ba88
.text segment byte public use32 'CODE'
_ZN12CPatrolRouteD0Ev:
push esi
mov esi, ecx
call near ptr _ZN12CPatrolRouteD2Ev
test byte ptr [esp + 8], 1
je short loc_66ba88
push esi
call near ptr _ZN12CPatrolRoutedlEPv
add esp, 4
loc_66ba88:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
