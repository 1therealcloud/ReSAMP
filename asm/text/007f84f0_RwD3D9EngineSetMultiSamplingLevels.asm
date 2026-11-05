.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MaxMultisamplingLevels:byte
extern _MaxMultisamplingLevelsNonMask:byte
extern _SelectedMultisamplingLevels:byte
extern _SelectedMultisamplingLevelsNonMask:byte
extern __RwD3DAdapterIndex:byte
extern __RwD3DAdapterType:byte
extern __RwDirect3DObject:byte
extern unk_c9bef0:byte
extern unk_c9bef8:byte
public _RwD3D9EngineSetMultiSamplingLevels
public loc_7f8500
public loc_7f851d
public loc_7f8529
public loc_7f855f
.text segment byte public use32 'CODE'
_RwD3D9EngineSetMultiSamplingLevels:
mov eax, dword ptr ds:[_MaxMultisamplingLevels]
push edi
mov edi, dword ptr [esp + 8]
cmp edi, eax
jbe short loc_7f8500
mov edi, eax
loc_7f8500:
mov eax, edi
cmp edi, 2
mov dword ptr ds:[_SelectedMultisamplingLevels], eax
jae short loc_7f851d
mov eax, 1
pop edi
mov dword ptr ds:[_SelectedMultisamplingLevels], eax
mov dword ptr ds:[_SelectedMultisamplingLevelsNonMask], eax
ret
loc_7f851d:
push esi
mov esi, dword ptr ds:[unk_c9bef8]
not esi
and esi, 1
loc_7f8529:
mov ecx, dword ptr ds:[__RwDirect3DObject]
push 0
push eax
mov eax, dword ptr ds:[unk_c9bef0]
mov edx, dword ptr [ecx]
push esi
push eax
mov eax, dword ptr ds:[__RwD3DAdapterType]
push eax
mov eax, dword ptr ds:[__RwD3DAdapterIndex]
push eax
push ecx
call dword ptr [edx + 02Ch]
test eax, eax
jge short loc_7f855f
mov eax, dword ptr ds:[_SelectedMultisamplingLevels]
dec eax
cmp eax, 2
mov dword ptr ds:[_SelectedMultisamplingLevels], eax
jae short loc_7f8529
loc_7f855f:
mov eax, dword ptr ds:[_MaxMultisamplingLevelsNonMask]
xor edx, edx
imul eax, edi
div dword ptr ds:[_MaxMultisamplingLevels]
pop esi
pop edi
mov dword ptr ds:[_SelectedMultisamplingLevelsNonMask], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
