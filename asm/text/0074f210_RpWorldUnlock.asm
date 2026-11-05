.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __rpBuildMeshAddTriangle:near
extern __rpBuildMeshCreate:near
extern __rpBuildMeshDestroy:near
extern __rpMeshOptimise:near
public _RpWorldUnlock
public loc_74f23f
public loc_74f2ff
public loc_74f323
public loc_74f33d
public loc_74f35d
public loc_74f363
public loc_74f370
public loc_74f385
public loc_74f3a0
public loc_74f3b4
public loc_74f3ca
public loc_74f3ce
public loc_74f3ee
public loc_74f436
public loc_74f474
public loc_74f47e
public loc_74f47f
public loc_74f48f
public loc_74f496
public loc_74f4a3
public loc_74f4c0
public loc_74f4c9
.text segment byte public use32 'CODE'
_RpWorldUnlock:
sub esp, 0130h
push ebx
push ebp
mov ebp, dword ptr [esp + 013Ch]
push esi
xor esi, esi
push edi
mov ebx, dword ptr [ebp + 01Ch]
mov dword ptr [esp + 020h], esi
test ebx, ebx
mov dword ptr [esp + 01Ch], ebx
jne short loc_74f23f
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0130h
ret
loc_74f23f:
cmp dword ptr [ebx], 0
jge near ptr loc_74f496
mov ecx, dword ptr [ebp + 010h]
xor eax, eax
mov ax, word ptr [ebx + 080h]
lea edx, [ecx + eax*4]
mov eax, dword ptr [ebx + 078h]
test eax, eax
mov dword ptr [esp + 03Ch], edx
jne near ptr loc_74f48f
xor eax, eax
mov ax, word ptr [ebx + 084h]
push eax
call near ptr __rpBuildMeshCreate
mov edi, eax
xor ecx, ecx
add esp, 4
cmp edi, ecx
mov dword ptr [esp + 02Ch], edi
je near ptr loc_74f4c9
mov eax, dword ptr [ebp + 014h]
mov dword ptr [esp + 018h], ecx
cmp eax, ecx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], ecx
je near ptr loc_74f474
mov ecx, dword ptr ds:[_RwEngineInstance]
lea esi, [eax*4]
push 010006h
push esi
call dword ptr [ecx + 0134h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 010507h
push esi
mov dword ptr [esp + 038h], eax
call dword ptr [edx + 0134h]
mov dword ptr [esp + 034h], eax
mov eax, dword ptr ds:[_RwEngineInstance]
push 010507h
push esi
call dword ptr [eax + 0134h]
mov ebp, eax
xor eax, eax
add esp, 018h
cmp word ptr [ebx + 084h], ax
mov dword ptr [esp + 034h], ebp
mov dword ptr [esp + 030h], eax
jbe near ptr loc_74f436
loc_74f2ff:
mov ecx, dword ptr [ebx + 4]
xor esi, esi
xor edi, edi
lea edx, [ecx + eax*8]
mov ecx, dword ptr [esp + 03Ch]
xor eax, eax
cmp word ptr [esp + 018h], si
mov ax, word ptr [edx + 6]
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [eax]
jbe short loc_74f33d
loc_74f323:
mov ebp, dword ptr [esp + 028h]
mov ecx, esi
and ecx, 0FFFFh
cmp dword ptr [ebp + ecx*4], eax
je short loc_74f33d
inc esi
cmp si, word ptr [esp + 018h]
jb short loc_74f323
loc_74f33d:
cmp si, word ptr [esp + 018h]
jne short loc_74f35d
mov ebp, dword ptr [esp + 028h]
mov ecx, esi
and ecx, 0FFFFh
mov dword ptr [ebp + ecx*4], eax
mov ecx, dword ptr [esp + 018h]
inc ecx
mov dword ptr [esp + 018h], ecx
loc_74f35d:
test eax, eax
je short loc_74f363
mov edi, dword ptr [eax]
loc_74f363:
mov eax, dword ptr [esp + 024h]
xor ecx, ecx
cmp word ptr [esp + 010h], cx
jbe short loc_74f385
loc_74f370:
mov ebp, ecx
and ebp, 0FFFFh
cmp dword ptr [eax + ebp*4], edi
je short loc_74f385
inc ecx
cmp cx, word ptr [esp + 010h]
jb short loc_74f370
loc_74f385:
cmp cx, word ptr [esp + 010h]
jne short loc_74f3a0
mov ebp, ecx
and ebp, 0FFFFh
mov dword ptr [eax + ebp*4], edi
mov eax, dword ptr [esp + 010h]
inc eax
mov dword ptr [esp + 010h], eax
loc_74f3a0:
mov eax, dword ptr [esp + 038h]
mov ebp, dword ptr [esp + 034h]
mov edi, dword ptr [eax + 8]
xor eax, eax
cmp word ptr [esp + 014h], ax
jbe short loc_74f3ce
loc_74f3b4:
mov ebx, eax
and ebx, 0FFFFh
cmp dword ptr [ebp + ebx*4], edi
je short loc_74f3ca
inc eax
cmp ax, word ptr [esp + 014h]
jb short loc_74f3b4
loc_74f3ca:
mov ebx, dword ptr [esp + 01Ch]
loc_74f3ce:
cmp ax, word ptr [esp + 014h]
jne short loc_74f3ee
mov ebx, eax
and ebx, 0FFFFh
mov dword ptr [ebp + ebx*4], edi
mov edi, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 01Ch]
inc edi
mov dword ptr [esp + 014h], edi
loc_74f3ee:
push eax
push ecx
mov cx, word ptr [edx + 6]
xor eax, eax
mov ax, word ptr [edx + 4]
mov edi, dword ptr [esp + 034h]
push esi
push ecx
xor ecx, ecx
push eax
mov cx, word ptr [edx + 2]
xor eax, eax
mov ax, word ptr [edx]
push ecx
mov ecx, dword ptr [esp + 050h]
push eax
push ecx
push edi
call near ptr __rpBuildMeshAddTriangle
mov eax, dword ptr [esp + 054h]
xor edx, edx
mov dx, word ptr [ebx + 084h]
add esp, 024h
inc eax
cmp eax, edx
mov dword ptr [esp + 030h], eax
jl near ptr loc_74f2ff
loc_74f436:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebp
call dword ptr [ecx + 0138h]
mov esi, dword ptr [esp + 02Ch]
mov ebp, dword ptr [esp + 0150h]
add esp, 0Ch
xor ecx, ecx
loc_74f474:
test byte ptr [ebp + 8], 1
je short loc_74f47e
push 1
jmp short loc_74f47f
loc_74f47e:
push ecx
loc_74f47f:
push edi
call near ptr __rpMeshOptimise
add esp, 8
test eax, eax
je short loc_74f4c0
mov dword ptr [ebx + 078h], eax
loc_74f48f:
mov ebx, dword ptr [esp + esi*4 + 040h]
dec esi
jmp short loc_74f4a3
loc_74f496:
mov eax, ebx
mov ebx, dword ptr [ebx + 8]
inc esi
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [esp + esi*4 + 040h], edx
loc_74f4a3:
test esi, esi
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], esi
jge near ptr loc_74f23f
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 0130h
ret
loc_74f4c0:
push edi
call near ptr __rpBuildMeshDestroy
add esp, 4
loc_74f4c9:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 0130h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
