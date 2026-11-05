.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?gray_rgb_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z
public loc_5c91a2
public loc_5c91c0
public loc_5c91d3
public loc_5c91dc
.text segment byte public use32 'CODE'
?gray_rgb_convert@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEIPAPAEH@Z:
mov eax, dword ptr [esp + 4]
push edi
mov edi, dword ptr [eax + 05Ch]
mov eax, dword ptr [esp + 018h]
dec eax
js short loc_5c91dc
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
mov ebp, dword ptr [esp + 01Ch]
shl ebx, 2
inc eax
push esi
mov dword ptr [esp + 014h], eax
loc_5c91a2:
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [ecx]
mov esi, dword ptr [ebx + edx*1]
mov eax, dword ptr [ebp]
add ebx, 4
add ebp, 4
xor edx, edx
test edi, edi
jbe short loc_5c91d3
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c91c0:
mov cl, byte ptr [edx + esi*1]
mov byte ptr [eax + 2], cl
mov byte ptr [eax + 1], cl
mov byte ptr [eax], cl
add eax, 4
inc edx
cmp edx, edi
jb short loc_5c91c0
loc_5c91d3:
dec dword ptr [esp + 014h]
jne short loc_5c91a2
pop esi
pop ebp
pop ebx
loc_5c91dc:
pop edi
ret
db 090h,090h
.text ends
end
