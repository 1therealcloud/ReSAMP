.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _TriStripMarkTriUsed:near
public _TriStripFollow
public loc_75a38d
public loc_75a3a7
public loc_75a3b7
public loc_75a3c2
public loc_75a3d0
public loc_75a3d8
public loc_75a409
public loc_75a415
public loc_75a41f
public loc_75a43e
public loc_75a446
public loc_75a474
public loc_75a481
public loc_75a485
public loc_75a49a
public loc_75a4a5
public loc_75a4b6
public loc_75a4c1
public loc_75a4c3
public loc_75a4c7
public loc_75a4e7
public loc_75a4e9
public loc_75a4fd
public loc_75a516
public loc_75a518
public loc_75a52c
public loc_75a52e
public loc_75a538
public loc_75a54c
public loc_75a55f
public loc_75a572
public loc_75a576
public loc_75a59a
public loc_75a59c
public loc_75a5b1
public loc_75a5ce
public loc_75a5d0
public loc_75a5e5
public loc_75a5e7
public loc_75a615
public loc_75a622
public loc_75a63d
public loc_75a652
.text segment byte public use32 'CODE'
_TriStripFollow:
sub esp, 014h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 028h]
xor eax, eax
push edi
cmp esi, eax
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], eax
je near ptr loc_75a652
loc_75a38d:
mov eax, dword ptr [esp + 038h]
or ebx, 0FFFFFFFFh
cmp eax, 4
mov eax, dword ptr [esi + 4]
jge short loc_75a3b7
test eax, eax
je short loc_75a3a7
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
je short loc_75a3d8
loc_75a3a7:
mov eax, dword ptr [esi + 8]
test eax, eax
je near ptr loc_75a652
mov ecx, dword ptr [eax + 01Ch]
jmp short loc_75a3d0
loc_75a3b7:
test eax, eax
je short loc_75a3c2
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
je short loc_75a3d8
loc_75a3c2:
mov eax, dword ptr [esi + 8]
test eax, eax
je near ptr loc_75a652
mov ecx, dword ptr [eax + 018h]
loc_75a3d0:
test ecx, ecx
jne near ptr loc_75a652
loc_75a3d8:
mov edi, eax
test edi, edi
je near ptr loc_75a652
mov eax, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 030h]
push eax
inc edx
push ecx
push edi
mov dword ptr [esp + 020h], edx
call near ptr _TriStripMarkTriUsed
mov ebp, dword ptr [edi + 4]
add esp, 0Ch
cmp esi, ebp
jne short loc_75a409
xor ebx, ebx
jmp short loc_75a41f
loc_75a409:
cmp esi, dword ptr [edi + 8]
jne short loc_75a415
mov ebx, 1
jmp short loc_75a41f
loc_75a415:
cmp esi, dword ptr [edi + 0Ch]
jne short loc_75a41f
mov ebx, 2
loc_75a41f:
lea eax, [ebx + 1]
mov ecx, 3
cdq
idiv ecx
mov edx, dword ptr [edi + edx*4 + 4]
cmp dword ptr [edx + 4], edi
jne short loc_75a43e
mov dx, word ptr [edx + 2]
mov word ptr [esp + 02Ch], dx
jmp short loc_75a446
loc_75a43e:
mov ax, word ptr [edx]
mov word ptr [esp + 02Ch], ax
loc_75a446:
mov ebx, dword ptr [esp + 028h]
mov cx, word ptr [ebp]
mov dword ptr [esp + 020h], esi
mov edx, dword ptr [ebx + 4]
mov eax, dword ptr [ebx]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 018h], edx
mov ax, word ptr [eax + edx*2 - 2]
cmp cx, ax
jne short loc_75a474
mov si, word ptr [ebp + 2]
cmp si, word ptr [esp + 02Ch]
je short loc_75a481
loc_75a474:
cmp cx, word ptr [esp + 02Ch]
jne short loc_75a485
cmp word ptr [ebp + 2], ax
jne short loc_75a485
loc_75a481:
mov esi, ebp
jmp short loc_75a4c7
loc_75a485:
mov esi, dword ptr [edi + 8]
mov edx, dword ptr [esp + 02Ch]
mov cx, word ptr [esi]
cmp cx, ax
jne short loc_75a49a
cmp word ptr [esi + 2], dx
je short loc_75a4c3
loc_75a49a:
cmp cx, dx
jne short loc_75a4a5
cmp word ptr [esi + 2], ax
je short loc_75a4c3
loc_75a4a5:
mov esi, dword ptr [edi + 0Ch]
mov cx, word ptr [esi]
cmp cx, ax
jne short loc_75a4b6
cmp word ptr [esi + 2], dx
je short loc_75a4c3
loc_75a4b6:
cmp cx, dx
jne short loc_75a4c1
cmp word ptr [esi + 2], ax
je short loc_75a4c3
loc_75a4c1:
xor esi, esi
loc_75a4c3:
mov edx, dword ptr [esp + 018h]
loc_75a4c7:
cmp dword ptr [esp + 038h], 4
jge short loc_75a4fd
test esi, esi
je short loc_75a538
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_75a4e7
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
jne short loc_75a4e7
mov ecx, 1
jmp short loc_75a4e9
loc_75a4e7:
xor ecx, ecx
loc_75a4e9:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_75a52c
cmp dword ptr [eax + 01Ch], 0
jne short loc_75a52c
mov eax, 1
jmp short loc_75a52e
loc_75a4fd:
test esi, esi
je short loc_75a538
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_75a516
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jne short loc_75a516
mov ecx, 1
jmp short loc_75a518
loc_75a516:
xor ecx, ecx
loc_75a518:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_75a52c
cmp dword ptr [eax + 018h], 0
jne short loc_75a52c
mov eax, 1
jmp short loc_75a52e
loc_75a52c:
xor eax, eax
loc_75a52e:
add ecx, eax
test ecx, ecx
jne near ptr loc_75a615
loc_75a538:
mov ecx, dword ptr [esp + 020h]
cmp ebp, ecx
je short loc_75a54c
cmp ebp, esi
je short loc_75a54c
mov esi, ebp
mov dword ptr [esp + 010h], esi
jmp short loc_75a576
loc_75a54c:
mov eax, dword ptr [edi + 8]
cmp eax, ecx
je short loc_75a55f
cmp eax, esi
je short loc_75a55f
mov esi, eax
mov dword ptr [esp + 010h], esi
jmp short loc_75a576
loc_75a55f:
mov eax, dword ptr [edi + 0Ch]
cmp eax, ecx
je short loc_75a572
cmp eax, esi
je short loc_75a572
mov esi, eax
mov dword ptr [esp + 010h], esi
jmp short loc_75a576
loc_75a572:
mov esi, dword ptr [esp + 010h]
loc_75a576:
cmp dword ptr [esp + 038h], 4
jge short loc_75a5b1
test esi, esi
je near ptr loc_75a63d
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_75a59a
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
jne short loc_75a59a
mov ecx, 1
jmp short loc_75a59c
loc_75a59a:
xor ecx, ecx
loc_75a59c:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_75a5e5
mov edi, dword ptr [eax + 01Ch]
test edi, edi
jne short loc_75a5e5
mov eax, 1
jmp short loc_75a5e7
loc_75a5b1:
test esi, esi
je near ptr loc_75a63d
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_75a5ce
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jne short loc_75a5ce
mov ecx, 1
jmp short loc_75a5d0
loc_75a5ce:
xor ecx, ecx
loc_75a5d0:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_75a5e5
mov edi, dword ptr [eax + 018h]
test edi, edi
jne short loc_75a5e5
mov eax, 1
jmp short loc_75a5e7
loc_75a5e5:
xor eax, eax
loc_75a5e7:
add ecx, eax
test ecx, ecx
je short loc_75a63d
test dl, 1
jne short loc_75a63d
mov eax, dword ptr [esp + 01Ch]
mov cx, word ptr [eax + edx*2 - 4]
mov word ptr [eax + edx*2], cx
mov ecx, dword ptr [ebx + 4]
mov edx, dword ptr [ebx]
inc ecx
mov dword ptr [ebx + 4], ecx
mov eax, ecx
mov cx, word ptr [esp + 02Ch]
mov word ptr [edx + eax*2], cx
jmp short loc_75a622
loc_75a615:
mov ecx, dword ptr [esp + 01Ch]
mov ax, word ptr [esp + 02Ch]
mov word ptr [ecx + edx*2], ax
loc_75a622:
mov eax, dword ptr [ebx + 4]
inc eax
test esi, esi
mov dword ptr [ebx + 4], eax
jne near ptr loc_75a38d
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_75a63d:
mov eax, dword ptr [ebx]
mov edx, dword ptr [ebx + 4]
mov cx, word ptr [esp + 02Ch]
mov word ptr [eax + edx*2], cx
mov eax, dword ptr [ebx + 4]
inc eax
mov dword ptr [ebx + 4], eax
loc_75a652:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
db 090h,090h
.text ends
end
