.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_858c48:byte
extern unk_858ca0:byte
extern unk_859014:byte
extern unk_96f854:byte
public _ZN6CWorld16RemoveFallenPedsEv
public loc_565cd0
public loc_565cfc
public loc_565cff
public loc_565d35
public loc_565d41
public loc_565d44
public loc_565dc1
public loc_565e6f
public loc_565e77
.text segment byte public use32 'CODE'
_ZN6CWorld16RemoveFallenPedsEv:
sub esp, 02Ch
push ebx
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push ebp
push esi
push edi
mov edi, dword ptr [ebx + 8]
test edi, edi
je near ptr loc_565e77
mov ebp, edi
imul ebp, ebp, 07C4h
loc_565cd0:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 07C4h
test cl, cl
js near ptr loc_565e6f
mov esi, dword ptr [ebx]
add esi, ebp
je near ptr loc_565e6f
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_565cfc
add eax, 030h
jmp short loc_565cff
loc_565cfc:
lea eax, [esi + 4]
loc_565cff:
fld dword ptr [eax + 8]
fcomp dword ptr ds:[unk_859014]
fnstsw ax
test ah, 5
jp near ptr loc_565e6f
cmp byte ptr [esi + 0484h], 1
jne short loc_565d35
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_565d35
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
jmp near ptr loc_565e6f
loc_565d35:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_565d41
add eax, 030h
jmp short loc_565d44
loc_565d41:
lea eax, [esi + 4]
loc_565d44:
mov edx, dword ptr [eax]
push 0
push 0
push 0
push 0
push 0
push 0497423FEh
push 1
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 038h]
push ecx
mov ecx, offset ThePaths
call near ptr _ZN9CPathFind22FindNodeClosestToCoorsE7CVectorhfbbbbb
mov eax, dword ptr [esp + 010h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_565dc1
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 038h], 0C2BE0000h
mov dword ptr [esp + 018h], 0
mov eax, dword ptr [esp + 018h]
add esi, 044h
mov dword ptr [esp + 01Ch], 0
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi], eax
mov dword ptr [esp + 020h], 0
mov edx, dword ptr [esp + 020h]
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
jmp near ptr loc_565e6f
loc_565dc1:
movzx ecx, word ptr [esp + 012h]
imul ecx, ecx, 01Ch
movzx eax, ax
mov edx, dword ptr [eax*4 + unk_96f854]
lea eax, [edx + ecx*1]
movsx ecx, word ptr [eax + 0Ch]
movsx edx, word ptr [eax + 0Ah]
movsx eax, word ptr [eax + 8]
mov dword ptr [esp + 014h], ecx
push 0
sub esp, 0Ch
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esi]
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], eax
mov eax, esp
fmul dword ptr ds:[unk_858c48]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 038h]
fadd dword ptr ds:[unk_858ca0]
mov dword ptr [eax + 4], ecx
fstp dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 8], ecx
mov ecx, esi
call dword ptr [edx + 038h]
mov dword ptr [esp + 030h], 0
mov edx, dword ptr [esp + 030h]
add esi, 044h
mov dword ptr [esp + 034h], 0
mov eax, dword ptr [esp + 034h]
mov dword ptr [esi], edx
mov dword ptr [esp + 038h], 0
mov ecx, dword ptr [esp + 038h]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], ecx
loc_565e6f:
test edi, edi
jne near ptr loc_565cd0
loc_565e77:
pop edi
pop esi
pop ebp
pop ebx
add esp, 02Ch
ret
db 090h
.text ends
end
