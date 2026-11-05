.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed17AttachPedToEntityEP7CEntity7CVectortf11eWeaponType:near
public _ZN4CPed15AttachPedToBikeEP7CEntity7CVectortff11eWeaponType
public loc_5e7ea1
.text segment byte public use32 'CODE'
_ZN4CPed15AttachPedToBikeEP7CEntity7CVectortff11eWeaponType:
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 014h]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push eax
mov esi, ecx
mov ecx, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 018h]
push edx
mov edx, dword ptr [esp + 020h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
push edi
mov ecx, esi
call near ptr _ZN4CPed17AttachPedToEntityEP7CEntity7CVectortf11eWeaponType
test eax, eax
jne short loc_5e7ea1
pop edi
pop esi
ret 020h
loc_5e7ea1:
mov edx, dword ptr [esp + 024h]
mov eax, edi
pop edi
mov dword ptr [esi + 0780h], edx
pop esi
ret 020h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
