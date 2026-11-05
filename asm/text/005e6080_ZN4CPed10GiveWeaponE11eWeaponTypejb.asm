.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14AddWeaponModelEi:near
extern _ZN4CPed17RemoveWeaponModelEi:near
extern _ZN4CPed18RemoveGogglesModelEv:near
extern _ZN7CWeapon10InitialiseE11eWeaponTypeiP4CPed:near
extern _ZN7CWeapon6ReloadEP4CPed:near
extern _ZN7CWeapon8ShutdownEv:near
public _ZN4CPed10GiveWeaponE11eWeaponTypejb
public loc_5e60c4
public loc_5e60e4
public loc_5e611c
public loc_5e612f
public loc_5e613f
public loc_5e6182
public loc_5e6189
public loc_5e61cf
public loc_5e61d8
public loc_5e61e2
.text segment byte public use32 'CODE'
_ZN4CPed10GiveWeaponE11eWeaponTypejb:
push ecx
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
push esi
push edi
push 1
push ebx
mov esi, ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 014h]
mov eax, ecx
imul eax, eax, 01Ch
lea edi, [eax + esi*1]
mov eax, dword ptr [edi + 05A0h]
lea ebp, [edi + 05A0h]
add esp, 8
cmp eax, ebx
mov dword ptr [esp + 018h], ecx
jne short loc_5e611c
cmp ecx, 0Ah
jne short loc_5e60c4
pop edi
pop esi
pop ebp
mov eax, ecx
pop ebx
pop ecx
ret 0Ch
loc_5e60c4:
mov edx, dword ptr [edi + 05ACh]
mov ecx, dword ptr [esp + 01Ch]
add edx, ecx
mov eax, edx
cmp eax, 01869Fh
mov dword ptr [edi + 05ACh], edx
jl short loc_5e60e4
mov eax, 01869Fh
loc_5e60e4:
push esi
mov ecx, ebp
mov dword ptr [edi + 05ACh], eax
call near ptr _ZN7CWeapon6ReloadEP4CPed
cmp dword ptr [edi + 05A4h], 3
jne near ptr loc_5e61d8
mov eax, dword ptr [edi + 05ACh]
test eax, eax
jle near ptr loc_5e61cf
mov dword ptr [edi + 05A4h], 0
jmp near ptr loc_5e61cf
loc_5e611c:
test eax, eax
je short loc_5e6189
cmp ecx, 3
je short loc_5e612f
cmp ecx, 4
je short loc_5e612f
cmp ecx, 5
jne short loc_5e613f
loc_5e612f:
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [edi + 05ACh]
add ecx, edx
mov dword ptr [esp + 01Ch], ecx
loc_5e613f:
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
add esp, 8
push eax
mov ecx, esi
call near ptr _ZN4CPed17RemoveWeaponModelEi
push 1
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 014h]
push 1
push 02Dh
mov dword ptr [esp + 020h], ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [eax + 014h]
add esp, 010h
cmp edx, ecx
jne short loc_5e6182
mov ecx, esi
call near ptr _ZN4CPed18RemoveGogglesModelEv
loc_5e6182:
mov ecx, ebp
call near ptr _ZN7CWeapon8ShutdownEv
loc_5e6189:
mov eax, dword ptr [esp + 01Ch]
push esi
push eax
push ebx
mov ecx, ebp
call near ptr _ZN7CWeapon10InitialiseE11eWeaponTypeiP4CPed
movsx eax, byte ptr [esi + 0718h]
cmp dword ptr [esp + 018h], eax
jne short loc_5e61cf
mov ecx, dword ptr [esi + 046Ch]
test ch, 1
jne short loc_5e61cf
imul eax, eax, 01Ch
mov eax, dword ptr [eax + esi*1 + 05A0h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 0Ch]
add esp, 8
push ecx
mov ecx, esi
call near ptr _ZN4CPed14AddWeaponModelEi
loc_5e61cf:
cmp dword ptr [edi + 05A4h], 3
je short loc_5e61e2
loc_5e61d8:
mov dword ptr [edi + 05A4h], 0
loc_5e61e2:
mov eax, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 0Ch
db 090h,090h
.text ends
end
