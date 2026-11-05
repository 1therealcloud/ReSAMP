.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_785538:near
public sub_7a9add
public loc_7a9af6
public loc_7a9b08
public loc_7a9b3b
public loc_7a9b42
public loc_7a9bb0
public loc_7a9bd1
public loc_7a9bd6
public loc_7a9be4
public loc_7a9be7
public loc_7a9bf8
public loc_7a9c14
public loc_7a9c27
public loc_7a9c2a
public loc_7a9c4a
public loc_7a9c6c
public loc_7a9c82
public loc_7a9c84
public loc_7a9c85
public loc_7a9c8b
public loc_7a9c94
.text segment byte public use32 'CODE'
sub_7a9add:
push ebp
mov ebp, esp
sub esp, 060h
push ebx
mov ebx, dword ptr [ebp + 8]
test ebx, ebx
push esi
mov esi, ecx
jne short loc_7a9af6
xor eax, eax
inc eax
jmp near ptr loc_7a9c85
loc_7a9af6:
mov ecx, ebx
call near ptr sub_785538
test eax, eax
je short loc_7a9b08
xor eax, eax
jmp near ptr loc_7a9c85
loc_7a9b08:
mov ecx, dword ptr [ebx]
mov eax, dword ptr [ebx + 4]
push edi
mov edi, ecx
and edi, 0FFFFFFh
xor edx, edx
div edi
and ecx, 0FF000000h
cmp ecx, 0F7000000h
mov dword ptr [ebp - 0Ch], eax
je short loc_7a9b3b
cmp ecx, 0F8000000h
je short loc_7a9b3b
cmp ecx, 0F9000000h
jne short loc_7a9b42
loc_7a9b3b:
mov dword ptr [ebp - 0Ch], 2
loc_7a9b42:
xor eax, eax
inc eax
cmp dword ptr [ebp - 0Ch], eax
jbe near ptr loc_7a9c82
mov ecx, dword ptr [esi + 058h]
mov edx, dword ptr [esi + 054h]
shl ecx, 2
and dword ptr [ebp + ecx*1 - 040h], 0
mov dword ptr [ebp + 8], ecx
mov ecx, dword ptr [esi + 060h]
shl ecx, 2
and dword ptr [ebp + ecx*1 - 040h], 0
shl edx, 2
and dword ptr [ebp + edx*1 - 040h], 0
mov dword ptr [ebp - 01Ch], edx
mov edx, dword ptr [ebp + 8]
mov dword ptr [ebp + edx*1 - 060h], eax
mov dword ptr [ebp + ecx*1 - 060h], 3
mov ecx, dword ptr [ebp - 01Ch]
mov dword ptr [ebp + ecx*1 - 060h], eax
xor eax, eax
cmp dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 8], eax
jbe near ptr loc_7a9c82
mov ecx, dword ptr [ebx + 8]
mov ebx, dword ptr [esi + 014h]
mov eax, edi
shl eax, 2
mov dword ptr [ebp - 020h], ecx
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 01Ch], ecx
loc_7a9bb0:
mov eax, dword ptr [ecx]
mov edi, dword ptr [ebx + eax*4]
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [edi]
mov ecx, dword ptr [eax + edx*4]
mov ecx, dword ptr [ecx + 4]
mov eax, ecx
and eax, 0100h
je short loc_7a9bd6
test cl, 040h
jne short loc_7a9bd6
mov eax, dword ptr [esi + 054h]
loc_7a9bd1:
mov dword ptr [ebp - 4], eax
jmp short loc_7a9be7
loc_7a9bd6:
test cl, 8
je short loc_7a9be4
test eax, eax
jne short loc_7a9be4
mov eax, dword ptr [esi + 058h]
jmp short loc_7a9bd1
loc_7a9be4:
mov dword ptr [ebp - 4], edx
loc_7a9be7:
mov eax, dword ptr [ebp - 8]
and dword ptr [ebp + 8], 0
test eax, eax
jbe short loc_7a9c2a
mov eax, dword ptr [ebp - 020h]
mov dword ptr [ebp - 010h], eax
loc_7a9bf8:
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ebx + eax*4]
cmp edx, dword ptr [ecx]
jne short loc_7a9c14
mov eax, dword ptr [edi + 4]
cmp eax, dword ptr [ecx + 4]
jne short loc_7a9c14
mov eax, dword ptr [edi + 8]
cmp eax, dword ptr [ecx + 8]
je short loc_7a9c27
loc_7a9c14:
mov eax, dword ptr [ebp - 018h]
add dword ptr [ebp - 010h], eax
inc dword ptr [ebp + 8]
mov eax, dword ptr [ebp - 8]
cmp dword ptr [ebp + 8], eax
jb short loc_7a9bf8
jmp short loc_7a9c2a
loc_7a9c27:
mov eax, dword ptr [ebp - 8]
loc_7a9c2a:
cmp dword ptr [ebp + 8], eax
jne short loc_7a9c4a
mov ecx, dword ptr [ebp - 4]
cmp ecx, 8
jae short loc_7a9c4a
mov edx, ecx
shl edx, 2
lea ecx, [ebp + edx*1 - 040h]
inc dword ptr [ecx]
mov ecx, dword ptr [ecx]
cmp ecx, dword ptr [ebp + edx*1 - 060h]
ja short loc_7a9c8b
loc_7a9c4a:
mov ecx, dword ptr [esi + 030h]
and ecx, 0FFFFh
cmp ecx, 0200h
jb short loc_7a9c6c
mov ecx, dword ptr [ebp - 4]
cmp dword ptr [esi + 054h], ecx
jne short loc_7a9c6c
inc dword ptr [ebp - 014h]
cmp dword ptr [ebp - 014h], 2
ja short loc_7a9c8b
loc_7a9c6c:
mov ecx, dword ptr [ebp - 01Ch]
add ecx, dword ptr [ebp - 018h]
inc eax
cmp eax, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 8], eax
mov dword ptr [ebp - 01Ch], ecx
jb near ptr loc_7a9bb0
loc_7a9c82:
xor eax, eax
loc_7a9c84:
pop edi
loc_7a9c85:
pop esi
pop ebx
leave
ret 8
loc_7a9c8b:
mov ecx, dword ptr [ebp + 0Ch]
test ecx, ecx
je short loc_7a9c94
mov dword ptr [ecx], eax
loc_7a9c94:
xor eax, eax
inc eax
jmp short loc_7a9c84
.text ends
end
