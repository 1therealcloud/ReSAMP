.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?expand_right_edge@D3DX@@YGXPAPAEHII@Z:near
public ?h2v1_downsample_orig@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z
public loc_5c7cb4
public loc_5c7cc0
public loc_5c7ceb
public loc_5c7d03
.text segment byte public use32 'CODE'
?h2v1_downsample_orig@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z:
sub esp, 0Ch
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
mov esi, dword ptr [esp + 020h]
push edi
mov edi, dword ptr [ebp + 01Ch]
shl edi, 3
lea eax, [edi + edi*1]
push eax
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [eax + 01Ch]
mov edx, dword ptr [eax + 0DCh]
push ecx
push edx
push esi
mov dword ptr [esp + 020h], edi
call near ptr ?expand_right_edge@D3DX@@YGXPAPAEHII@Z
mov eax, dword ptr [ebp + 0Ch]
add esp, 010h
test eax, eax
mov dword ptr [esp + 01Ch], 0
jle short loc_5c7d03
push ebx
mov ebx, dword ptr [esp + 02Ch]
mov edx, esi
sub ebx, esi
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 018h], ebx
loc_5c7cb4:
mov ecx, dword ptr [ebx + edx*1]
mov eax, dword ptr [edx]
xor esi, esi
test edi, edi
jbe short loc_5c7ceb
nop
loc_5c7cc0:
movzx edx, byte ptr [eax + 1]
movzx ebx, byte ptr [eax]
mov ebp, esi
add ebp, edx
add ebx, ebp
sar ebx, 1
mov byte ptr [ecx], bl
inc ecx
xor esi, 1
add eax, 2
dec edi
jne short loc_5c7cc0
mov edi, dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 018h]
loc_5c7ceb:
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [ebp + 0Ch]
inc eax
add edx, 4
cmp eax, ecx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 010h], edx
jl short loc_5c7cb4
pop ebx
loc_5c7d03:
pop edi
pop esi
pop ebp
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
