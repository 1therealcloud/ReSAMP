.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?compress_data@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z:near
extern ?compress_first_pass@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z:near
extern ?compress_output@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z:near
public ?start_pass_coef@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z
public loc_5c3031
public loc_5c3034
public loc_5c306a
public loc_5c3082
public loc_5c308c
public loc_5c30a4
public loc_5c30ae
public loc_5c30c6
.text segment byte public use32 'CODE'
?start_pass_coef@D3DX@@YGXPAUjpeg_compress_struct@1@W4J_BUF_MODE@1@@Z:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov esi, dword ptr [eax + 0148h]
mov dword ptr [esi + 8], 0
mov ebx, dword ptr [eax + 0E4h]
mov ecx, dword ptr [eax + 0148h]
mov edx, 1
cmp ebx, edx
jg short loc_5c3034
mov edx, dword ptr [eax + 0E0h]
mov ebx, dword ptr [ecx + 8]
dec edx
cmp ebx, edx
mov edx, dword ptr [eax + 0E8h]
jae short loc_5c3031
mov edx, dword ptr [edx + 0Ch]
jmp short loc_5c3034
loc_5c3031:
mov edx, dword ptr [edx + 048h]
loc_5c3034:
mov dword ptr [ecx + 014h], edx
mov dword ptr [ecx + 0Ch], 0
mov dword ptr [ecx + 010h], 0
mov ecx, dword ptr [esp + 010h]
sub ecx, 0
je short loc_5c30ae
sub ecx, 2
je short loc_5c308c
dec ecx
je short loc_5c306a
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 4
mov edx, dword ptr [eax]
push eax
call dword ptr [edx]
add esp, 4
pop esi
pop ebx
ret
loc_5c306a:
mov ecx, dword ptr [esi + 040h]
test ecx, ecx
jne short loc_5c3082
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 4
mov edx, dword ptr [eax]
push eax
call dword ptr [edx]
add esp, 4
loc_5c3082:
mov dword ptr [esi + 4], offset ?compress_first_pass@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z
pop esi
pop ebx
ret
loc_5c308c:
mov ecx, dword ptr [esi + 040h]
test ecx, ecx
jne short loc_5c30a4
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 4
mov edx, dword ptr [eax]
push eax
call dword ptr [edx]
add esp, 4
loc_5c30a4:
mov dword ptr [esi + 4], offset ?compress_output@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z
pop esi
pop ebx
ret
loc_5c30ae:
mov ecx, dword ptr [esi + 040h]
test ecx, ecx
je short loc_5c30c6
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 4
mov edx, dword ptr [eax]
push eax
call dword ptr [edx]
add esp, 4
loc_5c30c6:
mov dword ptr [esi + 4], offset ?compress_data@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAPAE@Z
pop esi
pop ebx
ret
.text ends
end
