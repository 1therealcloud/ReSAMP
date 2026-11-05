.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_add_quant_table@D3DX@@YGXPAUjpeg_compress_struct@1@HPBIHH@Z:near
extern unk_86b350:byte
extern unk_86b450:byte
public ?jpeg_set_quality@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z
public loc_5c6fbc
public loc_5c6fc6
public loc_5c6fcf
public loc_5c6ffc
.text segment byte public use32 'CODE'
?jpeg_set_quality@D3DX@@YGXPAUjpeg_compress_struct@1@HH@Z:
mov ecx, dword ptr [esp + 8]
test ecx, ecx
push ebx
push esi
push edi
jg short loc_5c6fbc
mov eax, 01388h
cdq
mov ecx, 1
idiv ecx
mov esi, eax
jmp short loc_5c6fcf
loc_5c6fbc:
cmp ecx, 064h
jle short loc_5c6ffc
mov ecx, 064h
loc_5c6fc6:
mov esi, 064h
sub esi, ecx
shl esi, 1
loc_5c6fcf:
mov edi, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 010h]
push edi
push esi
push offset unk_86b450
push 0
push ebx
call near ptr ?jpeg_add_quant_table@D3DX@@YGXPAUjpeg_compress_struct@1@HPBIHH@Z
push edi
push esi
push offset unk_86b350
push 1
push ebx
call near ptr ?jpeg_add_quant_table@D3DX@@YGXPAUjpeg_compress_struct@1@HPBIHH@Z
add esp, 028h
pop edi
pop esi
pop ebx
ret
loc_5c6ffc:
cmp ecx, 032h
jge short loc_5c6fc6
mov eax, 01388h
cdq
idiv ecx
mov esi, eax
jmp short loc_5c6fcf
db 090h,090h,090h
.text ends
end
