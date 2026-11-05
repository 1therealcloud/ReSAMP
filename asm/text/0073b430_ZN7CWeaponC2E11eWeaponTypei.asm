.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
public _ZN7CWeaponC2E11eWeaponTypei
public loc_73b452
public loc_73b488
public loc_73b48b
.text segment byte public use32 'CODE'
_ZN7CWeaponC2E11eWeaponTypei:
mov eax, dword ptr [esp + 8]
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
xor ebx, ebx
cmp eax, 01869Fh
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 0Ch], eax
jle short loc_73b452
mov eax, 01869Fh
loc_73b452:
cmp eax, ebx
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 8], ebx
je short loc_73b48b
push 1
push ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
movsx eax, word ptr [eax + 020h]
mov ecx, dword ptr [esi + 0Ch]
add esp, 8
cmp ecx, eax
jae short loc_73b488
mov dword ptr [esi + 010h], ebx
mov byte ptr [esi + 014h], bl
mov dword ptr [esi + 018h], ebx
mov byte ptr [esi + 015h], bl
mov dword ptr [esi + 8], ecx
mov eax, esi
pop esi
pop ebx
ret 8
loc_73b488:
mov dword ptr [esi + 8], eax
loc_73b48b:
mov dword ptr [esi + 010h], ebx
mov byte ptr [esi + 014h], bl
mov dword ptr [esi + 018h], ebx
mov byte ptr [esi + 015h], bl
mov eax, esi
pop esi
pop ebx
ret 8
db 090h,090h
.text ends
end
