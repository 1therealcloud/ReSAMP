.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z:near
public ?h2v2_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z
public loc_5cd102
public loc_5cd114
public loc_5cd121
public loc_5cd14f
.text segment byte public use32 'CODE'
?h2v2_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z:
mov eax, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [eax]
push ebp
mov ebp, dword ptr [esp + 0Ch]
mov eax, dword ptr [ebp + 0114h]
push esi
xor esi, esi
test eax, eax
jle short loc_5cd14f
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], ecx
push edi
loc_5cd102:
mov eax, dword ptr [ebx + esi*4]
mov ecx, dword ptr [ebp + 05Ch]
mov edx, dword ptr [esp + 020h]
mov edi, dword ptr [edx]
add ecx, eax
cmp eax, ecx
jae short loc_5cd121
loc_5cd114:
mov dl, byte ptr [edi]
inc edi
mov byte ptr [eax], dl
inc eax
mov byte ptr [eax], dl
inc eax
cmp eax, ecx
jb short loc_5cd114
loc_5cd121:
mov eax, dword ptr [ebp + 05Ch]
push eax
push 1
lea ecx, [esi + 1]
push ecx
push ebx
push esi
push ebx
call near ptr ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [ebp + 0114h]
add edx, 4
add esi, 2
add esp, 018h
cmp esi, eax
mov dword ptr [esp + 020h], edx
jl short loc_5cd102
pop edi
loc_5cd14f:
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
