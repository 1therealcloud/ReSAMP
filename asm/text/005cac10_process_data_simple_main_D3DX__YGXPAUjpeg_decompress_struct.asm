.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?process_data_simple_main@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAEPAII@Z
public loc_5cac3c
public loc_5cac79
public loc_5cac7b
.text segment byte public use32 'CODE'
?process_data_simple_main@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAEPAII@Z:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, dword ptr [edi + 0184h]
mov al, byte ptr [esi + 018h]
test al, al
jne short loc_5cac3c
mov eax, dword ptr [edi + 0188h]
lea ecx, [esi + 8]
push ecx
push edi
call dword ptr [eax + 0Ch]
add esp, 8
test eax, eax
je short loc_5cac7b
mov byte ptr [esi + 018h], 1
loc_5cac3c:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [edi + 018Ch]
push ebx
push ebp
mov ebp, dword ptr [edi + 0118h]
push eax
mov eax, dword ptr [esp + 01Ch]
push ecx
push eax
push ebp
lea ebx, [esi + 01Ch]
push ebx
lea ecx, [esi + 8]
push ecx
push edi
call dword ptr [edx + 4]
mov eax, dword ptr [ebx]
add esp, 01Ch
cmp eax, ebp
jb short loc_5cac79
mov byte ptr [esi + 018h], 0
mov dword ptr [ebx], 0
loc_5cac79:
pop ebp
pop ebx
loc_5cac7b:
pop edi
pop esi
ret
db 090h,090h
.text ends
end
