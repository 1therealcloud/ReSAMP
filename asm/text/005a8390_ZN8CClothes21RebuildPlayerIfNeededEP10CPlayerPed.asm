.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12GetStatValueEt:near
extern _ZN8CClothes13RebuildPlayerEP10CPlayerPedb:near
public _ZN8CClothes21RebuildPlayerIfNeededEP10CPlayerPed
public loc_5a83df
public loc_5a83ea
.text segment byte public use32 'CODE'
_ZN8CClothes21RebuildPlayerIfNeededEP10CPlayerPed:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [ecx + 070h]
push 015h
mov dword ptr [esp + 0Ch], edx
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr [esp + 0Ch]
add esp, 4
fnstsw ax
test ah, 044h
jp short loc_5a83df
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [ecx + 074h]
push 017h
mov dword ptr [esp + 0Ch], edx
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr [esp + 0Ch]
add esp, 4
fnstsw ax
test ah, 044h
jnp short loc_5a83ea
loc_5a83df:
push 0
push esi
call near ptr _ZN8CClothes13RebuildPlayerEP10CPlayerPedb
add esp, 8
loc_5a83ea:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
