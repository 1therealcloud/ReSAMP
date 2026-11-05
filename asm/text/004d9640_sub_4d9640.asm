.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4d8490:near
extern unk_8593a0:byte
public sub_4d9640
public loc_4d96f8
public loc_4d9702
public loc_4d972a
public loc_4d9735
public loc_4d9786
.text segment byte public use32 'CODE'
sub_4d9640:
sub esp, 03Ch
push ebx
mov ebx, ecx
mov edx, dword ptr [ebx + 0DA0h]
push ebp
xor ebp, ebp
cmp edx, ebp
mov dword ptr [esp + 8], ebp
je near ptr loc_4d96f8
push edi
xor eax, eax
mov ecx, 9
lea edi, [esp + 024h]
rep stosd
push ebp
lea ecx, [esp + 010h]
push ecx
lea ecx, [esp + 02Ch]
push ecx
mov dword ptr [esp + 030h], 024h
mov dword ptr [esp + 034h], 011h
mov dword ptr [esp + 038h], ebp
mov dword ptr [esp + 040h], ebp
mov eax, dword ptr [edx]
push edx
call dword ptr [eax + 0Ch]
test eax, eax
pop edi
jl short loc_4d96f8
mov eax, dword ptr [esp + 050h]
mov ecx, dword ptr [esp + 048h]
xor edx, edx
mov dword ptr [esp + 0Ch], edx
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], edx
mov word ptr [esp + 01Ah], ax
shr ax, 3
mov word ptr [esp + 01Ch], dx
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 010h], edx
mov word ptr [esp + 0Ch], 1
mov word ptr [esp + 0Eh], cx
imul eax, ecx
mov word ptr [esp + 018h], ax
movzx eax, ax
imul eax, edx
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
lea edx, [esp + 0Ch]
push edx
push eax
call dword ptr [ecx + 038h]
test eax, eax
jge short loc_4d9702
loc_4d96f8:
pop ebp
xor al, al
pop ebx
add esp, 03Ch
ret 0Ch
loc_4d9702:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
push esi
lea esi, [ebx + 0E0Ch]
push esi
push offset unk_8593a0
push eax
call dword ptr [ecx]
test eax, eax
jge short loc_4d9735
mov eax, dword ptr [esp + 0Ch]
cmp eax, ebp
je short loc_4d972a
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_4d972a:
pop esi
pop ebp
xor al, al
pop ebx
add esp, 03Ch
ret 0Ch
loc_4d9735:
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax]
push 1
push ebp
push ebp
push ebp
push eax
call dword ptr [ecx + 038h]
mov eax, dword ptr [esi]
mov edx, dword ptr [eax]
push 1
push 0BF800000h
push ebp
push ebp
push ebp
push 03F800000h
push ebp
push eax
call dword ptr [edx + 034h]
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax]
push 1
push ebp
push eax
call dword ptr [ecx + 03Ch]
mov eax, dword ptr [esi]
mov edx, dword ptr [eax]
push 1
push ebp
push eax
call dword ptr [edx + 030h]
mov esi, dword ptr [esi]
mov eax, dword ptr [esi]
push esi
call dword ptr [eax + 044h]
mov eax, dword ptr [esp + 0Ch]
cmp eax, ebp
je short loc_4d9786
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4d9786:
mov ecx, ebx
mov dword ptr [esp + 0Ch], ebp
call near ptr sub_4d8490
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 03Ch
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
