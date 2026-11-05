.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_suppress_tables@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z
public loc_5cfa65
public loc_5cfa72
public loc_5cfa7f
public loc_5cfa8c
public loc_5cfa95
public loc_5cfaa2
public loc_5cfaae
.text segment byte public use32 'CODE'
?jpeg_suppress_tables@D3DX@@YGXPAUjpeg_compress_struct@1@H@Z:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 048h]
test ecx, ecx
mov dl, byte ptr [esp + 8]
je short loc_5cfa65
mov byte ptr [ecx + 080h], dl
loc_5cfa65:
mov ecx, dword ptr [eax + 04Ch]
test ecx, ecx
je short loc_5cfa72
mov byte ptr [ecx + 080h], dl
loc_5cfa72:
mov ecx, dword ptr [eax + 050h]
test ecx, ecx
je short loc_5cfa7f
mov byte ptr [ecx + 080h], dl
loc_5cfa7f:
mov ecx, dword ptr [eax + 054h]
test ecx, ecx
je short loc_5cfa8c
mov byte ptr [ecx + 080h], dl
loc_5cfa8c:
push esi
add eax, 068h
mov esi, 4
loc_5cfa95:
mov ecx, dword ptr [eax - 010h]
test ecx, ecx
je short loc_5cfaa2
mov byte ptr [ecx + 0111h], dl
loc_5cfaa2:
mov ecx, dword ptr [eax]
test ecx, ecx
je short loc_5cfaae
mov byte ptr [ecx + 0111h], dl
loc_5cfaae:
add eax, 4
dec esi
jne short loc_5cfa95
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
