.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?build_ycc_rgb_table@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5c8f50
.text segment byte public use32 'CODE'
?build_ycc_rgb_table@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
push ecx
push ebx
push ebp
push esi
push edi
mov edi, eax
mov eax, dword ptr [edi + 4]
mov esi, dword ptr [edi + 01A4h]
push 0400h
push 1
push edi
call dword ptr [eax]
push 0400h
mov dword ptr [esi + 8], eax
mov ecx, dword ptr [edi + 4]
push 1
push edi
call dword ptr [ecx]
push 0400h
mov dword ptr [esi + 0Ch], eax
mov edx, dword ptr [edi + 4]
push 1
push edi
call dword ptr [edx]
push 0400h
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [edi + 4]
push 1
push edi
call dword ptr [eax]
add esp, 030h
mov dword ptr [esi + 014h], eax
xor eax, eax
mov dword ptr [esp + 010h], 05B6900h
mov edi, 0FF1DAF00h
mov edx, 0FF4D0B80h
mov ecx, 02C8D00h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c8f50:
mov ebp, dword ptr [esi + 8]
mov ebx, edx
sar ebx, 010h
mov dword ptr [eax + ebp*1], ebx
mov ebp, dword ptr [esi + 0Ch]
mov ebx, edi
sar ebx, 010h
mov dword ptr [eax + ebp*1], ebx
mov ebp, dword ptr [esi + 010h]
mov ebx, dword ptr [esp + 010h]
mov dword ptr [eax + ebp*1], ebx
mov ebp, dword ptr [esi + 014h]
mov dword ptr [eax + ebp*1], ecx
sub ebx, 0B6D2h
sub ecx, 0581Ah
add edx, 0166E9h
add edi, 01C5A2h
add eax, 4
cmp ecx, 0FFD4CB1Ah
mov dword ptr [esp + 010h], ebx
jge short loc_5c8f50
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
