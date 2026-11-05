.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_MONEY:byte
extern _ZN10Interior_c13GetTileCentreEffP5RwV3d:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CPickups14GenerateNewOneE7CVectorjhjjbPc:near
extern _ZN8CPickups25GenerateNewOne_WeaponTypeE7CVector11eWeaponTypehjbPc:near
extern __ftol2:near
extern _rand:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_858b8c:byte
extern unk_85a708:byte
extern unk_866d14:byte
extern unk_bb3dc4:byte
public _ZN10Interior_c10AddPickupsEv
public loc_591fb5
public loc_592069
public loc_592110
public loc_59214d
public loc_592159
public loc_59216a
public loc_5921bd
public loc_5921be
public loc_5921c8
.text segment byte public use32 'CODE'
_ZN10Interior_c10AddPickupsEv:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edx, dword ptr ds:[unk_bb3dc4]
sub esp, 018h
push ebx
push ebp
push esi
sub eax, edx
cmp eax, 02BF20h
push edi
mov edi, ecx
jb near ptr loc_5921c8
xor ebp, ebp
xor ebx, ebx
loc_591fb5:
cmp ebp, 1
jge near ptr loc_5921c8
mov ecx, dword ptr [edi + 014h]
movzx edx, byte ptr [ecx + 2]
dec edx
mov dword ptr [esp + 014h], edx
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 014h]
call near ptr __ftol2
mov esi, eax
mov eax, dword ptr [edi + 014h]
movzx ecx, byte ptr [eax + 3]
dec ecx
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 010h], ecx
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 010h]
call near ptr __ftol2
mov ecx, dword ptr [edi + 014h]
movzx edx, byte ptr [ecx + 2]
cmp esi, edx
mov dword ptr [esp + 014h], eax
jge near ptr loc_5921be
movzx ecx, byte ptr [ecx + 3]
cmp eax, ecx
jge near ptr loc_5921be
test esi, esi
jl near ptr loc_5921be
test eax, eax
jl near ptr loc_5921be
imul esi, esi, 01Eh
add esi, eax
movzx eax, byte ptr [esi + edi*1 + 068h]
test eax, eax
je short loc_592069
cmp eax, 3
je short loc_592069
cmp eax, 4
jne near ptr loc_5921be
loc_592069:
fild dword ptr [esp + 014h]
lea edx, [esp + 01Ch]
push edx
sub esp, 8
fstp dword ptr [esp + 4]
mov ecx, edi
fild dword ptr [esp + 024h]
fstp dword ptr [esp]
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 04Bh
jge short loc_592110
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
push 0
push 0
push 0
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_85a708]
call near ptr __ftol2
movzx edx, word ptr ds:[MI_MONEY]
mov ecx, 0Ah
sub ecx, eax
push ecx
mov ecx, dword ptr [esp + 02Ch]
push 8
push edx
mov edx, dword ptr [esp + 038h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 048h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
call near ptr _ZN8CPickups14GenerateNewOneE7CVectorjhjjbPc
add esp, 024h
jmp near ptr loc_5921bd
loc_592110:
fld dword ptr [esp + 024h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 024h]
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 028h
jge short loc_59214d
mov esi, 5
jmp short loc_59216a
loc_59214d:
cmp eax, 050h
jge short loc_592159
mov esi, 016h
jmp short loc_59216a
loc_592159:
xor edx, edx
cmp eax, 05Ah
setge dl
dec edx
and edx, 0FFFFFFEBh
add edx, 019h
mov esi, edx
loc_59216a:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
push 0
push 0
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_866d14]
call near ptr __ftol2
mov ecx, 3
sub ecx, eax
mov eax, dword ptr [esp + 024h]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push 3
push esi
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 044h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN8CPickups25GenerateNewOne_WeaponTypeE7CVector11eWeaponTypehjbPc
add esp, 020h
loc_5921bd:
inc ebp
loc_5921be:
inc ebx
cmp ebx, 064h
jl near ptr loc_591fb5
loc_5921c8:
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
.text ends
end
