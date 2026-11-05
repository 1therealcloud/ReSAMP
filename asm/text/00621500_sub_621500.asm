.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN4CPed26GetTransformedBonePositionER5RwV3djb:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_858c84:byte
extern unk_b7298c:byte
public sub_621500
public loc_621569
public loc_62157e
public loc_62159a
public loc_6215b8
public loc_6215bb
public loc_6215ed
public loc_6215f9
public loc_6215fc
public loc_62163a
public loc_62166a
public loc_62166d
public loc_62169f
public loc_6216af
public loc_621708
public loc_62173b
public loc_621746
public loc_621761
public loc_621764
public loc_621783
public loc_621786
public loc_62179b
public loc_6217bb
.text segment byte public use32 'CODE'
sub_621500:
sub esp, 018h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 02Ch]
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
mov ebx, dword ptr [eax + edi*1 + 05A0h]
mov esi, ecx
mov ecx, edi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov al, byte ptr [edi + 02Fh]
add esp, 8
test al, al
mov ebp, 02710h
mov dword ptr [esp + 02Ch], 041100000h
mov ebx, 2
jne short loc_621569
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_62157e
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_62157e
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_621569
cmp byte ptr [edi + 0484h], bl
jne short loc_62157e
loc_621569:
cmp dword ptr ds:[unk_b7298c], ebx
mov ebp, 01388h
jge short loc_62157e
mov dword ptr [esp + 02Ch], 040800000h
loc_62157e:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ebx, dword ptr [esi + 054h]
mov ecx, eax
sub ecx, ebx
cmp ecx, ebp
jae short loc_62159a
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 018h
ret 4
loc_62159a:
sub eax, dword ptr [esi + 050h]
cmp eax, ebp
ja near ptr loc_62163a
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_6215ed
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_6215b8
lea eax, [ecx + 030h]
jmp short loc_6215bb
loc_6215b8:
add eax, 4
loc_6215bb:
fld dword ptr [eax]
fsub dword ptr [esi + 044h]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 048h]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 04Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr [esp + 02Ch]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_62163a
loc_6215ed:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6215f9
add eax, 030h
jmp short loc_6215fc
loc_6215f9:
lea eax, [edi + 4]
loc_6215fc:
fld dword ptr [eax]
fsub dword ptr [esi + 038h]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 03Ch]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 040h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr [esp + 02Ch]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_62163a
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 018h
ret 4
loc_62163a:
test dword ptr [edi + 046Ch], 04000000h
mov dword ptr [esp + 010h], 03DCCCCCDh
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
je short loc_62169f
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_62166a
add eax, 030h
jmp short loc_62166d
loc_62166a:
lea eax, [edi + 4]
loc_62166d:
mov edx, dword ptr [eax]
mov dword ptr [esp + 01Ch], edx
fld dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [eax + 8]
mov ecx, dword ptr [esp + 020h]
fadd dword ptr ds:[unk_858c84]
mov eax, edx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 018h], edx
jmp short loc_6216af
loc_62169f:
push 0
push 5
lea eax, [esp + 018h]
push eax
mov ecx, edi
call near ptr _ZN4CPed26GetTransformedBonePositionER5RwV3djb
loc_6216af:
push 0
push 5
lea ecx, [esp + 024h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 028h], 03DCCCCCDh
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
call near ptr _ZN4CPed26GetTransformedBonePositionER5RwV3djb
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_62173b
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_62173b
mov eax, dword ptr [eax + 058Ch]
test eax, eax
je short loc_62173b
mov bl, byte ptr [eax + 01Ch]
mov ecx, dword ptr [eax + 01Ch]
and bl, 1
and ecx, 0FFFFFFFEh
mov byte ptr [esp + 02Ch], 1
mov dword ptr [eax + 01Ch], ecx
loc_621708:
xor ebp, ebp
push ebp
push 1
push ebp
push 1
push ebp
push 1
push 1
lea edx, [esp + 038h]
push edx
lea eax, [esp + 030h]
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je short loc_621746
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 054h], ecx
mov dword ptr [esi + 050h], ebp
mov al, 1
jmp short loc_62179b
loc_62173b:
mov byte ptr [esp + 02Ch], 0
mov bl, byte ptr [esp + 02Ch]
jmp short loc_621708
loc_621746:
mov eax, dword ptr [esi + 0Ch]
mov dword ptr [esi + 054h], ebp
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 050h], edx
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebp
je short loc_621761
lea eax, [ecx + 030h]
jmp short loc_621764
loc_621761:
add eax, 4
loc_621764:
mov edx, dword ptr [eax]
lea ecx, [esi + 044h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [edi + 014h]
cmp eax, ebp
je short loc_621783
add eax, 030h
jmp short loc_621786
loc_621783:
lea eax, [edi + 4]
loc_621786:
mov edx, dword ptr [eax]
lea ecx, [esi + 038h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
xor al, al
loc_62179b:
mov cl, byte ptr [esp + 02Ch]
test cl, cl
je short loc_6217bb
mov ecx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [ecx + 058Ch]
mov edi, dword ptr [ecx + 01Ch]
xor ebx, edi
and ebx, 1
mov edx, edi
xor edx, ebx
mov dword ptr [ecx + 01Ch], edx
loc_6217bb:
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
