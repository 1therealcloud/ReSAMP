.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillE11eWeaponType:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _sub_5E8830
public loc_5e886c
public loc_5e8885
public loc_5e88c5
.text segment byte public use32 'CODE'
_sub_5E8830:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 046Ch]
mov ecx, dword ptr [esp + 8]
push edi
and eax, 0FFFFFFDFh
lea edi, [esi + 0738h]
mov dword ptr [esi + 073Ch], ecx
mov ecx, dword ptr [edi]
or eax, 010h
test ecx, ecx
mov dword ptr [esi + 046Ch], eax
mov dword ptr [esi + 0748h], 0
je short loc_5e886c
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5e886c:
test dword ptr [esi + 046Ch], 04000000h
mov dword ptr [edi], 0
je short loc_5e8885
and dword ptr [esi + 0528h], 0FFFFFFFBh
loc_5e8885:
movsx edx, byte ptr [esi + 0718h]
imul edx, edx, 01Ch
mov edi, dword ptr [edx + esi*1 + 05A0h]
push edi
mov ecx, esi
call near ptr _ZN4CPed14GetWeaponSkillE11eWeaponType
push eax
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 018h]
shr eax, 1
add esp, 8
test al, 1
mov eax, dword ptr [esi + 0528h]
je short loc_5e88c5
or eax, 4
pop edi
mov dword ptr [esi + 0528h], eax
pop esi
ret 4
loc_5e88c5:
and eax, 0FFFFFFFBh
pop edi
mov dword ptr [esi + 0528h], eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
