.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _ZNK11CQuaternion3GetEP11RwMatrixTag:near
extern fOne:byte
extern sub_4d06c0:near
extern sub_4d1610:near
extern sub_4d2100:near
extern sub_4d2450:near
extern unk_b4ea0c:byte
public sub_4d30a0
public loc_4d30d3
public loc_4d30e1
public loc_4d3145
public loc_4d3163
public loc_4d316d
public loc_4d3180
public loc_4d31e9
public loc_4d3219
public loc_4d322c
public loc_4d3278
public loc_4d32bd
.text segment byte public use32 'CODE'
sub_4d30a0:
sub esp, 03Ch
push ebx
mov ebx, dword ptr [esp + 044h]
mov al, byte ptr [ebx]
push ebp
xor ebp, ebp
test al, 8
je short loc_4d30e1
mov ecx, dword ptr ds:[unk_b4ea0c]
cmp dword ptr [ecx + 0Ch], ebp
je short loc_4d30e1
test al, 010h
mov eax, dword ptr [esp + 04Ch]
push ebx
je short loc_4d30d3
call near ptr sub_4d2450
add esp, 4
pop ebp
pop ebx
add esp, 03Ch
ret
loc_4d30d3:
call near ptr sub_4d2100
add esp, 4
pop ebp
pop ebx
add esp, 03Ch
ret
loc_4d30e1:
push esi
mov esi, dword ptr [ebx + 010h]
push edi
mov edi, dword ptr [esp + 054h]
mov eax, dword ptr [edi]
add esi, 010h
cmp eax, ebp
mov dword ptr [esp + 050h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 02Ch], 0
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 038h], 0
mov dword ptr [esp + 010h], 0
je short loc_4d316d
mov eax, dword ptr [edi + 4]
cmp eax, ebp
lea ecx, [edi + 4]
je short loc_4d316d
loc_4d3145:
cmp dword ptr [eax + 010h], ebp
je short loc_4d3163
mov eax, dword ptr [eax + 014h]
mov dl, byte ptr [eax + 02Eh]
shr dl, 4
test dl, 1
je short loc_4d3163
fld dword ptr [eax + 018h]
fadd dword ptr [esp + 050h]
fstp dword ptr [esp + 050h]
loc_4d3163:
mov eax, dword ptr [ecx + 4]
add ecx, 4
cmp eax, ebp
jne short loc_4d3145
loc_4d316d:
mov eax, dword ptr [edi + 4]
add edi, 4
cmp eax, ebp
je near ptr loc_4d322c
jmp short loc_4d3180
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4d3180:
mov ecx, dword ptr [edi]
cmp dword ptr [ecx + 010h], ebp
je near ptr loc_4d3219
fld dword ptr ds:[fOne]
push ecx
fsub dword ptr [esp + 054h]
lea eax, [esp + 040h]
lea edx, [esp + 024h]
fstp dword ptr [esp]
push eax
push edx
call near ptr sub_4d06c0
mov ecx, dword ptr [edi]
mov eax, dword ptr [ecx + 010h]
mov dl, byte ptr [eax + 4]
shr dl, 1
test dl, 1
je short loc_4d31e9
fld dword ptr [esp + 020h]
mov eax, dword ptr [ecx + 014h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 024h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [eax + 018h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
loc_4d31e9:
fld dword ptr [esp + 03Ch]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 040h]
fadd dword ptr [esp + 030h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 044h]
fadd dword ptr [esp + 034h]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 048h]
fadd dword ptr [esp + 038h]
fstp dword ptr [esp + 038h]
loc_4d3219:
add ecx, 018h
mov dword ptr [edi], ecx
mov eax, dword ptr [edi + 4]
add edi, 4
cmp eax, ebp
jne near ptr loc_4d3180
loc_4d322c:
test byte ptr [ebx], 2
jne short loc_4d3278
mov ecx, dword ptr [esi + 0Ch]
or ecx, 020003h
mov eax, 03F800000h
mov dword ptr [esi + 0Ch], ecx
lea ecx, [esp + 02Ch]
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 014h], eax
mov dword ptr [esi], eax
mov dword ptr [esi + 010h], ebp
mov dword ptr [esi + 8], ebp
mov dword ptr [esi + 4], ebp
mov dword ptr [esi + 024h], ebp
mov dword ptr [esi + 020h], ebp
mov dword ptr [esi + 018h], ebp
mov dword ptr [esi + 038h], ebp
mov dword ptr [esi + 034h], ebp
mov dword ptr [esi + 030h], ebp
call near ptr sub_4d1610
push esi
lea ecx, [esp + 030h]
call near ptr _ZNK11CQuaternion3GetEP11RwMatrixTag
loc_4d3278:
test byte ptr [ebx], 4
jne short loc_4d32bd
mov edx, dword ptr [esp + 014h]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 010h]
lea eax, [esi + 030h]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 018h]
fld st(0)
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 8], edx
fmul dword ptr [ebx + 4]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld st(0)
fmul dword ptr [ebx + 8]
fadd dword ptr [esi + 034h]
fstp dword ptr [esi + 034h]
fmul dword ptr [ebx + 0Ch]
fadd dword ptr [esi + 038h]
fstp dword ptr [esi + 038h]
loc_4d32bd:
push esi
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
add esp, 03Ch
ret
db 090h,090h
.text ends
end
