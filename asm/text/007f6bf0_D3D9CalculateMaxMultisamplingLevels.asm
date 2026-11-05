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
public _D3D9CalculateMaxMultisamplingLevels
public loc_7f6c23
public loc_7f6c52
public loc_7f6ca2
.text segment byte public use32 'CODE'
_D3D9CalculateMaxMultisamplingLevels:
push ecx
push esi
mov esi, dword ptr ds:[unk_c9bef8]
push edi
mov edi, 1
not esi
mov eax, 2
mov dword ptr ds:[_MaxMultisamplingLevels], edi
mov dword ptr ds:[_SelectedMultisamplingLevels], edi
mov dword ptr ds:[_MaxMultisamplingLevelsNonMask], edi
mov dword ptr ds:[_SelectedMultisamplingLevelsNonMask], edi
and esi, edi
mov dword ptr [esp + 8], eax
loc_7f6c23:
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
mov eax, dword ptr [esp + 8]
jl short loc_7f6c52
mov dword ptr ds:[_MaxMultisamplingLevels], eax
loc_7f6c52:
inc eax
cmp eax, 010h
mov dword ptr [esp + 8], eax
jbe short loc_7f6c23
mov eax, dword ptr ds:[__RwDirect3DObject]
lea edx, [esp + 8]
push edx
mov edx, dword ptr ds:[unk_c9bef0]
mov ecx, dword ptr [eax]
push edi
push esi
push edx
mov edx, dword ptr ds:[__RwD3DAdapterType]
push edx
mov edx, dword ptr ds:[__RwD3DAdapterIndex]
push edx
push eax
call dword ptr [ecx + 02Ch]
pop edi
pop esi
test eax, eax
jl short loc_7f6ca2
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov ecx, dword ptr ds:[_MaxMultisamplingLevels]
inc eax
cmp eax, ecx
mov dword ptr ds:[_MaxMultisamplingLevelsNonMask], eax
jbe short loc_7f6ca2
mov dword ptr ds:[_MaxMultisamplingLevels], eax
loc_7f6ca2:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
