.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern unk_8e69cc:byte
public _ZN11CPlayerInfo19GivePlayerParachuteEv
public loc_56ec6f
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo19GivePlayerParachuteEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018Ch]
test eax, eax
jbe short loc_56ec6f
cmp byte ptr ds:[unk_8e69cc], 1
jne short loc_56ec6f
mov ecx, dword ptr [esi]
push 1
push 1
push 02Eh
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
mov eax, dword ptr [esi]
mov dword ptr [eax + 070Ch], 02Eh
loc_56ec6f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
