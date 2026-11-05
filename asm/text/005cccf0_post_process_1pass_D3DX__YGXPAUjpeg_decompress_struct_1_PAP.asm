.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?post_process_1pass@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEPAIIPAPAE2I@Z
public loc_5ccd12
.text segment byte public use32 'CODE'
?post_process_1pass@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAPAEPAIIPAPAE2I@Z:
mov eax, dword ptr [esp + 01Ch]
push ebx
mov ebx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [ebx]
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esi + 018Ch]
sub eax, ecx
mov ecx, dword ptr [edi + 010h]
cmp eax, ecx
jbe short loc_5ccd12
mov eax, ecx
loc_5ccd12:
mov ecx, dword ptr [esi + 01A0h]
push eax
lea edx, [esp + 014h]
push edx
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 018h], 0
mov eax, dword ptr [edi + 0Ch]
push eax
mov eax, dword ptr [esp + 024h]
push edx
mov edx, dword ptr [esp + 024h]
push eax
push edx
push esi
call dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [ebx]
mov eax, dword ptr [esi + 01A8h]
push ecx
mov ecx, dword ptr [esp + 040h]
lea edx, [ecx + edx*4]
mov ecx, dword ptr [edi + 0Ch]
push edx
push ecx
push esi
call dword ptr [eax + 4]
mov eax, dword ptr [ebx]
mov edx, dword ptr [esp + 03Ch]
add esp, 02Ch
pop edi
add eax, edx
pop esi
mov dword ptr [ebx], eax
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
