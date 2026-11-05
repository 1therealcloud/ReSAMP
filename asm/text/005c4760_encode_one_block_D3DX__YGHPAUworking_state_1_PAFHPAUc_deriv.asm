.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z:near
extern unk_86b81c:byte
extern unk_86b918:byte
public ?encode_one_block@D3DX@@YGHPAUworking_state@1@PAFHPAUc_derived_tbl@1@2@Z
public loc_5c477c
public loc_5c4782
public loc_5c47a5
public loc_5c47d9
public loc_5c47e4
public loc_5c47f8
public loc_5c4800
public loc_5c482a
public loc_5c483d
public loc_5c4848
public loc_5c486b
public loc_5c48a5
public loc_5c48d5
public loc_5c48dc
.text segment byte public use32 'CODE'
?encode_one_block@D3DX@@YGHPAUworking_state@1@PAFHPAUc_derived_tbl@1@2@Z:
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
mov esi, eax
mov eax, dword ptr [esp + 010h]
push edi
movsx edi, word ptr [eax]
sub edi, dword ptr [esp + 018h]
mov eax, edi
jns short loc_5c477c
neg eax
dec edi
loc_5c477c:
xor ebx, ebx
test eax, eax
je short loc_5c47a5
loc_5c4782:
sar eax, 1
inc ebx
test eax, eax
jne short loc_5c4782
cmp ebx, 0Bh
jle short loc_5c47a5
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [ecx]
mov dword ptr [edx + 014h], 6
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx]
add esp, 4
loc_5c47a5:
mov edx, dword ptr [ebp + ebx*4]
movzx eax, byte ptr [ebx + ebp*1 + 0400h]
push edx
call near ptr ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z
add esp, 4
test al, al
je near ptr loc_5c48d5
test ebx, ebx
je short loc_5c47d9
push edi
mov eax, ebx
call near ptr ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z
add esp, 4
test al, al
je near ptr loc_5c48d5
loc_5c47d9:
mov eax, offset unk_86b81c
xor ebx, ebx
mov dword ptr [esp + 018h], eax
loc_5c47e4:
mov ecx, dword ptr [eax]
mov edx, dword ptr [esp + 014h]
movsx edi, word ptr [edx + ecx*2]
test edi, edi
jne short loc_5c47f8
inc ebx
jmp near ptr loc_5c48a5
loc_5c47f8:
cmp ebx, 0Fh
jle short loc_5c482a
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c4800:
mov ecx, dword ptr [esp + 020h]
movzx eax, byte ptr [ecx + 04F0h]
mov ecx, dword ptr [ecx + 03C0h]
push ecx
call near ptr ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z
add esp, 4
test al, al
je near ptr loc_5c48d5
sub ebx, 010h
cmp ebx, 0Fh
jg short loc_5c4800
loc_5c482a:
test edi, edi
mov dword ptr [esp + 01Ch], edi
jge short loc_5c483d
mov eax, dword ptr [esp + 01Ch]
neg edi
dec eax
mov dword ptr [esp + 01Ch], eax
loc_5c483d:
sar edi, 1
test edi, edi
mov ebp, 1
je short loc_5c486b
loc_5c4848:
sar edi, 1
inc ebp
test edi, edi
jne short loc_5c4848
cmp ebp, 0Ah
jle short loc_5c486b
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr [edx]
mov dword ptr [eax + 014h], 6
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx]
add esp, 4
loc_5c486b:
mov ecx, dword ptr [esp + 020h]
shl ebx, 4
add ebx, ebp
mov edx, dword ptr [ecx + ebx*4]
movzx eax, byte ptr [ebx + ecx*1 + 0400h]
push edx
call near ptr ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z
add esp, 4
test al, al
je short loc_5c48d5
mov eax, dword ptr [esp + 01Ch]
push eax
mov eax, ebp
call near ptr ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z
add esp, 4
test al, al
je short loc_5c48d5
mov eax, dword ptr [esp + 018h]
xor ebx, ebx
loc_5c48a5:
add eax, 4
cmp eax, offset unk_86b918
mov dword ptr [esp + 018h], eax
jl near ptr loc_5c47e4
test ebx, ebx
jle short loc_5c48dc
mov ecx, dword ptr [esp + 020h]
movzx eax, byte ptr [ecx + 0400h]
mov ecx, dword ptr [ecx]
push ecx
call near ptr ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z
add esp, 4
test al, al
jne short loc_5c48dc
loc_5c48d5:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
loc_5c48dc:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
