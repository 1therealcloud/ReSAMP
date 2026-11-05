.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?process_data_simple_main@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAII@Z
public loc_5c5344
public loc_5c536f
public loc_5c5393
public loc_5c53b2
public loc_5c53bc
public loc_5c53be
.text segment byte public use32 'CODE'
?process_data_simple_main@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAII@Z:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, dword ptr [edi + 0140h]
mov eax, dword ptr [esi + 8]
cmp eax, dword ptr [edi + 0E0h]
jae near ptr loc_5c53be
push ebx
mov ebx, dword ptr [esp + 018h]
push ebp
lea ebp, [esi + 0Ch]
loc_5c5344:
cmp dword ptr [ebp], 8
jae short loc_5c536f
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [edi + 0144h]
push 8
push ebp
lea edx, [esi + 018h]
push edx
mov edx, dword ptr [esp + 024h]
push eax
push ebx
push edx
push edi
call dword ptr [ecx + 4]
mov eax, dword ptr [ebp]
add esp, 01Ch
cmp eax, 8
loc_5c536f:
jne short loc_5c53bc
mov eax, dword ptr [edi + 0148h]
lea ecx, [esi + 018h]
push ecx
push edi
call dword ptr [eax + 4]
add esp, 8
test al, al
mov al, byte ptr [esi + 010h]
je short loc_5c53b2
test al, al
je short loc_5c5393
inc dword ptr [ebx]
mov byte ptr [esi + 010h], 0
loc_5c5393:
mov ecx, dword ptr [esi + 8]
inc ecx
mov dword ptr [ebp], 0
mov dword ptr [esi + 8], ecx
mov eax, dword ptr [edi + 0E0h]
mov edx, ecx
cmp edx, eax
jb short loc_5c5344
pop ebp
pop ebx
pop edi
pop esi
ret
loc_5c53b2:
test al, al
jne short loc_5c53bc
dec dword ptr [ebx]
mov byte ptr [esi + 010h], 1
loc_5c53bc:
pop ebp
pop ebx
loc_5c53be:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
