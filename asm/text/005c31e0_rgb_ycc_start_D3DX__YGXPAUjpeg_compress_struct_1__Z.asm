.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?rgb_ycc_start@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c3230
.text segment byte public use32 'CODE'
?rgb_ycc_start@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
sub esp, 8
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 4]
push ebx
push ebp
push esi
mov esi, dword ptr [eax + 0150h]
push edi
push 02000h
push 1
push eax
call dword ptr [ecx]
xor edx, edx
mov dword ptr [esi + 8], eax
add esp, 0Ch
xor ebx, ebx
xor edi, edi
xor esi, esi
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 01Ch], 0807FFFh
mov ecx, 08000h
add eax, 0800h
jmp short loc_5c3230
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_5c3230:
mov ebp, dword ptr [esp + 01Ch]
mov dword ptr [eax + 0C00h], ebp
mov ebp, dword ptr [esp + 010h]
mov dword ptr [eax + 01000h], ebp
mov ebp, dword ptr [esp + 014h]
mov dword ptr [eax + 01400h], ebp
add dword ptr [esp + 01Ch], 08000h
sub dword ptr [esp + 010h], 06B2Fh
mov ebp, dword ptr [esp + 014h]
mov dword ptr [eax], ecx
mov dword ptr [eax - 0800h], edx
mov dword ptr [eax - 0400h], esi
mov dword ptr [eax + 0400h], edi
mov dword ptr [eax + 0800h], ebx
add ecx, 01D2Fh
sub ebp, 014D1h
add edx, 04C8Bh
add eax, 4
add esi, 09646h
sub edi, 02B33h
sub ebx, 054CDh
cmp ecx, 01D91D1h
mov dword ptr [esp + 014h], ebp
jle short loc_5c3230
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
