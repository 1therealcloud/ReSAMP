.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_write_scanlines@D3DX@@YGIPAUjpeg_compress_struct@1@PAPAEI@Z
public loc_5c2754
public loc_5c2773
public loc_5c2795
public loc_5c27a9
public loc_5c27be
.text segment byte public use32 'CODE'
?jpeg_write_scanlines@D3DX@@YGIPAUjpeg_compress_struct@1@PAPAEI@Z:
push esi
mov esi, dword ptr [esp + 8]
cmp dword ptr [esi + 014h], 065h
je short loc_5c2754
mov eax, dword ptr [esi]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [esi]
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [esi]
push esi
call dword ptr [eax]
add esp, 4
loc_5c2754:
mov ecx, dword ptr [esi + 0D0h]
cmp ecx, dword ptr [esi + 020h]
jb short loc_5c2773
mov edx, dword ptr [esi]
mov dword ptr [edx + 014h], 07Bh
mov eax, dword ptr [esi]
push -1
push esi
call dword ptr [eax + 4]
add esp, 8
loc_5c2773:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_5c2795
mov ecx, dword ptr [esi + 0D0h]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [esi + 020h]
mov dword ptr [edx + 8], eax
mov ecx, dword ptr [esi + 8]
push esi
call dword ptr [ecx]
add esp, 4
loc_5c2795:
mov eax, dword ptr [esi + 013Ch]
mov cl, byte ptr [eax + 0Ch]
test cl, cl
je short loc_5c27a9
push esi
call dword ptr [eax + 4]
add esp, 4
loc_5c27a9:
mov ecx, dword ptr [esi + 0D0h]
mov eax, dword ptr [esi + 020h]
sub eax, ecx
mov ecx, dword ptr [esp + 010h]
cmp ecx, eax
jbe short loc_5c27be
mov ecx, eax
loc_5c27be:
mov edx, dword ptr [esi + 0140h]
push ecx
mov ecx, dword ptr [esp + 010h]
lea eax, [esp + 0Ch]
push eax
push ecx
push esi
mov dword ptr [esp + 018h], 0
call dword ptr [edx + 4]
mov ecx, dword ptr [esi + 0D0h]
mov eax, dword ptr [esp + 018h]
add ecx, eax
add esp, 010h
mov dword ptr [esi + 0D0h], ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
