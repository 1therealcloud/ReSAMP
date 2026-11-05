.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Magnitude:near
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN15CTaskSimpleDuck15ControlDuckMoveE9CVector2D:near
extern _ZN16CPedIntelligence20SetTaskDuckSecondaryEt:near
extern _ZN17CTaskSimpleUseGun14ControlGunMoveEP9CVector2D:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK16CPedIntelligence11GetTaskDuckEb:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
extern dotProduct:near
extern dummy_692530:near
extern fZero:byte
extern random:near
extern sub_621300:near
extern sub_621500:near
extern sub_626fc0:near
extern unk_858b8c:byte
extern unk_858b90:byte
extern unk_85a700:byte
public CTask_86D918__m28
public loc_62cd33
public loc_62cd8e
public loc_62cd9a
public loc_62cd9d
public loc_62cde5
public loc_62cdf0
public loc_62ce3c
public loc_62ce4e
public loc_62ce69
public loc_62ce9a
public loc_62cea9
public loc_62ceac
public loc_62cf08
public loc_62cf26
public loc_62cf32
public loc_62cf44
public loc_62cf7f
public loc_62cfaf
public loc_62cfd6
public loc_62cfeb
public loc_62cffd
public loc_62d00f
public loc_62d028
public loc_62d03a
public loc_62d051
public loc_62d057
public loc_62d05d
public loc_62d063
public loc_62d067
public loc_62d07a
public loc_62d0ae
public loc_62d0e6
public loc_62d113
public loc_62d12d
public loc_62d14b
public loc_62d15a
public loc_62d15d
public loc_62d1b7
public loc_62d1bc
public loc_62d1dc
public loc_62d1e8
public loc_62d1ff
public loc_62d21a
public loc_62d24b
public loc_62d253
public loc_62d264
public loc_62d274
.text segment byte public use32 'CODE'
CTask_86D918__m28:
sub esp, 030h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 044h]
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
mov ebx, dword ptr [eax + edi*1 + 05A0h]
mov esi, ecx
mov ebp, dword ptr [esi + 8]
mov ecx, edi
mov dword ptr [esp + 010h], ebp
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov dword ptr [esp + 01Ch], eax
mov al, byte ptr [esi + 034h]
add esp, 8
test al, al
je short loc_62cd33
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 024h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_62cd33:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
db 0Fh,084h,0Dh,05h,00h,00h ; je 0x62d24b
fld dword ptr [ecx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
db 0Fh,08Bh,0F6h,04h,00h,00h ; jnp 0x62d24b
mov eax, dword ptr [esi + 01Ch]
test al, 4
je near ptr loc_62cdf0
mov ebx, dword ptr [esi + 028h]
mov edx, dword ptr [esi + 020h]
lea edx, [edx + ebx*1 + 07D0h]
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], edx
jbe short loc_62cdf0
test dword ptr [edi + 046Ch], 04000000h
jne short loc_62cdf0
mov eax, dword ptr [edi + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_62cd8e
lea edx, [edi + 4]
loc_62cd8e:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_62cd9a
add eax, 030h
jmp short loc_62cd9d
loc_62cd9a:
lea eax, [ecx + 4]
loc_62cd9d:
push edx
push eax
lea eax, [esp + 024h]
push eax
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_85a700]
fnstsw ax
test ah, 5
jp short loc_62cde5
push 064h
push 0
call near ptr random
mov ecx, dword ptr [esi + 024h]
add esp, 8
cmp eax, ecx
jae short loc_62cde5
xor ecx, ecx
mov cx, word ptr [esi + 020h]
push ecx
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZN16CPedIntelligence20SetTaskDuckSecondaryEt
loc_62cde5:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], edx
jmp short loc_62ce4e
loc_62cdf0:
test al, 1
je short loc_62ce4e
mov al, byte ptr [esi + 033h]
test al, al
je short loc_62ce4e
push 064h
push 0
call near ptr random
mov ecx, dword ptr [esi + 024h]
add esp, 8
cmp eax, ecx
jae short loc_62ce4e
mov ecx, dword ptr [edi + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
test eax, eax
je short loc_62ce3c
mov ecx, dword ptr [edi + 047Ch]
xor eax, eax
mov ax, word ptr [esi + 020h]
push eax
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
mov ecx, eax
call near ptr dummy_692530
jmp short loc_62ce4e
loc_62ce3c:
xor ecx, ecx
mov cx, word ptr [esi + 020h]
push ecx
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZN16CPedIntelligence20SetTaskDuckSecondaryEt
loc_62ce4e:
mov ecx, dword ptr [edi + 047Ch]
push 1
call near ptr _ZNK16CPedIntelligence11GetTaskDuckEb
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 01Ch], eax
je short loc_62ce69
mov byte ptr [eax + 01Bh], 1
loc_62ce69:
mov ecx, dword ptr [esi + 8]
cmp ebp, ecx
db 0Fh,085h,0DFh,03h,00h,00h ; jne 0x62d253
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
sub eax, 038Bh
db 0Fh,084h,0A9h,02h,00h,00h ; je 0x62d12d
sub eax, 071h
db 0Fh,085h,0C6h,03h,00h,00h ; jne 0x62d253
mov eax, dword ptr [edi + 014h]
cmp eax, ebx
lea edx, [eax + 030h]
jne short loc_62ce9a
lea edx, [edi + 4]
loc_62ce9a:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebx
je short loc_62cea9
lea eax, [ecx + 030h]
jmp short loc_62ceac
loc_62cea9:
add eax, 4
loc_62ceac:
push edx
push eax
lea eax, [esp + 030h]
push eax
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__Magnitude
fst dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 014h]
fcomp dword ptr [ecx + 4]
mov ebp, 0200000h
fnstsw ax
test ah, 041h
je short loc_62cf32
fld dword ptr [ecx + 4]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fmul dword ptr ds:[unk_858b8c]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 5
jp short loc_62cf08
test dword ptr [edi + 046Ch], ebp
jne short loc_62cf08
mov edx, dword ptr [esi + 014h]
add edx, 09C4h
cmp ecx, edx
ja short loc_62cf32
loc_62cf08:
fld dword ptr [esp + 044h]
fcomp dword ptr ds:[unk_858b90]
fnstsw ax
test ah, 041h
jne short loc_62cf26
test dword ptr [edi + 046Ch], ebp
jne short loc_62cf26
cmp ecx, dword ptr [esi + 010h]
ja short loc_62cf32
loc_62cf26:
push edi
mov ecx, esi
call near ptr sub_621500
test al, al
jne short loc_62cf44
loc_62cf32:
mov eax, dword ptr [esi + 8]
mov dl, byte ptr [eax + 02Eh]
mov cl, 6
db 03Ah,0D1h ; cmp dl, cl
je short loc_62cf44
mov byte ptr [eax + 02Eh], cl
mov dword ptr [eax + 034h], ebx
loc_62cf44:
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
mov ebx, eax
test ebx, ebx
db 0Fh,084h,0FAh,02h,00h,00h ; je 0x62d253
push edi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_62cf7f
push 0
push 0
push 0
push 03F800000h
push 0
push 0CFh
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
loc_62cf7f:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 040h]
test ch, 1
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
je short loc_62cfaf
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
db 0E9h,0CBh,00h,00h,00h ; jmp 0x62d07a
loc_62cfaf:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr [esi + 02Ch]
db 073h,055h ; jae 0x62d00f
test dword ptr [edi + 046Ch], ebp
db 075h,04Dh ; jne 0x62d00f
movzx eax, byte ptr [esi + 031h]
cmp eax, 3
db 0Fh,087h,0ABh,00h,00h,00h ; ja 0x62d07a
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x62d264]
dd offset loc_62d264
loc_62cfd6:
mov dword ptr [esp + 014h], 0BF800000h
mov dword ptr [esp + 018h], 0
db 0E9h,08Fh,00h,00h,00h ; jmp 0x62d07a
loc_62cfeb:
mov dword ptr [esp + 014h], 03F800000h
mov dword ptr [esp + 018h], 0
db 0EBh,07Dh ; jmp 0x62d07a
loc_62cffd:
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0BF800000h
db 0EBh,06Bh ; jmp 0x62d07a
loc_62d00f:
fld dword ptr [esp + 044h]
fcomp dword ptr ds:[unk_858b90]
fnstsw ax
test ah, 5
jp short loc_62d03a
test dword ptr [edi + 046Ch], ebp
jne short loc_62d03a
loc_62d028:
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 03F800000h
db 0EBh,040h ; jmp 0x62d07a
loc_62d03a:
mov al, byte ptr [esi + 032h]
test al, al
db 074h,039h ; je 0x62d07a
movzx eax, byte ptr [esi + 031h]
cmp eax, 3
db 077h,01Dh ; ja 0x62d067
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x62d274]
dd offset loc_62d274
loc_62d051:
mov byte ptr [esi + 031h], 1
jmp short loc_62d067
loc_62d057:
mov byte ptr [esi + 031h], 0
jmp short loc_62d067
loc_62d05d:
mov byte ptr [esi + 031h], 3
jmp short loc_62d067
loc_62d063:
mov byte ptr [esi + 031h], 2
loc_62d067:
mov byte ptr [esi + 032h], 0
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 09C4h
mov dword ptr [esi + 02Ch], edx
loc_62d07a:
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
je near ptr loc_62d113
mov al, byte ptr [esi + 031h]
test al, al
je short loc_62d0ae
cmp al, 1
je short loc_62d0ae
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 014h]
push eax
push edx
call near ptr _ZN15CTaskSimpleDuck15ControlDuckMoveE9CVector2D
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_62d0ae:
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 0BB8h
cmp edx, eax
jbe short loc_62d0e6
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
push edx
push eax
call near ptr _ZN15CTaskSimpleDuck15ControlDuckMoveE9CVector2D
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [esp + 010h]
pop edi
mov dword ptr [esi + 018h], ecx
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_62d0e6:
mov dword ptr [esp + 020h], 0
mov edx, dword ptr [esp + 020h]
mov dword ptr [esp + 01Ch], 0
mov eax, dword ptr [esp + 01Ch]
push edx
push eax
call near ptr _ZN15CTaskSimpleDuck15ControlDuckMoveE9CVector2D
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_62d113:
lea ecx, [esp + 014h]
push ecx
mov ecx, ebx
call near ptr _ZN17CTaskSimpleUseGun14ControlGunMoveEP9CVector2D
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_62d12d:
test dword ptr [edi + 046Ch], 0200000h
mov byte ptr [esp + 044h], 0
jne short loc_62d1bc
mov ebp, dword ptr [edi + 014h]
test ebp, ebp
lea ecx, [ebp + 030h]
jne short loc_62d14b
lea ecx, [edi + 4]
loc_62d14b:
mov ebx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_62d15a
add eax, 030h
jmp short loc_62d15d
loc_62d15a:
lea eax, [ebx + 4]
loc_62d15d:
push ecx
push eax
lea edx, [esp + 03Ch]
push edx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__Magnitude
mov eax, dword ptr [esp + 014h]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b8c]
fcompp
fnstsw ax
test ah, 041h
jne short loc_62d1bc
add ebp, 010h
push ebp
add ebx, 044h
push ebx
call near ptr dotProduct
fcomp dword ptr ds:[fZero]
add esp, 8
fnstsw ax
test ah, 5
jnp short loc_62d1b7
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub ecx, dword ptr [esi + 014h]
cmp ecx, 07D0h
jbe short loc_62d1bc
loc_62d1b7:
mov byte ptr [esp + 044h], 1
loc_62d1bc:
push edi
mov ecx, esi
call near ptr sub_621300
test al, al
jne short loc_62d1ff
mov al, byte ptr [esp + 044h]
test al, al
jne short loc_62d1dc
test dword ptr [edi + 046Ch], 0200000h
je short loc_62d1e8
loc_62d1dc:
push edi
mov ecx, esi
call near ptr sub_621500
test al, al
jne short loc_62d1ff
loc_62d1e8:
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 040h]
test ah, 1
je short loc_62d21a
push edi
mov ecx, esi
call near ptr sub_621500
test al, al
je short loc_62d21a
loc_62d1ff:
push edi
push 03FCh
mov ecx, esi
call near ptr sub_626fc0
pop edi
pop esi
pop ebp
mov dword ptr [esp + 4], eax
pop ebx
add esp, 030h
ret 4
loc_62d21a:
push edi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_62d253
push 0
push 0
push 0
push 03F800000h
push 0
push 041h
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
loc_62d24b:
mov dword ptr [esp + 010h], 0
loc_62d253:
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_62d264:
dd offset loc_62cfd6
dd offset loc_62cfeb
dd offset loc_62cffd
dd offset loc_62d028
loc_62d274:
dd offset loc_62d051
dd offset loc_62d057
dd offset loc_62d05d
dd offset loc_62d063
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
