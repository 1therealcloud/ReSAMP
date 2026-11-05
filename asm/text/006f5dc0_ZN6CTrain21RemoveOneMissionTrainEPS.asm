.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
public _ZN6CTrain21RemoveOneMissionTrainEPS_
public loc_6f5dd0
public loc_6f5dee
.text segment byte public use32 'CODE'
_ZN6CTrain21RemoveOneMissionTrainEPS_:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_6f5dee
push edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6f5dd0:
mov edi, dword ptr [esi + 05D4h]
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [eax]
test edi, edi
mov esi, edi
jne short loc_6f5dd0
pop edi
loc_6f5dee:
pop esi
ret
.text ends
end
