.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpTriStripGetStrip:near
public __rpTriStripMeshCreateOutput
public loc_75c9fd
public loc_75ca1f
public loc_75ca5e
public loc_75ca6b
public loc_75ca6f
public loc_75ca87
public loc_75ca8a
public loc_75caa8
public loc_75caaf
public loc_75caca
public loc_75cad2
public loc_75cb22
public loc_75cb2d
public loc_75cb5a
public loc_75cb7c
public loc_75cb92
public loc_75cb96
public loc_75cba2
public loc_75cbb4
public loc_75cbb6
public loc_75cbba
public loc_75cbbc
public loc_75cbf3
public loc_75cc11
public loc_75cc2b
public loc_75cc31
public loc_75cc39
public loc_75cc5c
public loc_75cc6d
public loc_75cc88
public loc_75cc8b
public loc_75ccaa
public loc_75ccb8
public loc_75ccc5
public loc_75ccc9
public loc_75cce7
public loc_75cd02
public loc_75cd08
public loc_75cd0d
public loc_75cd1b
public loc_75cd31
public loc_75cd47
public loc_75cd4e
public loc_75cd53
public loc_75cd61
public loc_75cd8b
public loc_75cd98
public loc_75cdb0
public loc_75cdb5
public loc_75cdc5
public loc_75cdcf
public loc_75cde7
public loc_75ce11
public loc_75ce1e
public loc_75ce36
public loc_75ce3b
public loc_75ce4b
public loc_75ce55
public loc_75ce6a
public loc_75ce99
public loc_75cea6
public loc_75cebd
public loc_75cec0
public loc_75cee1
public loc_75cee9
public loc_75cef8
public loc_75cf2e
public loc_75cf7c
public loc_75cf89
public loc_75cf8d
public loc_75cfa5
public loc_75cfa8
public loc_75cfaf
public loc_75cfc3
public loc_75cfd6
public loc_75cfec
public loc_75d029
public loc_75d035
public loc_75d039
public loc_75d03d
public loc_75d045
public loc_75d055
public loc_75d0a8
public loc_75d0b5
public loc_75d0b9
public loc_75d0d1
public loc_75d0d6
public loc_75d0e1
public loc_75d105
public loc_75d112
public loc_75d116
public loc_75d12e
public loc_75d133
public loc_75d13e
public loc_75d152
public loc_75d15c
public loc_75d164
public loc_75d167
public loc_75d193
public loc_75d1de
public loc_75d203
public loc_75d228
.text segment byte public use32 'CODE'
__rpTriStripMeshCreateOutput:
sub esp, 028h
mov ecx, dword ptr [esp + 034h]
xor eax, eax
push ebx
push ebp
mov edx, dword ptr [ecx]
push esi
test edx, edx
mov edx, dword ptr [esp + 03Ch]
push edi
sete al
mov esi, dword ptr [edx]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 03Ch]
add eax, 4
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 014h], eax
loc_75c9fd:
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 014h]
cmp eax, ecx
jne near ptr loc_75cb2d
mov ebp, dword ptr [ecx]
cmp ebp, ecx
mov dword ptr [esp + 014h], ebp
je near ptr loc_75cad2
mov ebx, dword ptr [esp + 010h]
loc_75ca1f:
lea ecx, [esp + 03Ch]
lea edx, [esp + 044h]
push ecx
lea eax, [esp + 01Ch]
push edx
lea ecx, [esp + 02Ch]
push eax
lea edx, [esp + 038h]
push ecx
lea eax, [esp + 02Ch]
push edx
push eax
push ebp
call near ptr __rpTriStripGetStrip
add esp, 01Ch
test ebx, ebx
je short loc_75caaf
mov edi, dword ptr [esp + 01Ch]
xor eax, eax
mov ecx, dword ptr [edi + 018h]
test ecx, ecx
jbe short loc_75ca6f
mov ebp, dword ptr [esp + 018h]
lea edx, [edi + 028h]
loc_75ca5e:
cmp bp, word ptr [edx]
je short loc_75ca6b
inc eax
add edx, 2
cmp eax, ecx
jb short loc_75ca5e
loc_75ca6b:
mov ebp, dword ptr [esp + 014h]
loc_75ca6f:
inc eax
xor edx, edx
div ecx
mov cx, word ptr [esp + 044h]
xor eax, eax
cmp cx, word ptr [edi + edx*2 + 028h]
jne short loc_75ca87
cmp ebx, 1
jmp short loc_75ca8a
loc_75ca87:
cmp ebx, 2
loc_75ca8a:
sete al
test eax, eax
jne short loc_75caa8
mov ebp, dword ptr [ebp]
mov eax, dword ptr [esp + 020h]
cmp ebp, eax
mov dword ptr [esp + 014h], ebp
jne near ptr loc_75ca1f
mov ecx, eax
jmp short loc_75cad2
loc_75caa8:
xor ebx, 3
mov dword ptr [esp + 010h], ebx
loc_75caaf:
mov edx, dword ptr [esp + 040h]
cmp esi, dword ptr [edx]
je short loc_75caca
mov ax, word ptr [esi - 2]
mov word ptr [esi], ax
mov cx, word ptr [esp + 018h]
mov word ptr [esi + 2], cx
add esi, 4
loc_75caca:
mov ecx, dword ptr [esp + 020h]
cmp ebp, ecx
jne short loc_75cb2d
loc_75cad2:
mov eax, dword ptr [ecx]
cmp eax, ecx
mov dword ptr [esp + 014h], eax
je near ptr loc_75d228
lea edx, [esp + 03Ch]
lea ecx, [esp + 044h]
push edx
push ecx
lea edx, [esp + 020h]
lea ecx, [esp + 02Ch]
push edx
push ecx
lea edx, [esp + 03Ch]
lea ecx, [esp + 02Ch]
push edx
push ecx
push eax
call near ptr __rpTriStripGetStrip
mov edx, dword ptr [esp + 05Ch]
add esp, 01Ch
cmp esi, dword ptr [edx]
je short loc_75cb22
mov ax, word ptr [esi - 2]
mov word ptr [esi], ax
mov cx, word ptr [esp + 018h]
mov word ptr [esi + 2], cx
add esi, 4
loc_75cb22:
mov dx, word ptr [esp + 018h]
mov word ptr [esi], dx
add esi, 2
loc_75cb2d:
mov ax, word ptr [esp + 018h]
mov word ptr [esi], ax
mov cx, word ptr [esp + 044h]
add esi, 2
mov word ptr [esi], cx
mov dx, word ptr [esp + 03Ch]
add esi, 2
mov word ptr [esi], dx
mov eax, dword ptr [esp + 02Ch]
add esi, 2
test eax, eax
je near ptr loc_75cef8
loc_75cb5a:
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 01Ch], eax
test edx, edx
mov dword ptr [esp + 02Ch], edx
je short loc_75cbba
mov ebx, dword ptr [edx + 018h]
xor ebp, ebp
xor ecx, ecx
mov dword ptr [esp + 034h], ebp
test ebx, ebx
jbe short loc_75cbb6
lea edi, [edx + 01Ch]
loc_75cb7c:
mov eax, dword ptr [edi]
cmp dword ptr [eax + 01Ch], 0
je short loc_75cb96
mov ebp, dword ptr [esp + 01Ch]
cmp ebp, dword ptr [eax + 010h]
je short loc_75cb92
cmp ebp, dword ptr [eax + 014h]
jne short loc_75cba2
loc_75cb92:
mov ebp, dword ptr [esp + 034h]
loc_75cb96:
inc ecx
add edi, 4
cmp ecx, ebx
jb short loc_75cb7c
mov ebx, ebp
jmp short loc_75cbbc
loc_75cba2:
mov ecx, dword ptr [edx + ecx*4 + 01Ch]
mov eax, dword ptr [ecx + 010h]
cmp edx, eax
jne short loc_75cbb4
mov ebp, dword ptr [ecx + 014h]
mov ebx, ebp
jmp short loc_75cbbc
loc_75cbb4:
mov ebp, eax
loc_75cbb6:
mov ebx, ebp
jmp short loc_75cbbc
loc_75cbba:
xor ebx, ebx
loc_75cbbc:
mov ebp, dword ptr [esp + 01Ch]
mov dword ptr [esp + 024h], ebx
xor ecx, ecx
mov eax, dword ptr [ebp]
cmp eax, ecx
je short loc_75cbf3
mov edx, dword ptr [ebp + 4]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [eax]
mov eax, dword ptr [eax + 4]
mov dword ptr [edx + 4], eax
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [eax], ecx
mov ebx, dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 01Ch]
loc_75cbf3:
mov edi, dword ptr [ebp + 018h]
mov dx, word ptr [esi - 6]
cmp edi, ecx
mov dword ptr [esp + 034h], ecx
mov dword ptr [esp + 028h], edx
jbe near ptr loc_75ccc9
lea ecx, [ebp + 028h]
mov dword ptr [esp + 030h], edi
loc_75cc11:
mov ax, word ptr [ecx]
cmp dx, ax
je short loc_75cc2b
cmp word ptr [esi - 4], ax
je short loc_75cc31
cmp word ptr [esi - 2], ax
je short loc_75cc2b
mov dword ptr [esp + 028h], eax
jmp short loc_75cc39
loc_75cc2b:
cmp word ptr [esi - 4], ax
jne short loc_75cc39
loc_75cc31:
mov dword ptr [esp + 034h], 1
loc_75cc39:
mov eax, dword ptr [esp + 030h]
add ecx, 2
dec eax
mov dword ptr [esp + 030h], eax
jne short loc_75cc11
mov eax, dword ptr [esp + 034h]
test eax, eax
je short loc_75ccc5
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_75ccb8
xor eax, eax
lea ecx, [ebp + 028h]
loc_75cc5c:
mov bx, word ptr [esi - 4]
cmp bx, word ptr [ecx]
je short loc_75cc6d
inc eax
add ecx, 2
cmp eax, edi
jb short loc_75cc5c
loc_75cc6d:
inc eax
xor edx, edx
div edi
mov cx, word ptr [esi - 2]
xor eax, eax
cmp cx, word ptr [ebp + edx*2 + 028h]
mov edx, dword ptr [esp + 010h]
jne short loc_75cc88
cmp edx, 1
jmp short loc_75cc8b
loc_75cc88:
cmp edx, 2
loc_75cc8b:
sete al
test eax, eax
je short loc_75ccaa
mov eax, dword ptr [esp + 010h]
mov cx, word ptr [esp + 028h]
xor eax, 3
mov word ptr [esi], cx
mov dword ptr [esp + 010h], eax
jmp near ptr loc_75cee9
loc_75ccaa:
mov word ptr [esi], bx
mov word ptr [esi + 2], bx
mov word ptr [esi + 4], cx
add esi, 6
loc_75ccb8:
mov cx, word ptr [esp + 028h]
mov word ptr [esi], cx
jmp near ptr loc_75cee9
loc_75ccc5:
mov ebx, dword ptr [esp + 024h]
loc_75ccc9:
mov ecx, dword ptr [esp + 02Ch]
test ecx, ecx
je near ptr loc_75ce6a
mov eax, dword ptr [ecx + 018h]
xor ebp, ebp
test eax, eax
mov dword ptr [esp + 034h], edx
jbe short loc_75cd1b
add ecx, 028h
mov edi, eax
loc_75cce7:
mov ax, word ptr [ecx]
cmp dx, ax
je short loc_75cd02
cmp word ptr [esi - 2], ax
je short loc_75cd08
cmp word ptr [esp + 028h], ax
je short loc_75cd02
mov dword ptr [esp + 034h], eax
jmp short loc_75cd0d
loc_75cd02:
cmp word ptr [esi - 2], ax
jne short loc_75cd0d
loc_75cd08:
mov ebp, 1
loc_75cd0d:
add ecx, 2
dec edi
jne short loc_75cce7
test ebp, ebp
jne near ptr loc_75ce6a
loc_75cd1b:
test ebx, ebx
je near ptr loc_75cde7
mov eax, dword ptr [ebx + 018h]
xor ebp, ebp
test eax, eax
jbe short loc_75cd61
lea ecx, [ebx + 028h]
mov edi, eax
loc_75cd31:
mov ax, word ptr [ecx]
cmp dx, ax
je short loc_75cd47
cmp word ptr [esp + 028h], ax
je short loc_75cd4e
cmp word ptr [esp + 034h], ax
jne short loc_75cd53
loc_75cd47:
cmp word ptr [esp + 028h], ax
jne short loc_75cd53
loc_75cd4e:
mov ebp, 1
loc_75cd53:
add ecx, 2
dec edi
jne short loc_75cd31
test ebp, ebp
jne near ptr loc_75cde7
loc_75cd61:
mov ebx, dword ptr [esp + 010h]
mov dword ptr [esp + 018h], edx
mov dx, word ptr [esi - 2]
mov word ptr [esi], dx
add esi, 2
test ebx, ebx
je short loc_75cdcf
mov ebp, dword ptr [esp + 01Ch]
xor eax, eax
mov edi, dword ptr [ebp + 018h]
test edi, edi
jbe short loc_75cd98
mov dx, word ptr [esi - 2]
lea ecx, [ebp + 028h]
loc_75cd8b:
cmp dx, word ptr [ecx]
je short loc_75cd98
inc eax
add ecx, 2
cmp eax, edi
jb short loc_75cd8b
loc_75cd98:
inc eax
xor edx, edx
div edi
mov ax, word ptr [esp + 028h]
cmp ax, word ptr [ebp + edx*2 + 028h]
jne short loc_75cdb0
xor eax, eax
cmp ebx, 1
jmp short loc_75cdb5
loc_75cdb0:
xor eax, eax
cmp ebx, 2
loc_75cdb5:
sete al
test eax, eax
je short loc_75cdc5
xor ebx, 3
mov dword ptr [esp + 010h], ebx
jmp short loc_75cdcf
loc_75cdc5:
mov cx, word ptr [esi - 2]
mov word ptr [esi], cx
add esi, 2
loc_75cdcf:
mov dx, word ptr [esp + 028h]
mov word ptr [esi], dx
mov ax, word ptr [esp + 018h]
add esi, 2
mov word ptr [esi], ax
jmp near ptr loc_75cee9
loc_75cde7:
mov ebx, dword ptr [esp + 010h]
mov dword ptr [esp + 018h], edx
mov cx, word ptr [esi - 2]
mov word ptr [esi], cx
add esi, 2
test ebx, ebx
je short loc_75ce55
mov ebp, dword ptr [esp + 01Ch]
xor eax, eax
mov edi, dword ptr [ebp + 018h]
test edi, edi
jbe short loc_75ce1e
mov dx, word ptr [esi - 2]
lea ecx, [ebp + 028h]
loc_75ce11:
cmp dx, word ptr [ecx]
je short loc_75ce1e
inc eax
add ecx, 2
cmp eax, edi
jb short loc_75ce11
loc_75ce1e:
inc eax
xor edx, edx
div edi
mov ax, word ptr [esp + 018h]
cmp ax, word ptr [ebp + edx*2 + 028h]
jne short loc_75ce36
xor eax, eax
cmp ebx, 1
jmp short loc_75ce3b
loc_75ce36:
xor eax, eax
cmp ebx, 2
loc_75ce3b:
sete al
test eax, eax
je short loc_75ce4b
xor ebx, 3
mov dword ptr [esp + 010h], ebx
jmp short loc_75ce55
loc_75ce4b:
mov cx, word ptr [esi - 2]
mov word ptr [esi], cx
add esi, 2
loc_75ce55:
mov dx, word ptr [esp + 018h]
mov ax, word ptr [esp + 028h]
mov word ptr [esi], dx
add esi, 2
mov word ptr [esi], ax
jmp short loc_75cee9
loc_75ce6a:
mov ax, word ptr [esi - 2]
mov word ptr [esi - 2], dx
mov word ptr [esi], ax
mov eax, dword ptr [esp + 010h]
add esi, 2
test eax, eax
je short loc_75cee1
mov ebp, dword ptr [esp + 01Ch]
mov ebx, eax
xor ebx, 3
xor eax, eax
mov ecx, dword ptr [ebp + 018h]
test ecx, ecx
jbe short loc_75cea6
mov di, word ptr [esi - 4]
lea edx, [ebp + 028h]
loc_75ce99:
cmp di, word ptr [edx]
je short loc_75cea6
inc eax
add edx, 2
cmp eax, ecx
jb short loc_75ce99
loc_75cea6:
inc eax
xor edx, edx
div ecx
mov di, word ptr [esi - 2]
xor eax, eax
cmp di, word ptr [ebp + edx*2 + 028h]
jne short loc_75cebd
cmp ebx, 1
jmp short loc_75cec0
loc_75cebd:
cmp ebx, 2
loc_75cec0:
sete al
test eax, eax
jne short loc_75cee1
mov cx, word ptr [esi - 4]
mov word ptr [esi + 4], di
mov word ptr [esi + 2], cx
mov word ptr [esi], di
mov word ptr [esi - 4], di
add esi, 6
mov dword ptr [esp + 010h], ebx
loc_75cee1:
mov dx, word ptr [esp + 028h]
mov word ptr [esi], dx
loc_75cee9:
mov eax, dword ptr [esp + 02Ch]
add esi, 2
test eax, eax
jne near ptr loc_75cb5a
loc_75cef8:
mov eax, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 020h]
mov ebp, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov dword ptr [eax + 4], 0
mov dword ptr [eax], 0
mov edi, dword ptr [ebx]
cmp edi, ebx
mov dword ptr [esp + 014h], edi
je near ptr loc_75cfd6
loc_75cf2e:
lea eax, [esp + 03Ch]
lea ecx, [esp + 044h]
push eax
lea edx, [esp + 01Ch]
push ecx
lea eax, [esp + 02Ch]
push edx
lea ecx, [esp + 038h]
push eax
lea edx, [esp + 02Ch]
push ecx
push edx
push edi
call near ptr __rpTriStripGetStrip
mov ax, word ptr [esp + 034h]
add esp, 01Ch
cmp ax, word ptr [esi - 2]
jne short loc_75cfaf
test ebp, ebp
je near ptr loc_75d035
mov ebx, dword ptr [esp + 01Ch]
xor eax, eax
mov ecx, dword ptr [ebx + 018h]
test ecx, ecx
jbe short loc_75cf8d
mov ebp, dword ptr [esp + 018h]
lea edx, [ebx + 028h]
loc_75cf7c:
cmp bp, word ptr [edx]
je short loc_75cf89
inc eax
add edx, 2
cmp eax, ecx
jb short loc_75cf7c
loc_75cf89:
mov ebp, dword ptr [esp + 010h]
loc_75cf8d:
inc eax
xor edx, edx
div ecx
mov cx, word ptr [esp + 044h]
xor eax, eax
cmp cx, word ptr [ebx + edx*2 + 028h]
jne short loc_75cfa5
cmp ebp, 1
jmp short loc_75cfa8
loc_75cfa5:
cmp ebp, 2
loc_75cfa8:
sete al
test eax, eax
jne short loc_75cfc3
loc_75cfaf:
mov edi, dword ptr [edi]
mov ebx, dword ptr [esp + 020h]
cmp edi, ebx
jne near ptr loc_75cf2e
mov dword ptr [esp + 014h], edi
jmp short loc_75cfd6
loc_75cfc3:
test ebp, ebp
mov dword ptr [esp + 014h], edi
je short loc_75d039
mov ebx, dword ptr [esp + 020h]
xor ebp, 3
mov dword ptr [esp + 010h], ebp
loc_75cfd6:
test ebp, ebp
je short loc_75d03d
cmp edi, ebx
jne near ptr loc_75d167
mov edi, dword ptr [ebx]
cmp edi, ebx
mov dword ptr [esp + 014h], edi
je short loc_75d045
loc_75cfec:
lea edx, [esp + 03Ch]
lea eax, [esp + 044h]
push edx
lea ecx, [esp + 01Ch]
push eax
lea edx, [esp + 02Ch]
push ecx
lea eax, [esp + 038h]
push edx
lea ecx, [esp + 02Ch]
push eax
push ecx
push edi
call near ptr __rpTriStripGetStrip
mov eax, dword ptr [esp + 034h]
add esp, 01Ch
cmp ax, word ptr [esi - 2]
je short loc_75d029
mov edi, dword ptr [edi]
cmp edi, ebx
jne short loc_75cfec
mov dword ptr [esp + 014h], edi
jmp short loc_75d045
loc_75d029:
mov word ptr [esi], ax
mov dword ptr [esp + 014h], edi
add esi, 2
jmp short loc_75d03d
loc_75d035:
mov dword ptr [esp + 014h], edi
loc_75d039:
mov ebx, dword ptr [esp + 020h]
loc_75d03d:
cmp edi, ebx
jne near ptr loc_75d167
loc_75d045:
mov eax, dword ptr [ebx]
cmp eax, ebx
mov dword ptr [esp + 014h], eax
je near ptr loc_75d167
mov edi, eax
loc_75d055:
lea edx, [esp + 03Ch]
lea eax, [esp + 044h]
push edx
lea ecx, [esp + 01Ch]
push eax
lea edx, [esp + 02Ch]
push ecx
lea eax, [esp + 038h]
push edx
lea ecx, [esp + 02Ch]
push eax
push ecx
push edi
call near ptr __rpTriStripGetStrip
mov dx, word ptr [esp + 034h]
mov ebx, dword ptr [esp + 038h]
add esp, 01Ch
cmp dx, word ptr [esi - 4]
jne short loc_75d0e1
test ebp, ebp
je near ptr loc_75d152
mov ecx, dword ptr [ebx + 018h]
mov edi, ebp
xor edi, 3
xor eax, eax
test ecx, ecx
jbe short loc_75d0b9
mov ebp, dword ptr [esp + 018h]
lea edx, [ebx + 028h]
loc_75d0a8:
cmp bp, word ptr [edx]
je short loc_75d0b5
inc eax
add edx, 2
cmp eax, ecx
jb short loc_75d0a8
loc_75d0b5:
mov ebp, dword ptr [esp + 010h]
loc_75d0b9:
inc eax
xor edx, edx
div ecx
mov ax, word ptr [esp + 044h]
cmp ax, word ptr [ebx + edx*2 + 028h]
jne short loc_75d0d1
xor eax, eax
cmp edi, 1
jmp short loc_75d0d6
loc_75d0d1:
xor eax, eax
cmp edi, 2
loc_75d0d6:
sete al
test eax, eax
jne short loc_75d152
mov edi, dword ptr [esp + 014h]
loc_75d0e1:
mov cx, word ptr [esp + 044h]
cmp cx, word ptr [esi - 2]
jne short loc_75d13e
test ebp, ebp
je short loc_75d15c
mov ecx, dword ptr [ebx + 018h]
mov edi, ebp
xor edi, 3
xor eax, eax
test ecx, ecx
jbe short loc_75d116
mov ebp, dword ptr [esp + 018h]
lea edx, [ebx + 028h]
loc_75d105:
cmp bp, word ptr [edx]
je short loc_75d112
inc eax
add edx, 2
cmp eax, ecx
jb short loc_75d105
loc_75d112:
mov ebp, dword ptr [esp + 010h]
loc_75d116:
inc eax
xor edx, edx
div ecx
mov ax, word ptr [esp + 044h]
cmp ax, word ptr [ebx + edx*2 + 028h]
jne short loc_75d12e
xor eax, eax
cmp edi, 1
jmp short loc_75d133
loc_75d12e:
xor eax, eax
cmp edi, 2
loc_75d133:
sete al
test eax, eax
jne short loc_75d15c
mov edi, dword ptr [esp + 014h]
loc_75d13e:
mov edi, dword ptr [edi]
mov eax, dword ptr [esp + 020h]
cmp edi, eax
mov dword ptr [esp + 014h], edi
jne near ptr loc_75d055
jmp short loc_75d167
loc_75d152:
mov cx, word ptr [esp + 018h]
mov word ptr [esi], cx
jmp short loc_75d164
loc_75d15c:
mov dx, word ptr [esp + 044h]
mov word ptr [esi], dx
loc_75d164:
add esi, 2
loc_75d167:
test ebp, ebp
je near ptr loc_75c9fd
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 014h]
cmp ecx, eax
jne near ptr loc_75c9fd
mov ecx, eax
mov eax, dword ptr [ecx]
cmp eax, ecx
mov dword ptr [esp + 014h], eax
je near ptr loc_75c9fd
mov ebx, ecx
mov edi, eax
loc_75d193:
lea ecx, [esp + 03Ch]
lea edx, [esp + 044h]
push ecx
lea eax, [esp + 01Ch]
push edx
lea ecx, [esp + 02Ch]
push eax
lea edx, [esp + 038h]
push ecx
lea eax, [esp + 02Ch]
push edx
push eax
push edi
call near ptr __rpTriStripGetStrip
mov eax, dword ptr [esp + 034h]
add esp, 01Ch
cmp ax, word ptr [esi - 4]
je short loc_75d1de
mov ax, word ptr [esp + 044h]
cmp ax, word ptr [esi - 2]
je short loc_75d203
mov edi, dword ptr [edi]
cmp edi, ebx
jne short loc_75d193
mov dword ptr [esp + 014h], edi
jmp near ptr loc_75c9fd
loc_75d1de:
mov edx, dword ptr [esp + 010h]
mov word ptr [esi], ax
mov cx, word ptr [esp + 018h]
add esi, 2
xor edx, 3
mov dword ptr [esp + 014h], edi
mov word ptr [esi], cx
mov dword ptr [esp + 010h], edx
add esi, 2
jmp near ptr loc_75c9fd
loc_75d203:
mov edx, dword ptr [esp + 010h]
mov word ptr [esi], ax
xor edx, 3
add esi, 2
mov dword ptr [esp + 010h], edx
mov dx, word ptr [esp + 044h]
mov word ptr [esi], dx
mov dword ptr [esp + 014h], edi
add esi, 2
jmp near ptr loc_75c9fd
loc_75d228:
mov eax, dword ptr [esp + 040h]
pop edi
sub esi, dword ptr [eax]
sar esi, 1
mov dword ptr [eax + 4], esi
pop esi
pop ebp
pop ebx
add esp, 028h
ret
db 090h,090h,090h,090h,090h
.text ends
end
