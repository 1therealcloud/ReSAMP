.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?jpeg_fill_bit_buffer@D3DX@@YGHPAUbitread_working_state@1@JHH@Z:near
public ?jpeg_huff_decode@D3DX@@YGHPAUbitread_working_state@1@JHPAUd_derived_tbl@1@H@Z
public loc_5c9bb0
public loc_5c9bb8
public loc_5c9bbc
public loc_5c9be0
public loc_5c9bfe
public loc_5c9c17
public loc_5c9c43
public loc_5c9c4b
.text segment byte public use32 'CODE'
?jpeg_huff_decode@D3DX@@YGHPAUbitread_working_state@1@JHPAUd_derived_tbl@1@H@Z:
mov eax, dword ptr [esp + 0Ch]
push ebx
mov ebx, dword ptr [esp + 018h]
cmp eax, ebx
push edi
mov edi, dword ptr [esp + 0Ch]
mov dword ptr [esp + 01Ch], ebx
jge short loc_5c9bb8
push ebx
push eax
mov eax, dword ptr [esp + 018h]
push eax
push edi
call near ptr ?jpeg_fill_bit_buffer@D3DX@@YGHPAUbitread_working_state@1@JHH@Z
add esp, 010h
test al, al
jne short loc_5c9bb0
pop edi
or eax, 0FFFFFFFFh
pop ebx
ret
loc_5c9bb0:
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [edi + 0Ch]
jmp short loc_5c9bbc
loc_5c9bb8:
mov edx, dword ptr [esp + 010h]
loc_5c9bbc:
push ebp
sub eax, ebx
push esi
mov ecx, eax
mov esi, edx
sar esi, cl
mov ecx, ebx
mov ebp, 1
shl ebp, cl
mov ecx, dword ptr [esp + 020h]
dec ebp
and esi, ebp
cmp esi, dword ptr [ecx + ebx*4]
mov ebx, dword ptr [esp + 024h]
jle short loc_5c9c17
nop
loc_5c9be0:
shl esi, 1
cmp eax, 1
jge short loc_5c9bfe
push 1
push eax
push edx
push edi
call near ptr ?jpeg_fill_bit_buffer@D3DX@@YGHPAUbitread_working_state@1@JHH@Z
add esp, 010h
test al, al
je short loc_5c9c43
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [edi + 0Ch]
loc_5c9bfe:
dec eax
mov ecx, eax
mov ebp, edx
sar ebp, cl
mov ecx, dword ptr [esp + 020h]
and ebp, 1
or esi, ebp
mov ebp, dword ptr [ecx + ebx*4 + 4]
inc ebx
cmp esi, ebp
jg short loc_5c9be0
loc_5c9c17:
cmp ebx, 010h
mov dword ptr [edi + 8], edx
mov dword ptr [edi + 0Ch], eax
jle short loc_5c9c4b
mov ecx, dword ptr [edi + 010h]
mov edx, dword ptr [ecx]
mov dword ptr [edx + 014h], 076h
mov edi, dword ptr [edi + 010h]
mov eax, dword ptr [edi]
push -1
push edi
call dword ptr [eax + 4]
add esp, 8
pop esi
pop ebp
pop edi
xor eax, eax
pop ebx
ret
loc_5c9c43:
pop esi
pop ebp
pop edi
or eax, 0FFFFFFFFh
pop ebx
ret
loc_5c9c4b:
mov edx, dword ptr [ecx + ebx*4 + 048h]
add edx, dword ptr [ecx + 08Ch]
movzx eax, byte ptr [edx + esi*1 + 011h]
pop esi
pop ebp
pop edi
pop ebx
ret
db 090h
.text ends
end
