.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
public _ZN4CPad18AimWeaponLeftRightEP4CPed
public loc_541050
public loc_541090
public loc_5410b9
.text segment byte public use32 'CODE'
_ZN4CPad18AimWeaponLeftRightEP4CPed:
cmp word ptr [ecx + 010Eh], 0
je short loc_541050
xor ax, ax
ret 4
loc_541050:
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
push esi
mov si, word ptr [ecx + 4]
mov cx, word ptr [ecx]
jne short loc_5410b9
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_5410b9
mov edx, dword ptr [eax + 0FCh]
test edx, edx
jne short loc_541090
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je short loc_5410b9
mov edx, dword ptr [eax + 058Ch]
test edx, edx
je short loc_5410b9
cmp dword ptr [edx + 0460h], eax
je short loc_5410b9
loc_541090:
movsx eax, cx
mov dword ptr [esp + 8], eax
movsx edx, si
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], edx
fabs
fild dword ptr [esp + 8]
fabs
fxch st(1)
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_5410b9
mov esi, ecx
loc_5410b9:
mov ax, si
pop esi
ret 4
.text ends
end
