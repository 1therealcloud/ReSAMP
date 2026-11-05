.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?bgr_gray_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z
public loc_5c3412
public loc_5c3440
public loc_5c347a
public loc_5c3483
.text segment byte public use32 'CODE'
?bgr_gray_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z:
sub esp, 8
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 0150h]
mov edx, dword ptr [eax + 01Ch]
mov eax, dword ptr [esp + 01Ch]
dec eax
push esi
mov esi, dword ptr [ecx + 8]
mov dword ptr [esp + 4], edx
js near ptr loc_5c3483
push ebx
push ebp
push edi
mov edi, dword ptr [esp + 028h]
shl edi, 2
inc eax
mov dword ptr [esp + 01Ch], eax
loc_5c3412:
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [ecx]
add ecx, 4
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [esp + 024h]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [edi + ecx*1]
mov dword ptr [esp + 02Ch], ecx
add edi, 4
xor ecx, ecx
test edx, edx
mov dword ptr [esp + 014h], edi
jbe short loc_5c347a
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5c3440:
movzx ebp, byte ptr [eax + 1]
movzx edx, byte ptr [eax + 2]
movzx edi, byte ptr [eax]
mov edx, dword ptr [esi + edx*4 + 0800h]
mov ebx, dword ptr [esi + ebp*4 + 0400h]
mov ebp, dword ptr [esi + edi*4]
mov edi, dword ptr [esp + 02Ch]
add edx, ebx
add edx, ebp
sar edx, 010h
add eax, 4
mov byte ptr [ecx + edi*1], dl
mov edx, dword ptr [esp + 010h]
inc ecx
cmp ecx, edx
jb short loc_5c3440
mov edi, dword ptr [esp + 014h]
loc_5c347a:
dec dword ptr [esp + 01Ch]
jne short loc_5c3412
pop edi
pop ebp
pop ebx
loc_5c3483:
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
