.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z:near
public ?int_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z
public loc_5ccfd0
public loc_5ccfe6
public loc_5cd021
public loc_5cd029
public loc_5cd04b
public loc_5cd070
.text segment byte public use32 'CODE'
?int_upsample@D3DX@@YGXPAUjpeg_decompress_struct@1@PAUjpeg_component_info@1@PAPAEPAPAPAE@Z:
sub esp, 010h
mov ecx, dword ptr [esp + 020h]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [edx + 01A0h]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov ecx, dword ptr [esp + 018h]
mov ecx, dword ptr [ecx + 4]
add eax, ecx
mov ecx, dword ptr [edx + 0114h]
push ebx
push edi
movzx edi, byte ptr [eax + 044h]
movzx eax, byte ptr [eax + 048h]
xor ebx, ebx
test ecx, ecx
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 0Ch], ebx
jle near ptr loc_5cd070
mov ecx, dword ptr [esp + 024h]
push ebp
mov dword ptr [esp + 02Ch], ecx
push esi
loc_5ccfd0:
mov esi, dword ptr [esp + 010h]
mov esi, dword ptr [esi + ebx*4]
mov ebp, dword ptr [edx + 05Ch]
mov ecx, dword ptr [esp + 030h]
mov ecx, dword ptr [ecx]
add ebp, esi
cmp esi, ebp
jae short loc_5cd029
loc_5ccfe6:
mov al, byte ptr [ecx]
inc ecx
test edi, edi
mov dword ptr [esp + 01Ch], ecx
jle short loc_5cd021
mov bl, al
mov bh, bl
mov ecx, edi
mov edx, ecx
shr ecx, 2
mov edi, esi
mov eax, ebx
shl eax, 010h
mov ax, bx
mov ebx, dword ptr [esp + 014h]
rep stosd
mov ecx, edx
mov edx, dword ptr [esp + 024h]
and ecx, 3
rep stosb
mov edi, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
add esi, edi
loc_5cd021:
cmp esi, ebp
jb short loc_5ccfe6
mov eax, dword ptr [esp + 028h]
loc_5cd029:
cmp eax, 1
jle short loc_5cd04b
mov ecx, dword ptr [edx + 05Ch]
push ecx
dec eax
push eax
mov eax, dword ptr [esp + 018h]
lea edx, [ebx + 1]
push edx
push eax
push ebx
push eax
call near ptr ?jcopy_sample_rows@D3DX@@YGXPAPAEH0HHI@Z
mov edx, dword ptr [esp + 03Ch]
add esp, 018h
loc_5cd04b:
mov ebp, dword ptr [esp + 030h]
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [edx + 0114h]
add ebx, eax
add ebp, 4
cmp ebx, ecx
mov dword ptr [esp + 030h], ebp
mov dword ptr [esp + 014h], ebx
jl near ptr loc_5ccfd0
pop esi
pop ebp
loc_5cd070:
pop edi
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
