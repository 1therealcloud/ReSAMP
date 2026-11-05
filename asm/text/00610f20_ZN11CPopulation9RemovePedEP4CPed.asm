.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
public _ZN11CPopulation9RemovePedEP4CPed
public loc_610f3a
.text segment byte public use32 'CODE'
_ZN11CPopulation9RemovePedEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
add esp, 4
test esi, esi
je short loc_610f3a
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_610f3a:
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
