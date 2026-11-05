.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?h2v1_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z
public loc_5cd0a6
public loc_5cd0b4
public loc_5cd0c1
public loc_5cd0d9
.text segment byte public use32 'CODE'
?h2v1_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z:
mov eax, dword ptr [esp + 010h]
push ebx
mov ebx, dword ptr [esp + 8]
push edi
mov edi, dword ptr [eax]
mov eax, dword ptr [ebx + 0114h]
test eax, eax
mov dword ptr [esp + 018h], 0
jle short loc_5cd0d9
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
sub ebp, edi
loc_5cd0a6:
mov eax, dword ptr [edi]
mov ecx, dword ptr [ebx + 05Ch]
mov esi, dword ptr [edi + ebp*1]
add ecx, eax
cmp eax, ecx
jae short loc_5cd0c1
loc_5cd0b4:
mov dl, byte ptr [esi]
inc esi
mov byte ptr [eax], dl
inc eax
mov byte ptr [eax], dl
inc eax
cmp eax, ecx
jb short loc_5cd0b4
loc_5cd0c1:
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [ebx + 0114h]
inc eax
add edi, 4
cmp eax, ecx
mov dword ptr [esp + 020h], eax
jl short loc_5cd0a6
pop esi
pop ebp
loc_5cd0d9:
pop edi
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
