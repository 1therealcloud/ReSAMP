.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_fill_bit_buffer@D3DX@@YGHPAUbitread_working_state@1@JHH@Z:near
extern ?jpeg_huff_decode@D3DX@@YGHPAUbitread_working_state@1@JHPAUd_derived_tbl@1@H@Z:near
extern ?process_restart@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z:near
extern unk_86b748:byte
extern unk_86b788:byte
extern unk_86b818:byte
public ?decode_mcu@D3DX@@YGHPAUjpeg_decompress_struct@1@PAPAY0EA@F@Z
public loc_5c9d13
public loc_5c9d81
public loc_5c9d85
public loc_5c9dcf
public loc_5c9df3
public loc_5c9df8
public loc_5c9e1b
public loc_5c9e43
public loc_5c9e71
public loc_5c9e73
public loc_5c9e98
public loc_5c9eb0
public loc_5c9ee2
public loc_5c9f06
public loc_5c9f0b
public loc_5c9f2e
public loc_5c9f5e
public loc_5c9f88
public loc_5c9f8a
public loc_5c9f9f
public loc_5c9faa
public loc_5c9fb9
public loc_5c9fc0
public loc_5c9ff2
public loc_5ca016
public loc_5ca01b
public loc_5ca03e
public loc_5ca06e
public loc_5ca072
public loc_5ca079
public loc_5ca083
public loc_5ca0bb
public loc_5ca0f0
public loc_5ca101
.text segment byte public use32 'CODE'
?decode_mcu@D3DX@@YGHPAUjpeg_decompress_struct@1@PAPAY0EA@F@Z:
sub esp, 03Ch
push esi
mov esi, dword ptr [esp + 044h]
mov eax, dword ptr [esi + 0FCh]
test eax, eax
push edi
mov edi, dword ptr [esi + 0198h]
mov dword ptr [esp + 018h], edi
je short loc_5c9d13
mov eax, dword ptr [edi + 024h]
test eax, eax
jne short loc_5c9d13
call near ptr ?process_restart@D3DX@@YGHPAUjpeg_decompress_struct@1@@Z
test al, al
jne short loc_5c9d13
pop edi
pop esi
add esp, 03Ch
ret
loc_5c9d13:
mov al, byte ptr [edi + 8]
test al, al
push ebx
push ebp
jne near ptr loc_5ca0f0
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [edi + 010h]
mov dword ptr [esp + 038h], ecx
lea ecx, [edi + 014h]
mov ebx, dword ptr [ecx]
mov dword ptr [esp + 028h], ebx
mov ebx, dword ptr [ecx + 4]
mov dword ptr [esp + 02Ch], ebx
mov ebx, dword ptr [ecx + 8]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [esi + 0140h]
test ecx, ecx
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [edi + 0Ch]
mov dword ptr [esp + 048h], esi
mov dword ptr [esp + 030h], ebx
mov dword ptr [esp + 010h], 0
jle near ptr loc_5ca0bb
add esi, 0144h
lea ecx, [edi + 070h]
mov dword ptr [esp + 01Ch], esi
mov dword ptr [esp + 018h], ecx
jmp short loc_5c9d85
loc_5c9d81:
mov ecx, dword ptr [esp + 018h]
loc_5c9d85:
cmp eax, 8
mov esi, dword ptr [esp + 054h]
mov edi, dword ptr [esp + 010h]
mov esi, dword ptr [esi + edi*4]
mov ebp, dword ptr [ecx]
mov ebx, dword ptr [ecx - 028h]
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 014h], ebp
jge short loc_5c9dcf
push 0
push eax
push edx
lea edx, [esp + 044h]
push edx
call near ptr ?jpeg_fill_bit_buffer@D3DX@@YGHPAUbitread_working_state@1@JHH@Z
add esp, 010h
test al, al
je near ptr loc_5ca101
mov eax, dword ptr [esp + 044h]
cmp eax, 8
mov edx, dword ptr [esp + 040h]
jge short loc_5c9dcf
mov ecx, 1
jmp short loc_5c9df8
loc_5c9dcf:
lea ecx, [eax - 8]
mov edi, edx
sar edi, cl
and edi, 0FFh
mov ecx, dword ptr [ebx + edi*4 + 090h]
test ecx, ecx
je short loc_5c9df3
movzx edi, byte ptr [edi + ebx*1 + 0490h]
sub eax, ecx
jmp short loc_5c9e1b
loc_5c9df3:
mov ecx, 9
loc_5c9df8:
push ecx
push ebx
push eax
push edx
lea eax, [esp + 048h]
push eax
call near ptr ?jpeg_huff_decode@D3DX@@YGHPAUbitread_working_state@1@JHPAUd_derived_tbl@1@H@Z
mov edi, eax
add esp, 014h
test edi, edi
jl near ptr loc_5ca101
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 044h]
loc_5c9e1b:
test edi, edi
je short loc_5c9e73
cmp eax, edi
jge short loc_5c9e43
push edi
push eax
push edx
lea ecx, [esp + 044h]
push ecx
call near ptr ?jpeg_fill_bit_buffer@D3DX@@YGHPAUbitread_working_state@1@JHH@Z
add esp, 010h
test al, al
je near ptr loc_5ca101
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 044h]
loc_5c9e43:
sub eax, edi
mov ecx, edi
mov ebx, 1
shl ebx, cl
mov ecx, eax
mov ebp, edx
sar ebp, cl
mov ecx, dword ptr [edi*4 + unk_86b748]
dec ebx
and ebx, ebp
cmp ebx, ecx
mov ebp, dword ptr [esp + 014h]
jge short loc_5c9e71
mov edi, dword ptr [edi*4 + unk_86b788]
add edi, ebx
jmp short loc_5c9e73
loc_5c9e71:
mov edi, ebx
loc_5c9e73:
mov ebx, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 010h]
cmp byte ptr [ecx + ebx*1 + 098h], 0
je short loc_5c9e98
mov ecx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [ecx]
add dword ptr [esp + ecx*4 + 028h], edi
lea ecx, [esp + ecx*4 + 028h]
mov ecx, dword ptr [ecx]
mov word ptr [esi], cx
loc_5c9e98:
mov ecx, dword ptr [esp + 010h]
cmp byte ptr [ecx + ebx*1 + 0A2h], 0
je near ptr loc_5c9fb9
mov esi, 1
nop
loc_5c9eb0:
cmp eax, 8
jge short loc_5c9ee2
push 0
push eax
push edx
lea edx, [esp + 044h]
push edx
call near ptr ?jpeg_fill_bit_buffer@D3DX@@YGHPAUbitread_working_state@1@JHH@Z
add esp, 010h
test al, al
je near ptr loc_5ca101
mov eax, dword ptr [esp + 044h]
cmp eax, 8
mov edx, dword ptr [esp + 040h]
jge short loc_5c9ee2
mov ecx, 1
jmp short loc_5c9f0b
loc_5c9ee2:
lea ecx, [eax - 8]
mov edi, edx
sar edi, cl
and edi, 0FFh
mov ecx, dword ptr [ebp + edi*4 + 090h]
test ecx, ecx
je short loc_5c9f06
movzx edi, byte ptr [edi + ebp*1 + 0490h]
sub eax, ecx
jmp short loc_5c9f2e
loc_5c9f06:
mov ecx, 9
loc_5c9f0b:
push ecx
push ebp
push eax
push edx
lea eax, [esp + 048h]
push eax
call near ptr ?jpeg_huff_decode@D3DX@@YGHPAUbitread_working_state@1@JHPAUd_derived_tbl@1@H@Z
mov edi, eax
add esp, 014h
test edi, edi
jl near ptr loc_5ca101
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 044h]
loc_5c9f2e:
mov ecx, edi
sar ecx, 4
and edi, 0Fh
je short loc_5c9f9f
add esi, ecx
cmp eax, edi
jge short loc_5c9f5e
push edi
push eax
push edx
lea ecx, [esp + 044h]
push ecx
call near ptr ?jpeg_fill_bit_buffer@D3DX@@YGHPAUbitread_working_state@1@JHH@Z
add esp, 010h
test al, al
je near ptr loc_5ca101
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 044h]
loc_5c9f5e:
sub eax, edi
mov ecx, edi
mov ebx, 1
shl ebx, cl
mov ecx, eax
mov ebp, edx
sar ebp, cl
mov ecx, dword ptr [edi*4 + unk_86b748]
dec ebx
and ebx, ebp
cmp ebx, ecx
jge short loc_5c9f88
mov edi, dword ptr [edi*4 + unk_86b788]
add edi, ebx
jmp short loc_5c9f8a
loc_5c9f88:
mov edi, ebx
loc_5c9f8a:
mov ecx, dword ptr [esi*4 + unk_86b818]
mov ebx, dword ptr [esp + 024h]
mov ebp, dword ptr [esp + 014h]
mov word ptr [ebx + ecx*2], di
jmp short loc_5c9faa
loc_5c9f9f:
cmp ecx, 0Fh
jne near ptr loc_5ca083
add esi, ecx
loc_5c9faa:
inc esi
cmp esi, 040h
jl near ptr loc_5c9eb0
jmp near ptr loc_5ca083
loc_5c9fb9:
mov ebx, 1
mov edi, edi
loc_5c9fc0:
cmp eax, 8
jge short loc_5c9ff2
push 0
push eax
push edx
lea edx, [esp + 044h]
push edx
call near ptr ?jpeg_fill_bit_buffer@D3DX@@YGHPAUbitread_working_state@1@JHH@Z
add esp, 010h
test al, al
je near ptr loc_5ca101
mov eax, dword ptr [esp + 044h]
cmp eax, 8
mov edx, dword ptr [esp + 040h]
jge short loc_5c9ff2
mov ecx, 1
jmp short loc_5ca01b
loc_5c9ff2:
lea ecx, [eax - 8]
mov edi, edx
sar edi, cl
and edi, 0FFh
mov ecx, dword ptr [ebp + edi*4 + 090h]
test ecx, ecx
je short loc_5ca016
movzx edi, byte ptr [edi + ebp*1 + 0490h]
sub eax, ecx
jmp short loc_5ca03e
loc_5ca016:
mov ecx, 9
loc_5ca01b:
push ecx
push ebp
push eax
push edx
lea eax, [esp + 048h]
push eax
call near ptr ?jpeg_huff_decode@D3DX@@YGHPAUbitread_working_state@1@JHPAUd_derived_tbl@1@H@Z
mov edi, eax
add esp, 014h
test edi, edi
jl near ptr loc_5ca101
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 044h]
loc_5ca03e:
mov ecx, edi
sar ecx, 4
and edi, 0Fh
je short loc_5ca072
add ebx, ecx
cmp eax, edi
jge short loc_5ca06e
push edi
push eax
push edx
lea ecx, [esp + 044h]
push ecx
call near ptr ?jpeg_fill_bit_buffer@D3DX@@YGHPAUbitread_working_state@1@JHH@Z
add esp, 010h
test al, al
je near ptr loc_5ca101
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 044h]
loc_5ca06e:
sub eax, edi
jmp short loc_5ca079
loc_5ca072:
cmp ecx, 0Fh
jne short loc_5ca083
add ebx, ecx
loc_5ca079:
inc ebx
cmp ebx, 040h
jl near ptr loc_5c9fc0
loc_5ca083:
mov ebp, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 010h]
mov esi, 4
add ebp, esi
add ebx, esi
mov esi, dword ptr [esp + 050h]
mov edi, dword ptr [esi + 0140h]
inc ecx
cmp ecx, edi
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 018h], ebp
mov dword ptr [esp + 01Ch], ebx
jl near ptr loc_5c9d81
mov edi, dword ptr [esp + 020h]
loc_5ca0bb:
mov ecx, dword ptr [esi + 018h]
mov ebx, dword ptr [esp + 038h]
mov dword ptr [ecx], ebx
mov ecx, dword ptr [esi + 018h]
mov esi, dword ptr [esp + 03Ch]
mov dword ptr [ecx + 4], esi
mov ecx, dword ptr [esp + 030h]
mov dword ptr [edi + 0Ch], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [edi + 014h], edx
mov edx, dword ptr [esp + 034h]
mov dword ptr [edi + 010h], eax
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [edi + 018h], eax
mov dword ptr [edi + 01Ch], ecx
mov dword ptr [edi + 020h], edx
loc_5ca0f0:
mov eax, dword ptr [edi + 024h]
pop ebp
dec eax
pop ebx
mov dword ptr [edi + 024h], eax
pop edi
mov al, 1
pop esi
add esp, 03Ch
ret
loc_5ca101:
pop ebp
pop ebx
pop edi
xor al, al
pop esi
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
