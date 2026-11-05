.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9b8c0:byte
public _TriStripJoin
public loc_75a672
public loc_75a6a1
public loc_75a6b6
public loc_75a6dc
public loc_75a6fa
public loc_75a733
public loc_75a746
public loc_75a755
public loc_75a765
public loc_75a776
public loc_75a79b
public loc_75a7c1
public loc_75a7d0
public loc_75a814
public loc_75a830
public loc_75a836
public loc_75a839
public loc_75a842
public loc_75a861
public loc_75a881
public loc_75a88a
public loc_75a893
public loc_75a899
public loc_75a8bf
.text segment byte public use32 'CODE'
_TriStripJoin:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
xor ebx, ebx
cmp dword ptr [ebp], ebx
jne short loc_75a672
pop ebp
xor eax, eax
pop ebx
ret
loc_75a672:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9b8c0]
push esi
push edi
mov edx, dword ptr [ecx + eax*1 + 4]
push 030502h
push edx
call dword ptr [eax + 0144h]
mov esi, eax
add esp, 8
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], ebx
mov eax, dword ptr [ebp]
cmp eax, ebx
je short loc_75a6b6
loc_75a6a1:
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [esi + 8]
add ecx, 6
add edx, ecx
mov dword ptr [esi + 8], edx
mov eax, dword ptr [eax + 0Ch]
cmp eax, ebx
jne short loc_75a6a1
loc_75a6b6:
mov edx, dword ptr [esi + 8]
mov eax, dword ptr ds:[_RwEngineInstance]
shl edx, 2
push 030502h
push edx
call dword ptr [eax + 0134h]
mov dword ptr [esi], eax
mov edi, dword ptr [ebp]
add esp, 8
xor eax, eax
cmp dword ptr [edi + 4], ebx
jbe short loc_75a6fa
loc_75a6dc:
mov ecx, dword ptr [edi]
mov edx, dword ptr [esi + 4]
mov ebx, dword ptr [esi]
mov cx, word ptr [ecx + eax*2]
mov word ptr [ebx + edx*2], cx
mov ebx, dword ptr [esi + 4]
inc ebx
inc eax
mov dword ptr [esi + 4], ebx
mov ecx, dword ptr [edi + 4]
cmp eax, ecx
jb short loc_75a6dc
loc_75a6fa:
mov edx, dword ptr [edi]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
mov ebx, dword ptr [edi + 0Ch]
mov dword ptr [edi], 0
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9b8c0]
push edi
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0148h]
add esp, 0Ch
test ebx, ebx
je near ptr loc_75a8bf
loc_75a733:
test ebx, ebx
mov edi, ebx
je short loc_75a755
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
lea edx, [ecx + eax*2]
mov cx, word ptr [ecx + eax*2 - 2]
loc_75a746:
mov ebp, dword ptr [edi]
cmp cx, word ptr [ebp]
je short loc_75a776
mov edi, dword ptr [edi + 0Ch]
test edi, edi
jne short loc_75a746
loc_75a755:
test ebx, ebx
mov edi, ebx
je short loc_75a7d0
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
mov dx, word ptr [ecx + eax*2 - 4]
loc_75a765:
mov ebp, dword ptr [edi]
cmp dx, word ptr [ebp]
je short loc_75a79b
mov edi, dword ptr [edi + 0Ch]
test edi, edi
jne short loc_75a765
jmp short loc_75a7d0
loc_75a776:
test al, 1
je near ptr loc_75a839
mov eax, dword ptr [esp + 018h]
test eax, eax
je near ptr loc_75a839
mov eax, dword ptr [edi]
mov cx, word ptr [eax]
mov word ptr [edx], cx
mov eax, dword ptr [esi + 4]
inc eax
jmp near ptr loc_75a836
loc_75a79b:
test al, 1
jne short loc_75a7c1
mov edx, dword ptr [esp + 018h]
test edx, edx
je short loc_75a7c1
mov edx, dword ptr [edi]
mov dx, word ptr [edx]
mov word ptr [ecx + eax*2], dx
mov eax, dword ptr [edi]
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi]
mov ax, word ptr [eax]
mov word ptr [edx + ecx*2 + 2], ax
jmp short loc_75a830
loc_75a7c1:
mov edx, dword ptr [edi]
mov dx, word ptr [edx]
mov word ptr [ecx + eax*2], dx
mov eax, dword ptr [esi + 4]
inc eax
jmp short loc_75a836
loc_75a7d0:
mov eax, dword ptr [esi + 4]
mov edi, ebx
test al, 1
je short loc_75a814
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
je short loc_75a814
mov ecx, dword ptr [esi]
mov dx, word ptr [ecx + eax*2 - 2]
lea eax, [ecx + eax*2]
mov word ptr [eax], dx
mov eax, dword ptr [ebx]
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi]
mov ax, word ptr [eax]
mov word ptr [edx + ecx*2 + 2], ax
mov ecx, dword ptr [ebx]
mov edx, dword ptr [esi + 4]
mov eax, dword ptr [esi]
mov cx, word ptr [ecx]
mov word ptr [eax + edx*2 + 4], cx
mov eax, dword ptr [esi + 4]
add eax, 3
jmp short loc_75a836
loc_75a814:
mov edx, dword ptr [esi]
mov cx, word ptr [edx + eax*2 - 2]
lea eax, [edx + eax*2]
mov word ptr [eax], cx
mov edx, dword ptr [ebx]
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi]
mov dx, word ptr [edx]
mov word ptr [ecx + eax*2 + 2], dx
loc_75a830:
mov eax, dword ptr [esi + 4]
add eax, 2
loc_75a836:
mov dword ptr [esi + 4], eax
loc_75a839:
mov ecx, dword ptr [edi + 4]
xor eax, eax
test ecx, ecx
jbe short loc_75a861
loc_75a842:
mov ecx, dword ptr [edi]
mov edx, dword ptr [esi + 4]
mov ebp, dword ptr [esi]
mov cx, word ptr [ecx + eax*2]
mov word ptr [ebp + edx*2], cx
mov ebp, dword ptr [esi + 4]
inc ebp
inc eax
mov dword ptr [esi + 4], ebp
mov ecx, dword ptr [edi + 4]
cmp eax, ecx
jb short loc_75a842
loc_75a861:
mov edx, dword ptr [edi]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
add esp, 4
cmp ebx, edi
mov dword ptr [edi], 0
jne short loc_75a881
mov ebx, dword ptr [ebx + 0Ch]
jmp short loc_75a899
loc_75a881:
mov eax, dword ptr [ebx + 0Ch]
mov ecx, ebx
cmp eax, edi
je short loc_75a893
loc_75a88a:
mov ecx, eax
mov eax, dword ptr [ecx + 0Ch]
cmp eax, edi
jne short loc_75a88a
loc_75a893:
mov eax, dword ptr [edi + 0Ch]
mov dword ptr [ecx + 0Ch], eax
loc_75a899:
mov ecx, dword ptr ds:[unk_c9b8c0]
mov eax, dword ptr ds:[_RwEngineInstance]
push edi
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0148h]
add esp, 8
test ebx, ebx
jne near ptr loc_75a733
mov ebp, dword ptr [esp + 014h]
loc_75a8bf:
mov dword ptr [ebp], esi
mov dword ptr [esi + 0Ch], 0
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
