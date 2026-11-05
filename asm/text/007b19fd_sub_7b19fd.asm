.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aComplementOppo:byte
extern sub_789a10:near
extern sub_7b0d9c:near
extern unk_85a310:byte
public sub_7b19fd
public loc_7b1a1a
public loc_7b1a23
public loc_7b1a3c
public loc_7b1a6a
public loc_7b1a81
public loc_7b1a92
public loc_7b1aa8
public loc_7b1ae2
public loc_7b1b0b
public loc_7b1b1b
public loc_7b1b32
public loc_7b1b45
public loc_7b1b71
public loc_7b1b75
public loc_7b1b78
public loc_7b1b79
.text segment byte public use32 'CODE'
sub_7b19fd:
push ebp
mov ebp, esp
sub esp, 014h
and dword ptr [ebp - 4], 0
push esi
xor edx, edx
mov esi, ecx
mov ecx, dword ptr [ebp + 8]
inc edx
test ecx, ecx
push edi
je short loc_7b1a1a
mov dword ptr [ebp - 4], edx
jmp short loc_7b1a23
loc_7b1a1a:
mov ecx, dword ptr [esi + 098h]
mov dword ptr [ebp + 8], ecx
loc_7b1a23:
mov eax, dword ptr [ecx]
mov edi, eax
and edi, 0FF000000h
cmp edi, 024000000h
je short loc_7b1a3c
mov eax, edx
jmp near ptr loc_7b1b79
loc_7b1a3c:
and eax, 0FFFFFFh
mov edx, eax
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [esi + 010h]
push ebx
lea edi, [eax + edx*4]
mov ebx, dword ptr [edi]
mov dword ptr [ebp - 014h], edx
mov edx, dword ptr [esi + 014h]
mov ebx, dword ptr [edx + ebx*4]
mov ebx, dword ptr [ebx]
mov ebx, dword ptr [ecx + ebx*4]
test byte ptr [ebx + 4], 080h
je short loc_7b1a6a
mov dword ptr [ebp - 010h], eax
mov eax, edi
jmp short loc_7b1a81
loc_7b1a6a:
mov ebx, dword ptr [eax]
mov ebx, dword ptr [edx + ebx*4]
mov ebx, dword ptr [ebx]
mov ecx, dword ptr [ecx + ebx*4]
test byte ptr [ecx + 4], 080h
je near ptr loc_7b1b75
mov dword ptr [ebp - 010h], edi
loc_7b1a81:
mov ebx, dword ptr [esi + 098h]
cmp ebx, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp - 010h]
je short loc_7b1a92
mov ecx, dword ptr [ebx + 8]
loc_7b1a92:
xor edi, edi
cmp dword ptr [ebp - 014h], edi
mov dword ptr [esi + 0F0h], edi
mov dword ptr [ebp - 0Ch], edi
jbe short loc_7b1b1b
mov dword ptr [ebp - 8], eax
sub dword ptr [ebp - 8], ecx
loc_7b1aa8:
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax + ecx*1]
mov eax, dword ptr [edx + eax*4]
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 044h
jp near ptr loc_7b1b75
cmp dword ptr [ebp - 4], edi
jne short loc_7b1ae2
mov eax, dword ptr [ecx]
mov eax, dword ptr [edx + eax*4]
mov eax, dword ptr [eax + 020h]
and eax, 0F0000h
cmp eax, 080000h
jne near ptr loc_7b1b75
loc_7b1ae2:
mov eax, dword ptr [ecx]
mov edi, dword ptr [edx + eax*4]
test byte ptr [edi + 021h], 2
jne short loc_7b1b0b
xor eax, eax
cmp dword ptr [ebp - 4], eax
sete al
lea eax, [eax*4 + 014h]
test dword ptr [edi + 018h], eax
jne short loc_7b1b0b
mov dword ptr [esi + 0F0h], 1
loc_7b1b0b:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
add ecx, 4
xor edi, edi
cmp eax, dword ptr [ebp - 014h]
jb short loc_7b1aa8
loc_7b1b1b:
cmp dword ptr [ebp - 4], edi
mov ecx, esi
je short loc_7b1b32
push dword ptr [ebp + 8]
mov eax, 010000h
push eax
push dword ptr [ebx + 8]
push edi
push eax
jmp short loc_7b1b45
loc_7b1b32:
push edi
push 090000h
push dword ptr [ebp - 010h]
push 080000h
push 010000h
loc_7b1b45:
call near ptr sub_7b0d9c
cmp dword ptr [esi + 0F0h], 2
mov edi, eax
jne short loc_7b1b71
mov eax, dword ptr [esi + 098h]
push offset aComplementOppo
push 0125Eh
push dword ptr [eax + 034h]
push esi
call near ptr sub_789a10
add esp, 010h
loc_7b1b71:
mov eax, edi
jmp short loc_7b1b78
loc_7b1b75:
xor eax, eax
inc eax
loc_7b1b78:
pop ebx
loc_7b1b79:
pop edi
pop esi
leave
ret 4
.text ends
end
