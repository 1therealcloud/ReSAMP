.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad15bInvertLook4PadE:byte
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
public _ZN4CPad15AimWeaponUpDownEP4CPed
public loc_5410d0
public loc_541111
public loc_54113a
public loc_541145
.text segment byte public use32 'CODE'
_ZN4CPad15AimWeaponUpDownEP4CPed:
cmp word ptr [ecx + 010Eh], 0
je short loc_5410d0
xor ax, ax
ret 4
loc_5410d0:
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
push esi
mov si, word ptr [ecx + 6]
mov cx, word ptr [ecx + 2]
jne short loc_54113a
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_54113a
mov edx, dword ptr [eax + 0FCh]
test edx, edx
jne short loc_541111
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je short loc_54113a
mov edx, dword ptr [eax + 058Ch]
test edx, edx
je short loc_54113a
cmp dword ptr [edx + 0460h], eax
je short loc_54113a
loc_541111:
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
jp short loc_54113a
mov esi, ecx
loc_54113a:
mov al, byte ptr ds:[_ZN4CPad15bInvertLook4PadE]
test al, al
je short loc_541145
neg esi
loc_541145:
mov ax, si
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
