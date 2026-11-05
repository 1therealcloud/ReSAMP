.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13pIgnoreEntityE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
extern unk_858b8c:byte
extern unk_85ab78:byte
public sub_621b10
public loc_621b3f
public loc_621b42
public loc_621b8a
public loc_621b94
public loc_621bc8
.text segment byte public use32 'CODE'
sub_621b10:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub esp, 0Ch
push esi
mov esi, ecx
cmp eax, dword ptr [esi + 018h]
jbe near ptr loc_621bc8
mov ecx, dword ptr [esi + 034h]
test ecx, ecx
mov byte ptr [esi + 01Ch], 0
je short loc_621b94
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_621b3f
add eax, 030h
jmp short loc_621b42
loc_621b3f:
lea eax, [edx + 4]
loc_621b42:
fld dword ptr [eax + 8]
mov edx, dword ptr [eax]
fadd dword ptr ds:[unk_858b8c]
push 0
fld dword ptr [eax + 4]
mov eax, dword ptr [esp + 01Ch]
push 1
fstp dword ptr [esp + 010h]
push 0
push 0
fstp dword ptr [esp + 01Ch]
push 0
push 0
push 1
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], ecx
push eax
lea ecx, [esp + 024h]
push ecx
mov dword ptr [esp + 028h], edx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne short loc_621b8a
mov byte ptr [esi + 01Ch], 1
loc_621b8a:
mov dword ptr ds:[_ZN6CWorld13pIgnoreEntityE], 0
loc_621b94:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_85ab78]
call near ptr __ftol2
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub edx, eax
add edx, 06D6h
mov dword ptr [esi + 018h], edx
loc_621bc8:
mov cl, byte ptr [esi + 01Ch]
xor eax, eax
test cl, cl
sete al
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
