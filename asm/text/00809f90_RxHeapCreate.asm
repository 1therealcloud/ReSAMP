.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _HeapSuperBlockReset:near
extern _RwEngineInstance:byte
public _RxHeapCreate
public loc_809fa5
public loc_809fd9
public loc_80a02e
public loc_80a046
public loc_80a04f
public loc_80a06a
public loc_80a078
public loc_80a087
public loc_80a097
.text segment byte public use32 'CODE'
_RxHeapCreate:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
cmp edi, 0400h
jae short loc_809fa5
mov edi, 0400h
loc_809fa5:
mov eax, dword ptr ds:[_RwEngineInstance]
push 040409h
push 01Ch
call dword ptr [eax + 0134h]
mov esi, eax
xor ebp, ebp
add esp, 8
cmp esi, ebp
je near ptr loc_80a097
add edi, 01Fh
and edi, 0FFFFFFE0h
cmp edi, 080h
jae short loc_809fd9
mov edi, 080h
loc_809fd9:
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [edi + 08Bh]
push 01040409h
push ecx
call dword ptr [edx + 0134h]
mov ebx, eax
add esp, 8
cmp ebx, ebp
je near ptr loc_80a087
lea eax, [ebx + 08Bh]
mov dword ptr [ebx + 4], edi
and al, 080h
mov dword ptr [ebx + 8], ebp
mov dword ptr [ebx], eax
mov dword ptr [esi], edi
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 0Ch], ebp
mov dword ptr [esi + 010h], ebp
mov dword ptr [esi + 018h], 1
mov dword ptr [esi + 014h], 0
mov edi, dword ptr [ebx + 8]
test edi, edi
je short loc_80a04f
loc_80a02e:
push esi
push ebp
push edi
call near ptr _HeapSuperBlockReset
add esp, 0Ch
test eax, eax
je short loc_80a078
test ebp, ebp
jne short loc_80a046
mov ecx, dword ptr [edi]
mov dword ptr [esi + 8], ecx
loc_80a046:
mov ebp, edi
mov edi, dword ptr [edi + 8]
test edi, edi
jne short loc_80a02e
loc_80a04f:
mov edi, dword ptr [esi + 4]
push esi
push ebp
push edi
call near ptr _HeapSuperBlockReset
add esp, 0Ch
test eax, eax
je short loc_80a078
test ebp, ebp
jne short loc_80a06a
mov edx, dword ptr [edi]
mov dword ptr [esi + 8], edx
loc_80a06a:
mov dword ptr [esi + 018h], 0
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
ret
loc_80a078:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
call dword ptr [eax + 0138h]
add esp, 4
loc_80a087:
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [ecx + 0138h]
add esp, 4
loc_80a097:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
db 090h,090h
.text ends
end
