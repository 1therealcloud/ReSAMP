.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CEntryExit13ms_spawnPointE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb:near
extern _twoPi:byte
extern unk_858c48:byte
extern unk_8595f0:byte
public sub_43eaf0
public loc_43eb60
public loc_43ebfd
public loc_43ec11
public loc_43eca2
public loc_43ecb8
public loc_43ecd4
public loc_43ece8
.text segment byte public use32 'CODE'
sub_43eaf0:
sub esp, 0Ch
mov eax, dword ptr ds:[_ZN10CEntryExit13ms_spawnPointE]
fld dword ptr [eax + 024h]
mov ecx, dword ptr [eax + 020h]
push esi
mov esi, dword ptr [esp + 014h]
push edi
push 0
push 1
push 1
push 1
push 1
fstp dword ptr [esp + 020h]
fld dword ptr [eax + 028h]
mov eax, ecx
push 1
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [esp + 024h]
mov edi, esi
mov dword ptr [edi], eax
mov dword ptr [edi + 4], ecx
push 0
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
mov dword ptr [edi + 8], edx
push 03EB33333h
sub esp, 0Ch
mov edi, esp
mov dword ptr [edi], eax
mov dword ptr [edi + 4], ecx
mov dword ptr [edi + 8], edx
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
je near ptr loc_43ece8
xor edi, edi
mov dword ptr [esp + 018h], edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_43eb60:
fild dword ptr [esp + 018h]
mov edx, esi
mov eax, dword ptr [edx]
mov dword ptr [esp + 8], eax
fmul dword ptr ds:[_twoPi]
mov ecx, dword ptr [edx + 4]
mov eax, dword ptr [edx + 8]
push 0
fmul dword ptr ds:[unk_858c48]
push 1
push 1
fld st(0)
push 1
fcos
push 1
push 1
mov dword ptr [esp + 024h], ecx
push 0
push 03EB33333h
sub esp, 0Ch
mov edx, esp
mov dword ptr [esp + 03Ch], eax
fmul dword ptr ds:[unk_8595f0]
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [edx], ecx
fsin
fmul dword ptr ds:[unk_8595f0]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 038h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
jne short loc_43ebfd
push eax
push eax
push 1
push 1
push eax
push 1
push 1
lea edx, [esp + 024h]
push edx
push esi
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne near ptr loc_43ecb8
loc_43ebfd:
inc edi
cmp edi, 8
mov dword ptr [esp + 018h], edi
jl near ptr loc_43eb60
xor edi, edi
mov dword ptr [esp + 018h], edi
loc_43ec11:
fild dword ptr [esp + 018h]
mov eax, esi
mov ecx, dword ptr [eax]
mov dword ptr [esp + 8], ecx
fmul dword ptr ds:[_twoPi]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
push 0
fmul dword ptr ds:[unk_858c48]
push 1
push 1
fld st(0)
push 1
fcos
push 1
push 1
mov dword ptr [esp + 024h], edx
push 0
push 03EB33333h
sub esp, 0Ch
mov ecx, esp
mov dword ptr [esp + 03Ch], eax
db 0DCh,0C0h ; fadd st(0), st(0)
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 034h]
mov edx, dword ptr [esp + 034h]
mov dword ptr [ecx], edx
fsin
db 0DCh,0C0h ; fadd st(0), st(0)
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _ZN6CWorld22TestSphereAgainstWorldE7CVectorfP7CEntitybbbbbb
add esp, 02Ch
test eax, eax
jne short loc_43eca2
push eax
push eax
push 1
push 1
push eax
push 1
push 1
lea eax, [esp + 024h]
push eax
push esi
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne short loc_43ecd4
loc_43eca2:
inc edi
cmp edi, 8
mov dword ptr [esp + 018h], edi
jl near ptr loc_43ec11
pop edi
pop esi
add esp, 0Ch
ret 4
loc_43ecb8:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esi], eax
mov dword ptr [esi + 4], ecx
mov dword ptr [esi + 8], edx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_43ecd4:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], eax
loc_43ece8:
pop edi
pop esi
add esp, 0Ch
ret 4
.text ends
end
