.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern sub_80b490:near
extern sub_80b5d0:near
extern sub_80b730:near
extern sub_80ba30:near
extern sub_80bca0:near
extern sub_80be60:near
extern sub_80beb0:near
extern unk_8e26e0:byte
public _RwPalQuantResolvePalette
public loc_80afae
public loc_80afbf
public loc_80afe4
public loc_80b013
public loc_80b01b
public loc_80b042
public loc_80b069
public loc_80b086
public loc_80b156
public loc_80b15a
public loc_80b177
public loc_80b18a
public loc_80b231
public loc_80b251
public loc_80b34d
public loc_80b390
public loc_80b3d4
public loc_80b3d6
public loc_80b3fe
public loc_80b47e
public loc_80b480
.text segment byte public use32 'CODE'
_RwPalQuantResolvePalette:
sub esp, 068h
mov eax, dword ptr ds:[unk_8e26e0]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 080h]
push edi
lea ecx, [esp + 024h]
push eax
mov edx, dword ptr [esi + 04000h]
xor ebx, ebx
push ecx
push edx
mov byte ptr [esp + 030h], bl
mov byte ptr [esp + 031h], bl
mov byte ptr [esp + 032h], bl
mov byte ptr [esp + 033h], bl
call near ptr sub_80bca0
mov edx, dword ptr [esp + 08Ch]
add esp, 0Ch
cmp edx, ebx
jle short loc_80afbf
mov eax, dword ptr [esp + 07Ch]
mov ecx, edx
add eax, 2
loc_80afae:
mov byte ptr [eax - 2], bl
mov byte ptr [eax - 1], bl
mov byte ptr [eax], bl
mov byte ptr [eax + 1], bl
add eax, 4
dec ecx
jne short loc_80afae
loc_80afbf:
mov eax, dword ptr [esi + 04000h]
mov ecx, dword ptr ds:[unk_8e26e0]
cmp eax, ebx
mov dword ptr [esp + 010h], ebx
je short loc_80b01b
cmp ecx, ebx
jle short loc_80b013
dec ecx
lea edi, [eax + 01Ch]
mov dword ptr [esp + 02Ch], ecx
mov ebp, 010h
loc_80afe4:
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [edi]
push ecx
push edx
call near ptr sub_80be60
mov edx, dword ptr [esp + 018h]
add esp, 8
add edx, eax
add edi, 4
dec ebp
mov dword ptr [esp + 010h], edx
jne short loc_80afe4
mov ecx, dword ptr ds:[unk_8e26e0]
mov edx, dword ptr [esp + 080h]
jmp short loc_80b01b
loc_80b013:
mov dword ptr [esp + 010h], 1
loc_80b01b:
mov edi, dword ptr [esp + 010h]
cmp edi, edx
jg short loc_80b086
mov esi, dword ptr [esi + 04000h]
xor eax, eax
cmp esi, ebx
je near ptr loc_80b47e
cmp ecx, ebx
jle short loc_80b069
lea ebx, [ecx - 1]
add esi, 01Ch
mov edi, 010h
loc_80b042:
mov ecx, dword ptr [esi]
push ebx
push eax
mov eax, dword ptr [esp + 084h]
push eax
push ecx
call near ptr sub_80beb0
add esp, 010h
add esi, 4
dec edi
jne short loc_80b042
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret
loc_80b069:
mov edx, dword ptr [esp + 07Ch]
push esi
push edx
call near ptr sub_80b490
mov eax, dword ptr [esp + 018h]
add esp, 8
mov byte ptr [esi + 018h], bl
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret
loc_80b086:
mov ebp, 1
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 0Ch], ebx
mov ecx, dword ptr ds:[unk_8e26e0]
mov eax, ebp
mov edx, ebp
shl eax, cl
mov dword ptr [esp + 038h], ebx
mov dword ptr [esp + 03Ch], ebx
mov dword ptr [esp + 040h], ebx
mov dword ptr [esp + 044h], ebx
mov dword ptr [esi + 010h], eax
mov ecx, dword ptr ds:[unk_8e26e0]
shl edx, cl
mov eax, ebp
mov dword ptr [esi + 014h], edx
mov ecx, dword ptr ds:[unk_8e26e0]
shl eax, cl
mov edx, ebp
mov dword ptr [esi + 018h], eax
mov ecx, dword ptr ds:[unk_8e26e0]
shl edx, cl
mov ecx, dword ptr [esi + 04000h]
lea eax, [esi + 02400h]
push eax
push esi
mov dword ptr [esi + 01Ch], edx
mov byte ptr [eax + 018h], bl
mov dword ptr [eax], ebx
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [eax + 010h], ebx
mov dword ptr [eax + 014h], ebx
mov eax, dword ptr ds:[unk_8e26e0]
lea edx, [esp + 040h]
push eax
push edx
push ecx
call near ptr sub_80b730
mov eax, dword ptr [esi + 02414h]
add esp, 014h
mov dword ptr [esi + 02000h], eax
mov eax, dword ptr [esp + 080h]
cmp eax, ebp
mov dword ptr [esp + 014h], ebp
jle near ptr loc_80b3d6
lea ecx, [esi + 020h]
lea edx, [esi + 02004h]
mov dword ptr [esp + 010h], ecx
lea eax, [esi + 02430h]
lea ecx, [esi + 0241Ch]
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 01Ch], ecx
jmp short loc_80b15a
loc_80b156:
mov ebp, dword ptr [esp + 014h]
loc_80b15a:
fld dword ptr ds:[fZero]
or ecx, 0FFFFFFFFh
xor edx, edx
cmp ebp, ebx
mov dword ptr [esp + 028h], ecx
jle near ptr loc_80b3d4
lea edi, [esi + 02000h]
loc_80b177:
fcom dword ptr [edi]
fnstsw ax
test ah, 5
jp short loc_80b18a
fstp st(0)
fld dword ptr [edi]
mov dword ptr [esp + 028h], edx
mov ecx, edx
loc_80b18a:
inc edx
add edi, 4
cmp edx, ebp
jl short loc_80b177
cmp ecx, -1
fstp st(0)
je near ptr loc_80b3d6
lea eax, [ecx*8]
mov edx, ecx
sub eax, ecx
lea ecx, [esp + 048h]
shl edx, 5
lea ebp, [esi + eax*4]
mov eax, dword ptr [esi + 04000h]
mov dword ptr [esp + 034h], ebp
add ebp, 02400h
push ebp
lea edi, [edx + esi*1]
push ecx
push ebx
push edi
push eax
mov dword ptr [esp + 044h], edi
mov dword ptr [esp + 040h], eax
call near ptr sub_80ba30
mov eax, dword ptr [esp + 040h]
lea edx, [esp + 05Ch]
fstp dword ptr [esp + 04Ch]
push ebp
push edx
push 1
push edi
push eax
call near ptr sub_80ba30
mov edx, dword ptr [esp + 054h]
lea ecx, [esp + 070h]
fstp dword ptr [esp + 064h]
push ebp
push ecx
push 2
push edi
push edx
call near ptr sub_80ba30
mov ecx, dword ptr [esp + 068h]
lea eax, [esp + 084h]
fstp dword ptr [esp + 07Ch]
push ebp
push eax
push 3
push edi
push ecx
call near ptr sub_80ba30
fstp dword ptr [esp + 094h]
add esp, 050h
xor edx, edx
xor ecx, ecx
mov dword ptr [esp + 02Ch], ebx
loc_80b231:
mov eax, dword ptr [esp + 02Ch]
fld dword ptr [esp + ecx*4 + 038h]
fcomp dword ptr [esp + eax*1 + 038h]
fnstsw ax
test ah, 5
jp short loc_80b251
lea eax, [ecx*4]
mov edx, ecx
mov dword ptr [esp + 02Ch], eax
loc_80b251:
inc ecx
cmp ecx, 4
jl short loc_80b231
fld dword ptr [esp + edx*4 + 038h]
fcomp dword ptr [ebp + 014h]
fnstsw ax
test ah, 5
jp near ptr loc_80b34d
mov eax, dword ptr [esp + 030h]
mov esi, edi
mov edi, dword ptr [esp + 010h]
mov ecx, 8
rep movsd
mov edi, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 084h]
xor ecx, ecx
push ebp
mov cl, byte ptr [esp + edx*4 + 04Ch]
push eax
mov dword ptr [edi + edx*4], ecx
mov dword ptr [eax + edx*4 + 010h], ecx
mov ecx, dword ptr [esi + 04000h]
mov byte ptr [ebp + 018h], bl
mov dword ptr [ebp], ebx
mov dword ptr [ebp + 4], ebx
mov dword ptr [ebp + 8], ebx
mov dword ptr [ebp + 0Ch], ebx
mov dword ptr [ebp + 010h], ebx
mov dword ptr [ebp + 014h], ebx
mov edx, dword ptr ds:[unk_8e26e0]
lea eax, [esp + 060h]
push edx
push eax
push ecx
mov dword ptr [esp + 06Ch], ebx
mov dword ptr [esp + 070h], ebx
mov dword ptr [esp + 074h], ebx
mov dword ptr [esp + 078h], ebx
call near ptr sub_80b730
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esi + 04000h]
push eax
push edi
mov byte ptr [eax + 018h], bl
mov dword ptr [eax], ebx
mov dword ptr [eax + 4], ebx
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [eax + 010h], ebx
mov dword ptr [eax + 014h], ebx
mov edx, dword ptr ds:[unk_8e26e0]
lea eax, [esp + 084h]
push edx
push eax
push ecx
mov dword ptr [esp + 090h], ebx
mov dword ptr [esp + 094h], ebx
mov dword ptr [esp + 098h], ebx
mov dword ptr [esp + 09Ch], ebx
call near ptr sub_80b730
mov ecx, dword ptr [esp + 05Ch]
mov eax, dword ptr [esp + 050h]
add esp, 028h
mov edx, dword ptr [ecx + 02414h]
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esi + eax*4 + 02000h], edx
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [ecx]
mov ecx, 01Ch
mov dword ptr [eax], edx
jmp short loc_80b390
loc_80b34d:
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 01Ch]
dec eax
mov dword ptr [esi + ecx*4 + 02000h], ebx
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 020h]
mov ecx, 01Ch
sub ebp, 4
sub edi, 020h
sub edx, ecx
sub eax, ecx
mov dword ptr [esp + 018h], ebp
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
loc_80b390:
mov edx, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 010h]
add edx, 4
add edi, ecx
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esp + 020h]
add edx, ecx
mov ecx, dword ptr [esp + 080h]
inc eax
add ebp, 020h
cmp eax, ecx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 020h], edx
jl near ptr loc_80b156
jmp short loc_80b3d6
loc_80b3d4:
fstp st(0)
loc_80b3d6:
mov eax, dword ptr [esp + 080h]
xor edi, edi
cmp eax, ebx
jle near ptr loc_80b480
mov edx, dword ptr [esp + 07Ch]
lea eax, [esi + 02400h]
mov dword ptr [esp + 084h], edx
mov ebp, esi
mov dword ptr [esp + 07Ch], eax
loc_80b3fe:
mov eax, dword ptr ds:[unk_8e26e0]
mov edx, dword ptr [esi + 04000h]
push edi
push ebp
lea ecx, [esp + 070h]
push eax
push ecx
push edx
mov dword ptr [esp + 07Ch], ebx
mov dword ptr [esp + 080h], ebx
mov dword ptr [esp + 084h], ebx
mov dword ptr [esp + 088h], ebx
call near ptr sub_80b5d0
mov eax, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 098h]
push eax
push ecx
call near ptr sub_80b490
mov edx, dword ptr [esp + 098h]
mov ecx, dword ptr [esp + 0A0h]
mov eax, dword ptr [esp + 09Ch]
add esp, 01Ch
inc edi
add ebp, 020h
add edx, 01Ch
add ecx, 4
cmp edi, eax
mov dword ptr [esp + 07Ch], edx
mov dword ptr [esp + 084h], ecx
jl short loc_80b3fe
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret
loc_80b47e:
mov eax, edi
loc_80b480:
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
