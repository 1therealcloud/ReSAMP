.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_get_large@D3DX@@YGPAXPAUjpeg_common_struct@1@I@Z:near
public ?alloc_large@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z
public loc_5ced41
public loc_5ced51
public loc_5ced5e
public loc_5ced74
public loc_5ceda1
.text segment byte public use32 'CODE'
?alloc_large@D3DX@@YGPAXPAUjpeg_common_struct@1@HI@Z:
push ebx
mov ebx, dword ptr [esp + 010h]
cmp ebx, 03B9AC9F0h
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov ebp, dword ptr [edi + 4]
jbe short loc_5ced41
mov eax, dword ptr [edi]
mov dword ptr [eax + 014h], 036h
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 018h], 3
mov edx, dword ptr [edi]
push edi
call dword ptr [edx]
add esp, 4
loc_5ced41:
mov eax, ebx
and eax, 7
jbe short loc_5ced51
mov ecx, 8
sub ecx, eax
add ebx, ecx
loc_5ced51:
mov eax, dword ptr [esp + 018h]
test eax, eax
jl short loc_5ced5e
cmp eax, 2
jl short loc_5ced74
loc_5ced5e:
mov edx, dword ptr [edi]
mov dword ptr [edx + 014h], 0Eh
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 018h], eax
mov edx, dword ptr [edi]
push edi
call dword ptr [edx]
add esp, 4
loc_5ced74:
lea eax, [ebx + 010h]
push eax
push edi
call near ptr ?jpeg_get_large@D3DX@@YGPAXPAUjpeg_common_struct@1@I@Z
mov esi, eax
add esp, 8
test esi, esi
jne short loc_5ceda1
mov ecx, dword ptr [edi]
mov dword ptr [ecx + 014h], 036h
mov edx, dword ptr [edi]
mov dword ptr [edx + 018h], 4
mov eax, dword ptr [edi]
push edi
call dword ptr [eax]
add esp, 4
loc_5ceda1:
mov eax, dword ptr [ebp + 04Ch]
lea ecx, [ebx + 010h]
add eax, ecx
mov dword ptr [ebp + 04Ch], eax
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [ebp + eax*4 + 03Ch]
mov dword ptr [esi + 4], ebx
mov dword ptr [esi], edx
mov dword ptr [esi + 8], 0
mov dword ptr [ebp + eax*4 + 03Ch], esi
pop edi
lea eax, [esi + 010h]
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
