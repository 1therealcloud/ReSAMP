.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CQuadTreeNode7AddItemEPvRK5CRect:near
extern _ZN17CEntryExitManager11mp_QuadTreeE:byte
extern _ZN17CEntryExitManager13LinkEntryExitEP10CEntryExit:near
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _ZN17CEntryExitManager25ms_bBurglaryHousesEnabledE:byte
extern _ZN5CPoolI10CEntryExitS0_E3NewEv:near
extern _ZN7CMatrix10SetRotateZEf:near
extern _ZN7CMatrixD2Ev:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_43fa00:near
extern _rand:near
extern fOne:byte
extern strncpy:near
extern unk_858b8c:byte
extern unk_858f40:byte
extern unk_8595ec:byte
public _ZN17CEntryExitManager6AddOneEfffffffffffiiiiiiPKc
public loc_43fa49
public loc_43fa6e
public loc_43fa75
public loc_43fa92
public loc_43faa1
public loc_43faa7
public loc_43fb9a
public loc_43fb9d
public loc_43fc10
public loc_43fc71
public loc_43fc7d
public loc_43fc9a
public loc_43fca6
public loc_43fce2
public loc_43fce9
public loc_43fcf6
public loc_43fcfe
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager6AddOneEfffffffffffiiiiiiPKc:
mov eax, dword ptr fs:[0]
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
push -1
push offset _eh_handler_43fa00
push eax
mov dword ptr fs:[0], esp
sub esp, 084h
push ebp
push esi
call near ptr _ZN5CPoolI10CEntryExitS0_E3NewEv
mov esi, eax
xor ebp, ebp
cmp esi, ebp
jne short loc_43fa49
pop esi
xor eax, eax
pop ebp
mov ecx, dword ptr [esp + 084h]
mov dword ptr fs:[0], ecx
add esp, 090h
ret
loc_43fa49:
push ebx
push edi
mov edi, dword ptr [esp + 0D4h]
mov eax, edi
and eax, 01000h
mov dword ptr [esp + 010h], eax
je short loc_43fa6e
xor ebx, ebx
mov dword ptr [esp + 0E0h], 018h
jmp short loc_43fa75
loc_43fa6e:
mov bl, byte ptr [esp + 0DCh]
loc_43fa75:
test edi, 0400h
je short loc_43fa92
call near ptr _rand
cmp eax, 03FFFh
jge short loc_43fa92
xor ebx, ebx
mov dword ptr [esp + 0E0h], ebp
loc_43fa92:
mov al, byte ptr ds:[_ZN17CEntryExitManager25ms_bBurglaryHousesEnabledE]
test al, al
jne short loc_43faa1
cmp dword ptr [esp + 010h], ebp
jne short loc_43faa7
loc_43faa1:
or edi, 04000h
loc_43faa7:
fld dword ptr [esp + 0B4h]
mov eax, dword ptr [esp + 0C0h]
fmul dword ptr ds:[unk_858b8c]
mov ecx, dword ptr [esp + 0C4h]
mov edx, dword ptr [esp + 0CCh]
mov dword ptr [esi + 020h], eax
fstp dword ptr [esp + 014h]
mov al, byte ptr [esp + 0D0h]
fld dword ptr [esp + 0A4h]
mov byte ptr [esi + 032h], al
fsub dword ptr [esp + 014h]
mov al, byte ptr [esp + 0E4h]
mov byte ptr [esi + 036h], al
mov eax, dword ptr [esp + 0E8h]
cmp eax, ebp
fstp dword ptr [esi + 8]
fld dword ptr [esp + 0B8h]
mov dword ptr [esi + 024h], ecx
fmul dword ptr ds:[unk_858b8c]
mov cl, byte ptr [esp + 0D8h]
mov dword ptr [esi + 02Ch], edx
mov dl, byte ptr [esp + 0E0h]
fstp dword ptr [esp + 010h]
mov byte ptr [esi + 033h], cl
fld dword ptr [esp + 0A8h]
mov byte ptr [esi + 034h], bl
fsub dword ptr [esp + 010h]
mov byte ptr [esi + 035h], dl
mov word ptr [esi + 030h], di
mov dword ptr [esi + 038h], ebp
fstp dword ptr [esi + 014h]
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 0A4h]
fstp dword ptr [esi + 010h]
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 0A8h]
fstp dword ptr [esi + 0Ch]
fld dword ptr [esp + 0ACh]
fadd dword ptr ds:[fOne]
fstp dword ptr [esi + 018h]
fld dword ptr [esp + 0B0h]
fmul dword ptr ds:[unk_8595ec]
fstp dword ptr [esi + 01Ch]
fld dword ptr [esp + 0C8h]
fadd dword ptr ds:[fOne]
fstp dword ptr [esi + 028h]
je short loc_43fb9a
push 8
push eax
push esi
call near ptr strncpy
add esp, 0Ch
jmp short loc_43fb9d
loc_43fb9a:
mov byte ptr [esi], 0
loc_43fb9d:
fld dword ptr [esp + 0B4h]
mov ecx, dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858f40]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], ecx
fstp dword ptr [esp + 018h]
mov dword ptr [esp + 028h], edx
fld dword ptr [esp + 0B8h]
mov dword ptr [esp + 02Ch], 0
fmul dword ptr ds:[unk_858f40]
mov dword ptr [esp + 08Ch], ebp
mov dword ptr [esp + 090h], ebp
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 0B0h]
push eax
lea ecx, [esp + 050h]
mov dword ptr [esp + 0A0h], ebp
call near ptr _ZN7CMatrix10SetRotateZEf
lea edi, [esp + 018h]
mov ebp, 2
mov edi, edi
loc_43fc10:
push edi
lea ecx, [esp + 050h]
push ecx
lea edx, [esp + 048h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 0B0h]
mov edx, dword ptr [eax]
mov ecx, edi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
fadd dword ptr [edi]
add esp, 0Ch
add edi, 0Ch
dec ebp
fstp dword ptr [edi - 0Ch]
fld dword ptr [esp + 0A8h]
fadd dword ptr [edi - 8]
fstp dword ptr [edi - 8]
jne short loc_43fc10
fld dword ptr [esp + 018h]
fcom dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_43fc71
mov ecx, dword ptr [esp + 024h]
fstp dword ptr [esp + 030h]
mov dword ptr [esp + 038h], ecx
jmp short loc_43fc7d
loc_43fc71:
mov edx, dword ptr [esp + 024h]
fstp dword ptr [esp + 038h]
mov dword ptr [esp + 030h], edx
loc_43fc7d:
fld dword ptr [esp + 01Ch]
fcom dword ptr [esp + 028h]
fnstsw ax
test ah, 5
jp short loc_43fc9a
mov eax, dword ptr [esp + 028h]
fstp dword ptr [esp + 03Ch]
mov dword ptr [esp + 034h], eax
jmp short loc_43fca6
loc_43fc9a:
mov ecx, dword ptr [esp + 028h]
fstp dword ptr [esp + 034h]
mov dword ptr [esp + 03Ch], ecx
loc_43fca6:
mov ecx, dword ptr ds:[_ZN17CEntryExitManager11mp_QuadTreeE]
lea edx, [esp + 030h]
push edx
push esi
call near ptr _ZN13CQuadTreeNode7AddItemEPvRK5CRect
test byte ptr [esi + 030h], 4
je short loc_43fcfe
push 4
push 0
push esi
call near ptr _ZN17CEntryExitManager13LinkEntryExitEP10CEntryExit
add esp, 0Ch
cmp eax, -1
je short loc_43fcfe
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov edx, dword ptr [ecx + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_43fce2
xor eax, eax
jmp short loc_43fce9
loc_43fce2:
mov edx, dword ptr [ecx]
imul eax, eax, 03Ch
add eax, edx
loc_43fce9:
mov dword ptr [esi + 038h], eax
mov ecx, dword ptr [eax + 038h]
test ecx, ecx
jne short loc_43fcf6
mov dword ptr [eax + 038h], esi
loc_43fcf6:
mov byte ptr [eax + 034h], 0
mov byte ptr [eax + 035h], 018h
loc_43fcfe:
mov eax, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
sub esi, dword ptr [eax]
mov eax, 088888889h
imul esi
add edx, esi
sar edx, 5
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
lea ecx, [esp + 04Ch]
mov esi, edx
mov dword ptr [esp + 09Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 094h]
pop edi
pop ebx
mov eax, esi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 090h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
