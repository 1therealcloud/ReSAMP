.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7e09b0
public loc_7e09f2
public loc_7e09fa
public loc_7e0a1e
public loc_7e0a2d
public loc_7e0a31
public loc_7e0a6c
public loc_7e0ab8
public loc_7e0ae8
public loc_7e0b0d
public loc_7e0b17
.text segment byte public use32 'CODE'
sub_7e09b0:
sub esp, 014h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 028h]
mov esi, dword ptr [edi + 024h]
mov eax, dword ptr [edi + 074h]
mov edx, dword ptr [edi + 064h]
mov ecx, dword ptr [edi + 030h]
mov ebp, dword ptr [edi + 070h]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [edi + 088h]
lea ebx, [esi - 0106h]
add ecx, edx
cmp edx, ebx
mov dword ptr [esp + 018h], eax
jbe short loc_7e09f2
sub edx, esi
add edx, 0106h
mov dword ptr [esp + 01Ch], edx
jmp short loc_7e09fa
loc_7e09f2:
mov dword ptr [esp + 01Ch], 0
loc_7e09fa:
mov dl, byte ptr [ecx + ebp*1 - 1]
lea ebx, [ecx + 0102h]
mov byte ptr [esp + 028h], dl
mov dl, byte ptr [ecx + ebp*1]
mov byte ptr [esp + 013h], dl
mov edx, dword ptr [edi + 084h]
cmp ebp, edx
jb short loc_7e0a1e
shr dword ptr [esp + 014h], 2
loc_7e0a1e:
mov edx, dword ptr [edi + 06Ch]
cmp eax, edx
mov dword ptr [esp + 020h], edx
jbe short loc_7e0a2d
mov dword ptr [esp + 018h], edx
loc_7e0a2d:
mov esi, dword ptr [esp + 02Ch]
loc_7e0a31:
mov edx, dword ptr [edi + 030h]
mov al, byte ptr [esp + 013h]
add edx, esi
cmp byte ptr [edx + ebp*1], al
jne near ptr loc_7e0ae8
mov al, byte ptr [esp + 028h]
cmp byte ptr [edx + ebp*1 - 1], al
jne near ptr loc_7e0ae8
mov al, byte ptr [edx]
cmp al, byte ptr [ecx]
jne near ptr loc_7e0ae8
mov al, byte ptr [edx + 1]
inc edx
cmp al, byte ptr [ecx + 1]
jne near ptr loc_7e0ae8
add ecx, 2
inc edx
loc_7e0a6c:
mov al, byte ptr [ecx + 1]
inc ecx
inc edx
cmp al, byte ptr [edx]
jne short loc_7e0ab8
mov al, byte ptr [ecx + 1]
inc ecx
inc edx
cmp al, byte ptr [edx]
jne short loc_7e0ab8
mov al, byte ptr [ecx + 1]
inc ecx
inc edx
cmp al, byte ptr [edx]
jne short loc_7e0ab8
mov al, byte ptr [ecx + 1]
inc ecx
inc edx
cmp al, byte ptr [edx]
jne short loc_7e0ab8
mov al, byte ptr [ecx + 1]
inc ecx
inc edx
cmp al, byte ptr [edx]
jne short loc_7e0ab8
mov al, byte ptr [ecx + 1]
inc ecx
inc edx
cmp al, byte ptr [edx]
jne short loc_7e0ab8
mov al, byte ptr [ecx + 1]
inc ecx
inc edx
cmp al, byte ptr [edx]
jne short loc_7e0ab8
mov al, byte ptr [ecx + 1]
inc ecx
inc edx
cmp al, byte ptr [edx]
jne short loc_7e0ab8
cmp ecx, ebx
jb short loc_7e0a6c
loc_7e0ab8:
mov edx, ecx
lea ecx, [ebx - 0102h]
sub edx, ebx
add edx, 0102h
cmp edx, ebp
jle short loc_7e0ae8
mov eax, dword ptr [esp + 018h]
mov dword ptr [edi + 068h], esi
cmp edx, eax
mov ebp, edx
jge short loc_7e0b0d
mov al, byte ptr [edx + ecx*1 - 1]
mov dl, byte ptr [edx + ecx*1]
mov byte ptr [esp + 028h], al
mov byte ptr [esp + 013h], dl
loc_7e0ae8:
mov edx, dword ptr [edi + 02Ch]
mov eax, dword ptr [edi + 038h]
and edx, esi
xor esi, esi
mov si, word ptr [eax + edx*2]
mov eax, dword ptr [esp + 01Ch]
cmp esi, eax
jbe short loc_7e0b0d
mov eax, dword ptr [esp + 014h]
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_7e0a31
loc_7e0b0d:
mov eax, dword ptr [esp + 020h]
cmp ebp, eax
ja short loc_7e0b17
mov eax, ebp
loc_7e0b17:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
db 090h
.text ends
end
