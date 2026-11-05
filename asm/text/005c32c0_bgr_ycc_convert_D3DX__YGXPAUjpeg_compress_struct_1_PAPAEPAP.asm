.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?bgr_ycc_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z
public loc_5c32f6
public loc_5c3340
public loc_5c33c4
public loc_5c33d2
.text segment byte public use32 'CODE'
?bgr_ycc_convert@D3DX@@YGXPAUjpeg_compress_struct@1@PAPAEPAPAPAEIH@Z:
sub esp, 014h
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [ecx + 0150h]
mov ecx, dword ptr [ecx + 01Ch]
mov eax, dword ptr [eax + 8]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
mov ecx, dword ptr [esp + 028h]
dec ecx
js near ptr loc_5c33d2
mov edx, dword ptr [esp + 024h]
push ebx
push ebp
push esi
shl edx, 2
inc ecx
push edi
mov edi, dword ptr [esp + 030h]
mov dword ptr [esp + 038h], ecx
loc_5c32f6:
mov ecx, dword ptr [esp + 02Ch]
mov esi, dword ptr [ecx]
mov ebp, dword ptr [edi + 8]
mov ebp, dword ptr [edx + ebp*1]
add ecx, 4
mov dword ptr [esp + 02Ch], ecx
mov ecx, dword ptr [edi]
mov ebx, dword ptr [edx + ecx*1]
mov ecx, dword ptr [edi + 4]
mov ecx, dword ptr [edx + ecx*1]
mov dword ptr [esp + 028h], ebp
mov ebp, dword ptr [esp + 010h]
add edx, 4
test ebp, ebp
mov dword ptr [esp + 020h], edx
jbe near ptr loc_5c33c4
mov edx, dword ptr [esp + 028h]
sub ebx, ecx
sub edx, ecx
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 028h], ebp
nop
loc_5c3340:
movzx ebp, byte ptr [esi + 1]
movzx edx, byte ptr [esi + 2]
movzx edi, byte ptr [esi]
mov ebx, dword ptr [eax + ebp*4 + 0400h]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [eax + edx*4 + 0800h]
add edx, ebx
add edx, dword ptr [eax + edi*4]
mov ebx, dword ptr [esp + 014h]
sar edx, 010h
mov byte ptr [ebx + ecx*1], dl
mov edx, dword ptr [esp + 018h]
mov ebx, dword ptr [eax + edx*4 + 01400h]
add ebx, dword ptr [eax + ebp*4 + 01000h]
add esi, 4
add ebx, dword ptr [eax + edi*4 + 0C00h]
sar ebx, 010h
mov byte ptr [ecx], bl
mov edx, dword ptr [eax + edx*4 + 01C00h]
mov ebx, dword ptr [eax + ebp*4 + 01800h]
mov ebp, dword ptr [eax + edi*4 + 01400h]
mov edi, dword ptr [esp + 01Ch]
add edx, ebx
add edx, ebp
sar edx, 010h
mov byte ptr [edi + ecx*1], dl
mov edx, dword ptr [esp + 028h]
inc ecx
dec edx
mov dword ptr [esp + 028h], edx
jne short loc_5c3340
mov edi, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 020h]
loc_5c33c4:
dec dword ptr [esp + 038h]
jne near ptr loc_5c32f6
pop edi
pop esi
pop ebp
pop ebx
loc_5c33d2:
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
