.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_alloc_quant_table@D3DX@@YGPAUJQUANT_TBL@1@PAUjpeg_common_struct@1@@Z:near
public ?jpeg_add_quant_table@D3DX@@YGXPAUjpeg_compress_struct@1@HPBIHH@Z
public loc_5c6c1a
public loc_5c6c27
public loc_5c6c40
public loc_5c6c55
public loc_5c6c61
public loc_5c6c88
public loc_5c6c95
public loc_5c6caa
public loc_5c6cda
public loc_5c6ce7
public loc_5c6cfc
public loc_5c6d2b
public loc_5c6d38
public loc_5c6d4d
public loc_5c6d7d
public loc_5c6d8a
public loc_5c6d9f
public loc_5c6dce
public loc_5c6ddb
public loc_5c6df0
public loc_5c6e20
public loc_5c6e2d
public loc_5c6e42
public loc_5c6e72
public loc_5c6e7f
public loc_5c6e94
public loc_5c6ec4
public loc_5c6ed1
public loc_5c6ee6
.text segment byte public use32 'CODE'
?jpeg_add_quant_table@D3DX@@YGXPAUjpeg_compress_struct@1@HPBIHH@Z:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
cmp dword ptr [ebp + 014h], 064h
push esi
push edi
je short loc_5c6c1a
mov eax, dword ptr [ebp]
mov dword ptr [eax + 014h], 014h
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ebp + 014h]
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [ebp]
push ebp
call dword ptr [eax]
add esp, 4
loc_5c6c1a:
mov ebx, dword ptr [esp + 018h]
test ebx, ebx
jl short loc_5c6c27
cmp ebx, 4
jl short loc_5c6c40
loc_5c6c27:
mov ecx, dword ptr [ebp]
mov dword ptr [ecx + 014h], 01Fh
mov edx, dword ptr [ebp]
mov dword ptr [edx + 018h], ebx
mov eax, dword ptr [ebp]
push ebp
call dword ptr [eax]
add esp, 4
loc_5c6c40:
mov eax, dword ptr [ebp + ebx*4 + 048h]
test eax, eax
jne short loc_5c6c55
push ebp
call near ptr ?jpeg_alloc_quant_table@D3DX@@YGPAUJQUANT_TBL@1@PAUjpeg_common_struct@1@@Z
add esp, 4
mov dword ptr [ebp + ebx*4 + 048h], eax
loc_5c6c55:
mov edi, dword ptr [esp + 01Ch]
mov esi, 6
add edi, 8
loc_5c6c61:
mov ecx, dword ptr [edi - 8]
imul ecx, dword ptr [esp + 020h]
add ecx, 032h
mov eax, 051EB851Fh
imul ecx
sar edx, 5
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
test edx, edx
jg short loc_5c6c88
mov edx, 1
jmp short loc_5c6c95
loc_5c6c88:
cmp edx, 07FFFh
jle short loc_5c6c95
mov edx, 07FFFh
loc_5c6c95:
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5c6caa
cmp edx, 0FFh
jle short loc_5c6caa
mov edx, 0FFh
loc_5c6caa:
mov eax, dword ptr [ebp + ebx*4 + 048h]
mov word ptr [esi + eax*1 - 6], dx
mov ecx, dword ptr [edi - 4]
imul ecx, dword ptr [esp + 020h]
add ecx, 032h
mov eax, 051EB851Fh
imul ecx
sar edx, 5
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
test edx, edx
jg short loc_5c6cda
mov edx, 1
jmp short loc_5c6ce7
loc_5c6cda:
cmp edx, 07FFFh
jle short loc_5c6ce7
mov edx, 07FFFh
loc_5c6ce7:
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5c6cfc
cmp edx, 0FFh
jle short loc_5c6cfc
mov edx, 0FFh
loc_5c6cfc:
mov eax, dword ptr [ebp + ebx*4 + 048h]
mov word ptr [eax + esi*1 - 4], dx
mov ecx, dword ptr [edi]
imul ecx, dword ptr [esp + 020h]
add ecx, 032h
mov eax, 051EB851Fh
imul ecx
sar edx, 5
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
test edx, edx
jg short loc_5c6d2b
mov edx, 1
jmp short loc_5c6d38
loc_5c6d2b:
cmp edx, 07FFFh
jle short loc_5c6d38
mov edx, 07FFFh
loc_5c6d38:
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5c6d4d
cmp edx, 0FFh
jle short loc_5c6d4d
mov edx, 0FFh
loc_5c6d4d:
mov eax, dword ptr [ebp + ebx*4 + 048h]
mov word ptr [eax + esi*1 - 2], dx
mov ecx, dword ptr [edi + 4]
imul ecx, dword ptr [esp + 020h]
add ecx, 032h
mov eax, 051EB851Fh
imul ecx
sar edx, 5
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
test edx, edx
jg short loc_5c6d7d
mov edx, 1
jmp short loc_5c6d8a
loc_5c6d7d:
cmp edx, 07FFFh
jle short loc_5c6d8a
mov edx, 07FFFh
loc_5c6d8a:
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5c6d9f
cmp edx, 0FFh
jle short loc_5c6d9f
mov edx, 0FFh
loc_5c6d9f:
mov eax, dword ptr [ebp + ebx*4 + 048h]
mov word ptr [esi + eax*1], dx
mov ecx, dword ptr [edi + 8]
imul ecx, dword ptr [esp + 020h]
add ecx, 032h
mov eax, 051EB851Fh
imul ecx
sar edx, 5
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
test edx, edx
jg short loc_5c6dce
mov edx, 1
jmp short loc_5c6ddb
loc_5c6dce:
cmp edx, 07FFFh
jle short loc_5c6ddb
mov edx, 07FFFh
loc_5c6ddb:
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5c6df0
cmp edx, 0FFh
jle short loc_5c6df0
mov edx, 0FFh
loc_5c6df0:
mov eax, dword ptr [ebp + ebx*4 + 048h]
mov word ptr [eax + esi*1 + 2], dx
mov ecx, dword ptr [edi + 0Ch]
imul ecx, dword ptr [esp + 020h]
add ecx, 032h
mov eax, 051EB851Fh
imul ecx
sar edx, 5
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
test edx, edx
jg short loc_5c6e20
mov edx, 1
jmp short loc_5c6e2d
loc_5c6e20:
cmp edx, 07FFFh
jle short loc_5c6e2d
mov edx, 07FFFh
loc_5c6e2d:
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5c6e42
cmp edx, 0FFh
jle short loc_5c6e42
mov edx, 0FFh
loc_5c6e42:
mov eax, dword ptr [ebp + ebx*4 + 048h]
mov word ptr [eax + esi*1 + 4], dx
mov ecx, dword ptr [edi + 010h]
imul ecx, dword ptr [esp + 020h]
add ecx, 032h
mov eax, 051EB851Fh
imul ecx
sar edx, 5
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
test edx, edx
jg short loc_5c6e72
mov edx, 1
jmp short loc_5c6e7f
loc_5c6e72:
cmp edx, 07FFFh
jle short loc_5c6e7f
mov edx, 07FFFh
loc_5c6e7f:
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5c6e94
cmp edx, 0FFh
jle short loc_5c6e94
mov edx, 0FFh
loc_5c6e94:
mov eax, dword ptr [ebp + ebx*4 + 048h]
mov word ptr [eax + esi*1 + 6], dx
mov ecx, dword ptr [edi + 014h]
imul ecx, dword ptr [esp + 020h]
add ecx, 032h
mov eax, 051EB851Fh
imul ecx
sar edx, 5
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
test edx, edx
jg short loc_5c6ec4
mov edx, 1
jmp short loc_5c6ed1
loc_5c6ec4:
cmp edx, 07FFFh
jle short loc_5c6ed1
mov edx, 07FFFh
loc_5c6ed1:
mov al, byte ptr [esp + 024h]
test al, al
je short loc_5c6ee6
cmp edx, 0FFh
jle short loc_5c6ee6
mov edx, 0FFh
loc_5c6ee6:
mov eax, dword ptr [ebp + ebx*4 + 048h]
mov word ptr [eax + esi*1 + 8], dx
add esi, 010h
add edi, 020h
cmp esi, 086h
jl near ptr loc_5c6c61
mov ecx, dword ptr [ebp + ebx*4 + 048h]
pop edi
pop esi
pop ebp
mov byte ptr [ecx + 080h], 0
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
