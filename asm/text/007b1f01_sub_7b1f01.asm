.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ae7bb:near
extern sub_7af123:near
public sub_7b1f01
public loc_7b1f69
public loc_7b1f81
public loc_7b2056
public loc_7b205a
public loc_7b2073
public loc_7b2076
.text segment byte public use32 'CODE'
sub_7b1f01:
push ebp
mov ebp, esp
sub esp, 028h
push ebx
push esi
mov esi, dword ptr [ecx + 098h]
mov eax, dword ptr [esi]
mov ebx, eax
mov edx, 0FFFFFFh
and eax, 0FF000000h
and ebx, edx
cmp eax, 0F5000000h
push edi
mov dword ptr [ebp - 8], ecx
jne near ptr loc_7b2073
mov eax, dword ptr [ecx + 094h]
mov dword ptr [ebp - 4], eax
push 2
lea eax, [ebp - 018h]
push eax
mov eax, ebx
and eax, edx
push esi
or eax, 025000000h
push eax
call near ptr sub_7af123
mov ecx, dword ptr [ebp - 010h]
test ecx, ecx
je near ptr loc_7b2073
and dword ptr [ebp - 0Ch], 0
test ebx, ebx
jbe short loc_7b1f81
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [ecx + 010h]
lea eax, [eax + ebx*8]
loc_7b1f69:
mov edi, dword ptr [eax]
cmp edi, dword ptr [edx]
jne near ptr loc_7b2073
inc dword ptr [ebp - 0Ch]
add eax, 4
add edx, 4
cmp dword ptr [ebp - 0Ch], ebx
jb short loc_7b1f69
loc_7b1f81:
push dword ptr [ebp - 4]
mov edi, dword ptr [esi + 8]
push esi
mov eax, ebx
mov ebx, dword ptr [ecx + 8]
shl eax, 2
push ecx
mov ecx, dword ptr [ebp - 8]
lea edx, [eax + edi*1]
add eax, ebx
push eax
push ebx
push edx
push edi
mov dword ptr [ebp - 024h], edx
mov dword ptr [ebp - 01Ch], eax
call near ptr sub_7ae7bb
test eax, eax
je near ptr loc_7b2056
push dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
push esi
push dword ptr [ebp - 010h]
push dword ptr [ebp - 01Ch]
push ebx
push edi
push dword ptr [ebp - 024h]
call near ptr sub_7ae7bb
test eax, eax
je near ptr loc_7b2056
push dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
push esi
push dword ptr [ebp - 010h]
push ebx
push dword ptr [ebp - 01Ch]
push dword ptr [ebp - 024h]
push edi
call near ptr sub_7ae7bb
test eax, eax
je short loc_7b2056
push dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
push esi
push dword ptr [ebp - 010h]
push ebx
push dword ptr [ebp - 01Ch]
push edi
push dword ptr [ebp - 024h]
call near ptr sub_7ae7bb
test eax, eax
je short loc_7b2056
push dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
push esi
push dword ptr [ebp - 010h]
push dword ptr [ebp - 024h]
push edi
push dword ptr [ebp - 01Ch]
push ebx
call near ptr sub_7ae7bb
test eax, eax
je short loc_7b2056
push dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
push esi
push dword ptr [ebp - 010h]
push dword ptr [ebp - 024h]
push edi
push ebx
push dword ptr [ebp - 01Ch]
call near ptr sub_7ae7bb
test eax, eax
je short loc_7b2056
push dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
push esi
push dword ptr [ebp - 010h]
push edi
push dword ptr [ebp - 024h]
push dword ptr [ebp - 01Ch]
push ebx
call near ptr sub_7ae7bb
test eax, eax
jne short loc_7b205a
loc_7b2056:
xor eax, eax
jmp short loc_7b2076
loc_7b205a:
push dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 8]
push esi
push dword ptr [ebp - 010h]
push edi
push dword ptr [ebp - 024h]
push ebx
push dword ptr [ebp - 01Ch]
call near ptr sub_7ae7bb
jmp short loc_7b2076
loc_7b2073:
xor eax, eax
inc eax
loc_7b2076:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
