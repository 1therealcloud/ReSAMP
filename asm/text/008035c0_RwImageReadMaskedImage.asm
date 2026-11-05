.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwImageApplyMask:near
extern _RwImageRead:near
extern _Z15RwImageMakeMaskP7RwImage:near
extern _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv:near
extern unk_8e2670:byte
extern unk_c9a65c:byte
public _RwImageReadMaskedImage
public loc_803623
public loc_803634
public loc_803653
public loc_803677
public loc_8036bf
public loc_8036cb
public loc_8036e3
public loc_8036e9
public loc_80370d
public loc_803731
.text segment byte public use32 'CODE'
_RwImageReadMaskedImage:
mov eax, dword ptr [esp + 4]
push ebx
push esi
push edi
push eax
call near ptr _RwImageRead
mov esi, eax
xor ebx, ebx
add esp, 4
cmp esi, ebx
je near ptr loc_8036e3
mov eax, dword ptr [esp + 014h]
cmp eax, ebx
je near ptr loc_803731
cmp byte ptr [eax], bl
je near ptr loc_803731
push eax
call near ptr _RwImageRead
mov edi, eax
add esp, 4
cmp edi, ebx
jne short loc_803634
test byte ptr [esi], 1
je short loc_803623
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
mov eax, dword ptr [esi]
add esp, 4
and al, 0FEh
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi + 018h], ebx
mov dword ptr [esi], eax
loc_803623:
push esi
push offset unk_8e2670
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
push esi
jmp near ptr loc_8036cb
loc_803634:
push edi
call near ptr _Z15RwImageMakeMaskP7RwImage
add esp, 4
test eax, eax
je short loc_803653
push edi
push esi
call near ptr _RwImageApplyMask
add esp, 8
test eax, eax
jne near ptr loc_8036e9
loc_803653:
test byte ptr [esi], 1
je short loc_803677
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
mov eax, dword ptr [esi]
add esp, 4
and al, 0FEh
mov dword ptr [esi + 014h], ebx
mov dword ptr [esi], eax
mov dword ptr [esi + 018h], ebx
loc_803677:
push esi
push offset unk_8e2670
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov edx, dword ptr ds:[unk_c9a65c]
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
mov ecx, dword ptr [edx + eax*1]
push ecx
call dword ptr [eax + 0148h]
mov al, byte ptr [edi]
add esp, 010h
test al, 1
je short loc_8036bf
mov edx, dword ptr [edi + 014h]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0138h]
mov eax, dword ptr [edi]
add esp, 4
and al, 0FEh
mov dword ptr [edi + 014h], ebx
mov dword ptr [edi + 018h], ebx
mov dword ptr [edi], eax
loc_8036bf:
push edi
push offset unk_8e2670
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
push edi
loc_8036cb:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a65c]
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 010h
loc_8036e3:
pop edi
pop esi
xor eax, eax
pop ebx
ret
loc_8036e9:
test byte ptr [edi], 1
je short loc_80370d
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
mov eax, dword ptr [edi]
add esp, 4
and al, 0FEh
mov dword ptr [edi + 014h], ebx
mov dword ptr [edi + 018h], ebx
mov dword ptr [edi], eax
loc_80370d:
push edi
push offset unk_8e2670
call near ptr _Z29_rwPluginRegistryDeInitObjectPK16RwPluginRegistryPv
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9a65c]
push edi
mov ecx, dword ptr [edx + eax*1]
push ecx
call dword ptr [eax + 0148h]
add esp, 010h
loc_803731:
mov eax, esi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
