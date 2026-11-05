.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN4CPed23DoWeHaveWeaponAvailableE11eWeaponType:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern _ZNK8CVehicle11IsOnItsSideEv:near
extern _ZNK8CVehicle12IsUpsideDownEv:near
extern sub_68cf80:near
public CTaskComplexArrestPed__m24
public loc_6907ae
public loc_69081a
public loc_690832
public loc_690836
public loc_69083b
public loc_69084d
public loc_69087f
public loc_690894
public loc_6908a9
.text segment byte public use32 'CODE'
CTaskComplexArrestPed__m24:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 010h]
test eax, eax
jne short loc_6907ae
pop edi
ret 4
loc_6907ae:
mov byte ptr [edi + 0Ch], 0
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je near ptr loc_6908a9
mov eax, dword ptr [eax + 058Ch]
cmp dword ptr [eax + 0590h], 9
je near ptr loc_690894
mov ecx, dword ptr [eax + 0594h]
cmp ecx, 2
je near ptr loc_690894
cmp ecx, 5
jne short loc_69084d
push esi
mov esi, dword ptr [esp + 0Ch]
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
lea ecx, [eax + esi*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
je short loc_69083b
push 019h
mov ecx, esi
call near ptr _ZN4CPed23DoWeHaveWeaponAvailableE11eWeaponType
test al, al
mov ecx, esi
je short loc_69081a
push 019h
jmp short loc_690836
loc_69081a:
push 016h
call near ptr _ZN4CPed23DoWeHaveWeaponAvailableE11eWeaponType
test al, al
jne short loc_690832
push 0
push 0Ah
push 016h
mov ecx, esi
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
loc_690832:
push 016h
mov ecx, esi
loc_690836:
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
loc_69083b:
push esi
push 03EBh
mov ecx, edi
call near ptr sub_68cf80
pop esi
pop edi
ret 4
loc_69084d:
mov ecx, eax
call near ptr _ZNK8CVehicle12IsUpsideDownEv
test al, al
jne short loc_69087f
mov ecx, dword ptr [edi + 010h]
mov ecx, dword ptr [ecx + 058Ch]
call near ptr _ZNK8CVehicle11IsOnItsSideEv
test al, al
jne short loc_69087f
mov edx, dword ptr [esp + 8]
push edx
push 02D2h
mov ecx, edi
call near ptr sub_68cf80
pop edi
ret 4
loc_69087f:
mov eax, dword ptr [esp + 8]
push eax
push 03EBh
mov ecx, edi
call near ptr sub_68cf80
pop edi
ret 4
loc_690894:
mov ecx, dword ptr [esp + 8]
push ecx
push 02BFh
mov ecx, edi
call near ptr sub_68cf80
pop edi
ret 4
loc_6908a9:
mov edx, dword ptr [esp + 8]
push edx
push 03E8h
mov ecx, edi
call near ptr sub_68cf80
pop edi
ret 4
db 090h,090h
.text ends
end
