.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?cmyk_ycck_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z
public loc_5c34c6
public loc_5c3529
public loc_5c3530
public loc_5c35d8
public loc_5c35e6
.text segment byte public use32 'CODE'
?cmyk_ycck_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z:
sub esp, 018h
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [ecx + 0150h]
mov edx, dword ptr [esp + 02Ch]
dec edx
mov ecx, dword ptr [ecx + 01Ch]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 4], ecx
js near ptr loc_5c35e6
mov ecx, dword ptr [esp + 028h]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 030h]
shl ecx, 2
inc edx
push edi
mov dword ptr [esp + 010h], edx
loc_5c34c6:
mov edi, dword ptr [esp + 030h]
mov edx, dword ptr [edi]
mov ebx, dword ptr [esi + 8]
mov ebx, dword ptr [ecx + ebx*1]
add edi, 4
mov dword ptr [esp + 030h], edi
mov edi, dword ptr [esi]
mov ebp, dword ptr [ecx + edi*1]
mov edi, dword ptr [esi + 4]
mov edi, dword ptr [ecx + edi*1]
mov dword ptr [esp + 018h], ebx
mov ebx, dword ptr [esi + 0Ch]
mov ebx, dword ptr [ecx + ebx*1]
mov dword ptr [esp + 03Ch], ebx
mov ebx, dword ptr [esp + 014h]
add ecx, 4
test ebx, ebx
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 024h], ecx
jbe near ptr loc_5c35d8
mov ecx, dword ptr [esp + 03Ch]
sub ecx, ebp
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esp + 018h]
sub edi, ebp
sub ecx, ebp
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 03Ch], ebx
jmp short loc_5c3530
loc_5c3529:
mov edx, dword ptr [esp + 02Ch]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c3530:
movzx esi, byte ptr [edx]
movzx edi, byte ptr [edx + 1]
movzx ebx, byte ptr [edx + 2]
mov dl, byte ptr [edx + 3]
mov ecx, 0FFh
sub ecx, esi
mov esi, 0FFh
sub esi, edi
mov edi, 0FFh
sub edi, ebx
mov ebx, dword ptr [esp + 01Ch]
mov byte ptr [ebx + ebp*1], dl
mov edx, dword ptr [esp + 02Ch]
mov ebx, dword ptr [eax + esi*4 + 0400h]
add edx, 4
mov dword ptr [esp + 02Ch], edx
mov edx, dword ptr [eax + edi*4 + 0800h]
add edx, ebx
add edx, dword ptr [eax + ecx*4]
sar edx, 010h
mov byte ptr [ebp], dl
mov edx, dword ptr [eax + edi*4 + 01400h]
add edx, dword ptr [eax + esi*4 + 01000h]
add edx, dword ptr [eax + ecx*4 + 0C00h]
mov ebx, dword ptr [esp + 020h]
sar edx, 010h
mov byte ptr [ebx + ebp*1], dl
mov edx, dword ptr [eax + edi*4 + 01C00h]
mov edi, dword ptr [eax + ecx*4 + 01400h]
mov ebx, dword ptr [eax + esi*4 + 01800h]
mov ecx, dword ptr [esp + 018h]
add edx, ebx
add edx, edi
sar edx, 010h
mov byte ptr [ecx + ebp*1], dl
mov ecx, dword ptr [esp + 03Ch]
inc ebp
dec ecx
mov dword ptr [esp + 03Ch], ecx
jne near ptr loc_5c3529
mov esi, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 024h]
loc_5c35d8:
dec dword ptr [esp + 010h]
jne near ptr loc_5c34c6
pop edi
pop esi
pop ebp
pop ebx
loc_5c35e6:
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
