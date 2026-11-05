.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _StalacMiteAlloc:near
extern _StalacTiteAlloc:near
extern __rx_rxRadixExchangeSort:near
extern sub_80ffb0:near
public __ForAllNodesWriteClusterAllocations
public loc_80fc58
public loc_80fc5f
public loc_80fc61
public loc_80fc6e
public loc_80fc6f
public loc_80fc7b
public loc_80fc8b
public loc_80fc95
public loc_80fca4
public loc_80fca8
public loc_80fca9
public loc_80fcb4
public loc_80fd16
public loc_80fd20
public loc_80fd2f
public loc_80fd33
public loc_80fd56
public loc_80fd5e
public loc_80fd67
public loc_80fd7a
public loc_80fd99
public loc_80fdcb
public loc_80fde5
public loc_80fdfa
public loc_80fe0f
public loc_80fe11
public loc_80fe21
public loc_80fe33
public loc_80fe36
public loc_80fe6e
public loc_80fe84
public loc_80fe9a
public loc_80feb0
public loc_80feba
public loc_80fec4
public loc_80fed9
public loc_80fef8
public loc_80ff12
public loc_80ff33
public loc_80ff3e
public loc_80ff40
public loc_80ff4d
public loc_80ff66
public loc_80ff82
.text segment byte public use32 'CODE'
__ForAllNodesWriteClusterAllocations:
sub esp, 018h
push ebx
mov ebx, dword ptr [esp + 020h]
push ebp
push esi
mov eax, dword ptr [ebx + 8]
xor ebp, ebp
xor edx, edx
push edi
mov eax, dword ptr [eax + 01Ch]
mov dword ptr [esp + 020h], ebp
mov esi, dword ptr [eax + 8]
mov ecx, dword ptr [esi]
test ecx, ecx
jbe short loc_80fc7b
xor edi, edi
cmp edx, ecx
jae short loc_80fc5f
loc_80fc58:
mov eax, dword ptr [esi + 0Ch]
add eax, edi
jmp short loc_80fc61
loc_80fc5f:
xor eax, eax
loc_80fc61:
mov eax, dword ptr [eax + 4]
cmp eax, 1
je short loc_80fc6e
cmp eax, 2
jne short loc_80fc6f
loc_80fc6e:
inc ebp
loc_80fc6f:
inc edx
add edi, 024h
cmp edx, ecx
jb short loc_80fc58
mov dword ptr [esp + 020h], ebp
loc_80fc7b:
mov ebp, dword ptr [esp + 030h]
xor esi, esi
test ebp, ebp
mov dword ptr [esp + 010h], esi
mov ecx, ebp
je short loc_80fcb4
loc_80fc8b:
cmp ebp, ecx
mov eax, ebp
je short loc_80fca8
mov edx, dword ptr [ecx]
mov edx, dword ptr [edx]
loc_80fc95:
mov edi, dword ptr [eax]
cmp dword ptr [edi], edx
je short loc_80fca4
mov eax, dword ptr [eax + 8]
cmp eax, ecx
jne short loc_80fc95
jmp short loc_80fca8
loc_80fca4:
cmp eax, ecx
jne short loc_80fca9
loc_80fca8:
inc esi
loc_80fca9:
mov ecx, dword ptr [ecx + 8]
test ecx, ecx
jne short loc_80fc8b
mov dword ptr [esp + 010h], esi
loc_80fcb4:
push 0
call near ptr _StalacTiteAlloc
push 0
mov esi, eax
call near ptr _StalacMiteAlloc
mov edi, eax
mov ecx, esi
sub ecx, edi
xor eax, eax
mov edx, ecx
shr ecx, 2
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov eax, dword ptr [ebx + 0Ch]
lea ecx, [eax*8]
sub ecx, eax
lea edx, [ecx*4 + 014h]
push edx
call near ptr _StalacMiteAlloc
mov cx, word ptr [ebx + 0Ch]
mov dword ptr [ebx + 014h], eax
mov word ptr [eax + 2], cx
mov edx, dword ptr [ebx + 014h]
xor eax, eax
add esp, 0Ch
mov dword ptr [edx + 4], ebx
cmp ebp, eax
mov dword ptr [ebx + 010h], eax
mov dword ptr [esp + 030h], eax
mov esi, ebp
je short loc_80fd67
loc_80fd16:
cmp ebp, esi
mov eax, ebp
je short loc_80fd33
mov ecx, dword ptr [esi]
mov ecx, dword ptr [ecx]
loc_80fd20:
mov edx, dword ptr [eax]
cmp dword ptr [edx], ecx
je short loc_80fd2f
mov eax, dword ptr [eax + 8]
cmp eax, esi
jne short loc_80fd20
jmp short loc_80fd33
loc_80fd2f:
cmp eax, esi
jne short loc_80fd5e
loc_80fd33:
mov eax, offset sub_80ffb0
test eax, eax
je short loc_80fd5e
mov ecx, dword ptr [esi]
push 8
mov edi, dword ptr [ecx]
call near ptr _StalacMiteAlloc
mov ecx, dword ptr [esp + 034h]
add esp, 4
test ecx, ecx
jne short loc_80fd56
mov dword ptr [esp + 030h], eax
loc_80fd56:
mov dword ptr [eax], edi
mov edx, dword ptr [edi + 8]
mov dword ptr [eax + 4], edx
loc_80fd5e:
mov esi, dword ptr [esi + 8]
xor eax, eax
cmp esi, eax
jne short loc_80fd16
loc_80fd67:
mov ecx, dword ptr [ebx + 4]
mov dword ptr [esp + 01Ch], eax
cmp ecx, eax
jbe near ptr loc_80fef8
mov dword ptr [esp + 018h], eax
loc_80fd7a:
mov esi, dword ptr [ebx + 8]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [ebx + 0Ch]
add esi, edx
test eax, eax
jbe short loc_80fd99
shl eax, 2
push eax
call near ptr _StalacMiteAlloc
add esp, 4
mov dword ptr [esi + 0Ch], eax
loc_80fd99:
mov ecx, dword ptr [ebx + 0Ch]
lea edx, [ecx*4 + 4]
push edx
call near ptr _StalacMiteAlloc
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [esi]
add esp, 4
mov eax, dword ptr [eax + 020h]
test eax, eax
jbe short loc_80fdcb
lea ecx, [eax*4]
push ecx
call near ptr _StalacMiteAlloc
add esp, 4
mov dword ptr [esi + 018h], eax
loc_80fdcb:
mov edx, dword ptr [esi]
mov eax, dword ptr [edx + 034h]
test eax, eax
je short loc_80fde5
add eax, 3
and al, 0FCh
push eax
call near ptr _StalacMiteAlloc
add esp, 4
mov dword ptr [esi + 014h], eax
loc_80fde5:
mov eax, dword ptr [esi + 01Ch]
xor edx, edx
or edi, 0FFFFFFFFh
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [ecx]
cmp eax, edx
jbe short loc_80fe6e
mov dword ptr [esp + 014h], edx
loc_80fdfa:
xor ebx, ebx
cmp edx, eax
mov dword ptr [esp + 024h], ebx
jae short loc_80fe0f
mov eax, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [esp + 014h]
add eax, ecx
jmp short loc_80fe11
loc_80fe0f:
xor eax, eax
loc_80fe11:
mov ebp, dword ptr [esp + 010h]
xor ecx, ecx
test ebp, ebp
jbe short loc_80fe36
mov ebp, dword ptr [eax]
mov ebx, dword ptr [esp + 030h]
loc_80fe21:
cmp dword ptr [ebx + ecx*8], ebp
je short loc_80fe33
inc ecx
cmp ecx, dword ptr [esp + 010h]
jb short loc_80fe21
mov ebx, dword ptr [esp + 024h]
jmp short loc_80fe36
loc_80fe33:
lea ebx, [ebx + ecx*8]
loc_80fe36:
mov ecx, dword ptr [eax + 01Ch]
mov ebp, dword ptr [esi + 0Ch]
mov dword ptr [ebp + ecx*4], ebx
mov ecx, dword ptr [eax + 01Ch]
mov ebx, dword ptr [esi + 010h]
mov ebp, dword ptr [eax + 018h]
mov dword ptr [ebx + ecx*4 + 4], ebp
mov ecx, dword ptr [eax + 018h]
mov eax, dword ptr [esi + 01Ch]
mov ebp, dword ptr [esp + 014h]
and edi, ecx
inc edx
mov ecx, dword ptr [eax + 8]
add ebp, 024h
mov dword ptr [esp + 014h], ebp
mov eax, dword ptr [ecx]
cmp edx, eax
jb short loc_80fdfa
mov ebx, dword ptr [esp + 02Ch]
loc_80fe6e:
mov ecx, dword ptr [esi + 010h]
xor eax, eax
mov dword ptr [esp + 014h], eax
mov dword ptr [ecx], edi
mov edx, dword ptr [esi]
mov ecx, dword ptr [edx + 020h]
test ecx, ecx
jbe short loc_80fed9
xor ebp, ebp
loc_80fe84:
mov ecx, dword ptr [esi + 018h]
mov dword ptr [ecx + eax*4], 0FFFFFFFFh
mov edx, dword ptr [ebx + 0Ch]
xor eax, eax
test edx, edx
jbe short loc_80fec4
mov edi, dword ptr [esi + 0Ch]
loc_80fe9a:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_80feb0
mov ebx, dword ptr [esi]
mov ecx, dword ptr [ecx]
mov ebx, dword ptr [ebx + 024h]
cmp ecx, dword ptr [ebx + ebp*1]
mov ebx, dword ptr [esp + 02Ch]
je short loc_80feba
loc_80feb0:
inc eax
add edi, 4
cmp eax, edx
jb short loc_80fe9a
jmp short loc_80fec4
loc_80feba:
mov edx, dword ptr [esi + 018h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [edx + ecx*4], eax
loc_80fec4:
mov edx, dword ptr [esi]
mov eax, dword ptr [esp + 014h]
inc eax
add ebp, 0Ch
mov ecx, dword ptr [edx + 020h]
mov dword ptr [esp + 014h], eax
cmp eax, ecx
jb short loc_80fe84
loc_80fed9:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
mov ecx, dword ptr [ebx + 4]
inc eax
add edx, 028h
cmp eax, ecx
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 018h], edx
jb near ptr loc_80fd7a
loc_80fef8:
mov eax, dword ptr [esp + 020h]
test eax, eax
jbe short loc_80ff12
lea eax, [eax + eax*2]
shl eax, 2
push eax
call near ptr _StalacMiteAlloc
add esp, 4
mov dword ptr [ebx + 01Ch], eax
loc_80ff12:
mov eax, dword ptr [ebx + 8]
xor esi, esi
mov dword ptr [esp + 030h], eax
xor edx, edx
mov ecx, dword ptr [eax + 01Ch]
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [eax]
test ecx, ecx
jbe short loc_80ff82
xor edi, edi
cmp edx, ecx
mov dword ptr [esp + 02Ch], edi
jae short loc_80ff3e
loc_80ff33:
mov ecx, dword ptr [eax + 0Ch]
mov eax, dword ptr [esp + 02Ch]
add ecx, eax
jmp short loc_80ff40
loc_80ff3e:
xor ecx, ecx
loc_80ff40:
mov eax, dword ptr [ecx + 4]
cmp eax, 1
je short loc_80ff4d
cmp eax, 2
jne short loc_80ff66
loc_80ff4d:
mov eax, dword ptr [ebx + 01Ch]
mov ebp, dword ptr [ecx]
add eax, edi
inc esi
add edi, 0Ch
mov dword ptr [eax], ebp
mov ebp, dword ptr [ecx + 4]
mov dword ptr [eax + 4], ebp
mov ecx, dword ptr [ecx + 01Ch]
mov dword ptr [eax + 8], ecx
loc_80ff66:
mov eax, dword ptr [esp + 02Ch]
inc edx
add eax, 024h
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [eax + 01Ch]
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [eax]
cmp edx, ecx
jb short loc_80ff33
loc_80ff82:
mov edx, dword ptr [ebx + 01Ch]
push -1
push 0
push 0
push 0Ch
push esi
push edx
mov dword ptr [ebx + 018h], esi
call near ptr __rx_rxRadixExchangeSort
add esp, 018h
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
