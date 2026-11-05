.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErr_16:byte
extern sub_7899a1:near
public sub_7a5eea
public loc_7a5f18
public loc_7a5f2d
public loc_7a5f32
public loc_7a5f54
public loc_7a5f5b
public loc_7a5f62
public loc_7a5f67
public loc_7a5f8b
public loc_7a5f94
public loc_7a5f9b
public loc_7a5fc4
public loc_7a5fca
public loc_7a5fcd
public loc_7a5fd3
public loc_7a5fe8
public loc_7a6007
.text segment byte public use32 'CODE'
sub_7a5eea:
push ebp
mov ebp, esp
push ecx
mov edx, dword ptr [ebp + 8]
push ebx
push esi
push edi
xor edi, edi
cmp dword ptr [ebp + 0Ch], edi
mov esi, ecx
mov dword ptr [ebp - 4], edi
jbe short loc_7a5f18
mov eax, dword ptr [edx]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax]
cmp eax, dword ptr [esi + 05Ch]
jne short loc_7a5f18
mov dword ptr [ebp - 4], 0F0000h
jmp short loc_7a5f94
loc_7a5f18:
mov eax, dword ptr [edx]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
test byte ptr [eax + 021h], 2
je short loc_7a5f2d
mov dword ptr [ebp - 4], 0100000h
loc_7a5f2d:
cmp dword ptr [ebp + 0Ch], edi
jbe short loc_7a5f94
loc_7a5f32:
mov eax, dword ptr [edx + edi*4]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 0Ch]
xor ebx, ebx
sub eax, ebx
je short loc_7a5f62
dec eax
je short loc_7a5f5b
dec eax
je short loc_7a5f54
dec eax
jne short loc_7a5f67
mov ebx, 080000h
jmp short loc_7a5f67
loc_7a5f54:
mov ebx, 040000h
jmp short loc_7a5f67
loc_7a5f5b:
mov ebx, 020000h
jmp short loc_7a5f67
loc_7a5f62:
mov ebx, 010000h
loc_7a5f67:
test dword ptr [ebp - 4], ebx
je short loc_7a5f8b
mov eax, dword ptr [esi + 098h]
push offset aInternalErr_16
push 012D5h
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
mov edx, dword ptr [ebp + 8]
add esp, 010h
loc_7a5f8b:
or dword ptr [ebp - 4], ebx
inc edi
cmp edi, dword ptr [ebp + 0Ch]
jb short loc_7a5f32
loc_7a5f94:
xor ecx, ecx
cmp ecx, dword ptr [ebp + 0Ch]
jae short loc_7a5fcd
loc_7a5f9b:
mov edi, dword ptr [edx + ecx*4]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edi*4]
test byte ptr [eax + 01Bh], 2
jne short loc_7a5fc4
mov edi, dword ptr [eax]
mov ebx, dword ptr [esi + 010h]
mov edi, dword ptr [ebx + edi*4]
test byte ptr [edi + 4], 1
je short loc_7a5fca
cmp dword ptr [eax + 02Ch], -1
je short loc_7a5fca
cmp dword ptr [eax + 038h], -1
jne short loc_7a5fca
loc_7a5fc4:
inc ecx
cmp ecx, dword ptr [ebp + 0Ch]
jb short loc_7a5f9b
loc_7a5fca:
cmp ecx, dword ptr [ebp + 0Ch]
loc_7a5fcd:
jne short loc_7a5fd3
or byte ptr [ebp - 2], 020h
loc_7a5fd3:
test byte ptr [esi + 034h], 1
je short loc_7a6007
xor ecx, ecx
cmp dword ptr [esi + 0B8h], ecx
je short loc_7a6007
cmp dword ptr [ebp + 0Ch], ecx
jbe short loc_7a6007
loc_7a5fe8:
mov eax, dword ptr [esi + 0BCh]
mov ebx, dword ptr [edx + ecx*4]
mov edi, dword ptr [esi + 0B8h]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*2]
inc ecx
cmp ecx, dword ptr [ebp + 0Ch]
mov dword ptr [edi + eax*4 - 010h], ebx
jb short loc_7a5fe8
loc_7a6007:
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp - 4]
pop edi
pop esi
mov dword ptr [eax], ecx
xor eax, eax
pop ebx
leave
ret 010h
.text ends
end
