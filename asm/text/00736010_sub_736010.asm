.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PlayerSniperBulletEnd:byte
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_c88740:byte
extern unk_c88744:byte
extern unk_c88748:byte
extern unk_c8874c:byte
extern unk_c88750:byte
extern unk_c8875c:byte
extern unk_c88768:byte
public sub_736010
public loc_736022
public loc_736034
public loc_73603e
.text segment byte public use32 'CODE'
sub_736010:
push ecx
mov al, byte ptr ds:[unk_c8874c]
push esi
xor esi, esi
test al, al
je short loc_73603e
mov eax, offset unk_c8874c
loc_736022:
cmp eax, offset PlayerSniperBulletEnd
jge short loc_736034
mov cl, byte ptr [eax + 02Ch]
add eax, 02Ch
inc esi
test cl, cl
jne short loc_736022
loc_736034:
cmp esi, 8
jne short loc_73603e
xor al, al
pop esi
pop ecx
ret
loc_73603e:
mov eax, dword ptr [esp + 0Ch]
imul esi, esi, 02Ch
mov dword ptr [esi + unk_c88744], eax
mov eax, dword ptr [esp + 010h]
push 1
push eax
mov dword ptr [esi + unk_c88740], eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov cx, word ptr [eax + 022h]
mov eax, dword ptr [esp + 01Ch]
mov word ptr [esi + unk_c88768], cx
mov ecx, dword ptr [esp + 020h]
lea edx, [esi + unk_c88750]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 02Ch]
lea ecx, [esi + unk_c8875c]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add esp, 8
add eax, 03E8h
mov dword ptr [esp + 4], eax
mov byte ptr [esi + unk_c8874c], 1
fild dword ptr [esp + 4]
mov dword ptr [ecx + 8], edx
mov al, 1
fstp dword ptr [esi + unk_c88748]
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
