.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern unk_8e4cd0:byte
public sub_5e8910
public loc_5e8953
public loc_5e8963
public loc_5e8975
public loc_5e8988
public loc_5e89a9
public loc_5e89ab
.text segment byte public use32 'CODE'
sub_5e8910:
push edi
mov edi, ecx
mov eax, dword ptr [edi + 0710h]
cmp eax, 037h
je near ptr loc_5e89ab
push ebp
push esi
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov esi, dword ptr [eax + 0Ch]
mov eax, dword ptr [edi + 0710h]
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ebp, dword ptr [eax + 010h]
add esp, 010h
cmp esi, -1
je short loc_5e8953
push 8
push esi
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_5e8953:
cmp ebp, -1
je short loc_5e8963
push 8
push ebp
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_5e8963:
cmp esi, -1
je short loc_5e8975
lea ecx, [esi + esi*4]
cmp byte ptr [ecx*4 + unk_8e4cd0], 1
jne short loc_5e89a9
loc_5e8975:
cmp ebp, -1
je short loc_5e8988
lea edx, [ebp + ebp*4]
cmp byte ptr [edx*4 + unk_8e4cd0], 1
jne short loc_5e89a9
loc_5e8988:
mov eax, dword ptr [edi + 0714h]
mov ecx, dword ptr [edi + 0710h]
push 1
push eax
push ecx
mov ecx, edi
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
mov dword ptr [edi + 0710h], 037h
loc_5e89a9:
pop esi
pop ebp
loc_5e89ab:
pop edi
ret
db 090h,090h,090h
.text ends
end
