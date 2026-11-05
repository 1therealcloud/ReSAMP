.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?expand_right_edge@D3DX@@YGXPAPAEHII@Z:near
public ?h2v2_downsample_orig@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z
public loc_5c7d60
public loc_5c7d80
public loc_5c7dc4
public loc_5c7ddb
.text segment byte public use32 'CODE'
?h2v2_downsample_orig@D3DX@@YGXPAUjpeg_compress_struct@1@PAUjpeg_component_info@1@PAPAE2@Z:
sub esp, 010h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 024h]
mov ebx, dword ptr [esi + 01Ch]
push edi
mov edi, dword ptr [esp + 02Ch]
shl ebx, 3
lea eax, [ebx + ebx*1]
push eax
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax + 01Ch]
mov edx, dword ptr [eax + 0DCh]
push ecx
push edx
push edi
mov dword ptr [esp + 02Ch], ebx
call near ptr ?expand_right_edge@D3DX@@YGXPAPAEHII@Z
mov eax, dword ptr [esi + 0Ch]
xor ebp, ebp
add esp, 010h
test eax, eax
mov dword ptr [esp + 014h], ebp
jle near ptr loc_5c7ddb
mov edx, edi
mov dword ptr [esp + 010h], edx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5c7d60:
test ebx, ebx
mov eax, dword ptr [esp + 030h]
mov esi, dword ptr [eax + ebp*4]
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edi, 1
jbe short loc_5c7dc4
mov dword ptr [esp + 024h], ebx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c7d80:
movzx edx, byte ptr [ecx + 1]
movzx ebx, byte ptr [eax + 1]
add edx, ebx
movzx ebx, byte ptr [ecx]
mov dword ptr [esp + 018h], ecx
movzx ecx, byte ptr [eax]
add ebx, edi
add ebx, edx
mov edx, dword ptr [esp + 024h]
add ecx, ebx
sar ecx, 2
mov byte ptr [esi], cl
mov ecx, dword ptr [esp + 018h]
inc esi
xor edi, 3
add eax, 2
add ecx, 2
dec edx
mov dword ptr [esp + 024h], edx
jne short loc_5c7d80
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
loc_5c7dc4:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [eax + 0Ch]
add edx, 8
inc ebp
cmp ebp, ecx
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], ebp
jl short loc_5c7d60
loc_5c7ddb:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
