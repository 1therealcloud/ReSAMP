.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _masterFreeListPtr:byte
public _RwFreeListDestroy
public loc_801ba0
public loc_801bc4
public loc_801bf0
public loc_801c00
.text segment byte public use32 'CODE'
_RwFreeListDestroy:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [esi + 01Ch]
lea edi, [esi + 010h]
mov dword ptr [eax], ecx
mov edx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 020h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [edi]
cmp eax, edi
je short loc_801bc4
loc_801ba0:
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax]
push eax
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
mov eax, dword ptr [edi]
add esp, 4
cmp eax, edi
jne short loc_801ba0
loc_801bc4:
test byte ptr [esi + 018h], 1
jne short loc_801c00
mov eax, dword ptr ds:[_masterFreeListPtr]
cmp eax, esi
je short loc_801bf0
test eax, eax
je short loc_801bf0
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push eax
call dword ptr [ecx + 0148h]
add esp, 8
mov eax, 1
pop edi
pop esi
ret
loc_801bf0:
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0138h]
add esp, 4
loc_801c00:
pop edi
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
