.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _masterFreeListPtr:byte
extern unk_c9a604:byte
extern unk_c9a630:byte
public _Z14_rwMemoryClosev
public loc_802105
public loc_802121
public loc_802145
public loc_80216b
public loc_80217b
public loc_80218b
public loc_8021b0
public loc_8021d4
public loc_802208
public loc_802218
.text segment byte public use32 'CODE'
_Z14_rwMemoryClosev:
mov eax, dword ptr ds:[unk_c9a604]
push ebp
xor ebp, ebp
push esi
cmp eax, offset unk_c9a604
push edi
je near ptr loc_80218b
loc_802105:
mov ecx, dword ptr [eax]
lea esi, [eax - 01Ch]
mov eax, dword ptr [eax + 4]
lea edi, [esi + 010h]
mov dword ptr [eax], ecx
mov edx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 020h]
mov dword ptr [edx + 4], eax
mov eax, dword ptr [edi]
cmp eax, edi
je short loc_802145
loc_802121:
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
jne short loc_802121
loc_802145:
test byte ptr [esi + 018h], 1
jne short loc_80217b
mov eax, dword ptr ds:[_masterFreeListPtr]
cmp eax, esi
je short loc_80216b
cmp eax, ebp
je short loc_80216b
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
push eax
call dword ptr [ecx + 0148h]
add esp, 8
jmp short loc_80217b
loc_80216b:
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0138h]
add esp, 4
loc_80217b:
mov eax, dword ptr ds:[unk_c9a604]
cmp eax, offset unk_c9a604
jne near ptr loc_802105
loc_80218b:
mov eax, dword ptr ds:[_masterFreeListPtr]
mov edi, eax
mov edx, dword ptr [eax + 020h]
mov esi, dword ptr [eax + 01Ch]
lea ecx, [eax + 01Ch]
add eax, 020h
mov dword ptr [edx], esi
lea esi, [edi + 010h]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [eax]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [esi]
cmp eax, esi
je short loc_8021d4
loc_8021b0:
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax]
push eax
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
mov eax, dword ptr [esi]
add esp, 4
cmp eax, esi
jne short loc_8021b0
loc_8021d4:
test byte ptr [edi + 018h], 1
jne short loc_802218
mov eax, dword ptr ds:[_masterFreeListPtr]
cmp eax, edi
je short loc_802208
cmp eax, ebp
je short loc_802208
mov ecx, dword ptr ds:[_RwEngineInstance]
push edi
push eax
call dword ptr [ecx + 0148h]
add esp, 8
mov dword ptr ds:[_masterFreeListPtr], ebp
mov dword ptr ds:[unk_c9a630], ebp
pop edi
pop esi
pop ebp
ret
loc_802208:
mov edx, dword ptr ds:[_RwEngineInstance]
push edi
call dword ptr [edx + 0138h]
add esp, 4
loc_802218:
pop edi
mov dword ptr ds:[_masterFreeListPtr], ebp
mov dword ptr ds:[unk_c9a630], ebp
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
