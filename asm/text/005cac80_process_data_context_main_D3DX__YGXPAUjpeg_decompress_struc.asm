.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?set_bottom_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
extern ?set_wraparound_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:near
public ?process_data_context_main@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAEPAII@Z
public loc_5cacbb
public loc_5cad1c
public loc_5cad41
public loc_5cad48
public loc_5cad8f
public loc_5cadb3
public loc_5cadb5
.text segment byte public use32 'CODE'
?process_data_context_main@D3DX@@YGXPAUjpeg_decompress_struct@1@PAPAEPAII@Z:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, dword ptr [edi + 0184h]
mov al, byte ptr [esi + 018h]
test al, al
jne short loc_5cacbb
mov ecx, dword ptr [esi + 028h]
mov edx, dword ptr [esi + ecx*4 + 020h]
mov eax, dword ptr [edi + 0188h]
push edx
push edi
call dword ptr [eax + 0Ch]
add esp, 8
test eax, eax
je near ptr loc_5cadb5
mov eax, dword ptr [esi + 034h]
inc eax
mov byte ptr [esi + 018h], 1
mov dword ptr [esi + 034h], eax
loc_5cacbb:
mov eax, dword ptr [esi + 02Ch]
sub eax, 0
push ebx
mov ebx, dword ptr [esp + 01Ch]
push ebp
je short loc_5cad1c
dec eax
je short loc_5cad48
dec eax
jne near ptr loc_5cadb3
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 018Ch]
push ebx
push ecx
mov ecx, dword ptr [esi + 030h]
push edx
mov edx, dword ptr [esi + 028h]
push ecx
mov ecx, dword ptr [esi + edx*4 + 020h]
lea ebp, [esi + 01Ch]
push ebp
push ecx
push edi
call dword ptr [eax + 4]
mov edx, dword ptr [ebp]
mov eax, dword ptr [esi + 030h]
add esp, 01Ch
cmp edx, eax
jb near ptr loc_5cadb3
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi + 02Ch], 0
cmp dword ptr [eax], ebx
jae near ptr loc_5cadb3
loc_5cad1c:
mov edx, dword ptr [esi + 034h]
mov dword ptr [esi + 01Ch], 0
mov ecx, dword ptr [edi + 0118h]
dec ecx
mov dword ptr [esi + 030h], ecx
cmp edx, dword ptr [edi + 011Ch]
jne short loc_5cad41
push edi
call near ptr ?set_bottom_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
add esp, 4
loc_5cad41:
mov dword ptr [esi + 02Ch], 1
loc_5cad48:
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 018Ch]
push ebx
push ecx
mov ecx, dword ptr [esi + 030h]
push edx
mov edx, dword ptr [esi + 028h]
push ecx
mov ecx, dword ptr [esi + edx*4 + 020h]
lea ebp, [esi + 01Ch]
push ebp
push ecx
push edi
call dword ptr [eax + 4]
mov edx, dword ptr [ebp]
mov eax, dword ptr [esi + 030h]
add esp, 01Ch
cmp edx, eax
jb short loc_5cadb3
mov eax, dword ptr [esi + 034h]
mov ebx, 1
cmp eax, ebx
jne short loc_5cad8f
push edi
call near ptr ?set_wraparound_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
add esp, 4
loc_5cad8f:
xor dword ptr [esi + 028h], ebx
mov byte ptr [esi + 018h], 0
mov eax, dword ptr [edi + 0118h]
inc eax
mov dword ptr [ebp], eax
mov ecx, dword ptr [edi + 0118h]
add ecx, 2
mov dword ptr [esi + 030h], ecx
mov dword ptr [esi + 02Ch], 2
loc_5cadb3:
pop ebp
pop ebx
loc_5cadb5:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
