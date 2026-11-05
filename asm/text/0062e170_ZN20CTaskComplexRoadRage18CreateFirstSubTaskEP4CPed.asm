.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej:near
extern g_InterestingEvents:byte
extern random:near
extern sub_629080:near
public _ZN20CTaskComplexRoadRage18CreateFirstSubTaskEP4CPed
public loc_62e17e
public loc_62e1d6
public loc_62e200
public loc_62e211
public loc_62e224
public loc_62e251
public loc_62e260
.text segment byte public use32 'CODE'
_ZN20CTaskComplexRoadRage18CreateFirstSubTaskEP4CPed:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 0Ch]
test eax, eax
jne short loc_62e17e
pop ebx
ret 4
loc_62e17e:
push esi
mov esi, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esi + 058Ch]
test ecx, ecx
je near ptr loc_62e260
mov ecx, dword ptr [esi + 046Ch]
test ch, 1
je near ptr loc_62e260
cmp dword ptr [eax + 0598h], 6
je near ptr loc_62e260
mov eax, dword ptr [esi + 0598h]
cmp eax, 7
jl short loc_62e1d6
cmp eax, 010h
jg short loc_62e1d6
push 07D0h
push 016h
mov ecx, esi
call near ptr _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej
push 016h
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
jmp short loc_62e224
loc_62e1d6:
push 064h
push 0
call near ptr random
add esp, 8
cmp eax, 032h
jge short loc_62e224
push edi
push 064h
push 0
call near ptr random
add esp, 8
cmp eax, 021h
jg short loc_62e200
mov edi, 5
jmp short loc_62e211
loc_62e200:
xor ecx, ecx
cmp eax, 042h
setg cl
lea ecx, [ecx*4 + 2]
mov edi, ecx
loc_62e211:
push 1
push edi
mov ecx, esi
call near ptr _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej
push edi
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
pop edi
loc_62e224:
push esi
push 012h
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
mov edx, dword ptr [ebx + 0Ch]
mov eax, dword ptr [edx + 046Ch]
test ah, 1
mov ecx, ebx
push esi
jne short loc_62e251
push 03E8h
call near ptr sub_629080
pop esi
pop ebx
ret 4
loc_62e251:
push 02C0h
call near ptr sub_629080
pop esi
pop ebx
ret 4
loc_62e260:
pop esi
xor eax, eax
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
