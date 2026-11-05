.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858cc4:byte
extern unk_8d24e0:byte
extern unk_8d24e4:byte
extern unk_8d24e8:byte
public _ZN10CPlayerPed23GetWeaponRadiusOnScreenEv
public loc_609d0e
public loc_609d3d
public loc_609d6f
public loc_609d75
public loc_609d8a
.text segment byte public use32 'CODE'
_ZN10CPlayerPed23GetWeaponRadiusOnScreenEv:
push esi
mov esi, ecx
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
push edi
mov edi, dword ptr [eax + esi*1 + 05A0h]
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
fld dword ptr [eax + 038h]
mov ecx, dword ptr [eax]
add esp, 8
test ecx, ecx
fdivr dword ptr ds:[unk_858b8c]
jne short loc_609d0e
pop edi
fstp st(0)
fld dword ptr ds:[fZero]
pop esi
ret
loc_609d0e:
cmp edi, 019h
je short loc_609d6f
cmp edi, 01Ah
je short loc_609d6f
cmp edi, 01Bh
je short loc_609d6f
fld dword ptr [eax + 8]
fdivr dword ptr ds:[unk_8d24e8]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_609d3d
fstp st(0)
fld dword ptr ds:[fOne]
loc_609d3d:
mov ecx, dword ptr [esi + 0480h]
fld dword ptr ds:[unk_8d24e4]
fmul dword ptr [ecx + 02Ch]
mov eax, dword ptr [esi + 046Ch]
test eax, 04000000h
fadd dword ptr ds:[fOne]
fxch st(1)
fmul st(0), st(2)
fmulp st(1), st(0)
fstp st(1)
je short loc_609d75
fmul dword ptr ds:[unk_858b8c]
jmp short loc_609d75
loc_609d6f:
fmul dword ptr ds:[unk_8d24e0]
loc_609d75:
fcom dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_609d8a
fstp st(0)
fld dword ptr ds:[unk_858cc4]
loc_609d8a:
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end
