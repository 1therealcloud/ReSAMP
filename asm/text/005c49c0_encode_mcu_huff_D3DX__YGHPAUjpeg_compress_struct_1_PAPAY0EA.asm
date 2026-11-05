.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_restart@D3DX@@YGHPAUworking_state@1@H@Z:near
extern ?encode_one_block@D3DX@@YGHPAUworking_state@1@PAFHPAUc_derived_tbl@1@2@Z:near
public ?encode_mcu_huff@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAY0EA@F@Z
public loc_5c4a1c
public loc_5c4a32
public loc_5c4a90
public loc_5c4acf
public loc_5c4ad2
public loc_5c4adc
.text segment byte public use32 'CODE'
?encode_mcu_huff@D3DX@@YGHPAUjpeg_compress_struct@1@PAPAY0EA@F@Z:
sub esp, 024h
push ebx
mov ebx, dword ptr [esp + 02Ch]
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [ebx + 0BCh]
test eax, eax
push ebp
mov ebp, dword ptr [ebx + 015Ch]
push esi
push edi
mov dword ptr [esp + 010h], ecx
lea esi, [ebp + 0Ch]
mov ecx, 6
lea edi, [esp + 018h]
mov dword ptr [esp + 014h], edx
rep movsd
mov dword ptr [esp + 030h], ebx
je short loc_5c4a1c
mov eax, dword ptr [ebp + 024h]
test eax, eax
jne short loc_5c4a1c
mov eax, dword ptr [ebp + 028h]
push eax
lea eax, [esp + 014h]
call near ptr ?emit_restart@D3DX@@YGHPAUworking_state@1@H@Z
add esp, 4
test al, al
je near ptr loc_5c4adc
loc_5c4a1c:
mov eax, dword ptr [ebx + 0100h]
xor esi, esi
test eax, eax
jle short loc_5c4a90
lea ecx, [ebx + 0104h]
mov dword ptr [esp + 038h], ecx
loc_5c4a32:
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [edx]
mov ecx, dword ptr [ebx + eax*4 + 0E8h]
lea edi, [esp + eax*4 + 020h]
mov eax, dword ptr [ecx + 018h]
mov edx, dword ptr [ebp + eax*4 + 03Ch]
mov eax, dword ptr [ecx + 014h]
mov ecx, dword ptr [ebp + eax*4 + 02Ch]
mov eax, dword ptr [esp + 03Ch]
push edx
mov edx, dword ptr [edi]
push ecx
mov ecx, dword ptr [eax + esi*4]
push edx
push ecx
lea eax, [esp + 020h]
call near ptr ?encode_one_block@D3DX@@YGHPAUworking_state@1@PAFHPAUc_derived_tbl@1@2@Z
add esp, 010h
test al, al
je short loc_5c4adc
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr [edx + esi*4]
movsx ecx, word ptr [eax]
mov eax, dword ptr [ebx + 0100h]
mov dword ptr [edi], ecx
mov ecx, dword ptr [esp + 038h]
inc esi
add ecx, 4
cmp esi, eax
mov dword ptr [esp + 038h], ecx
jl short loc_5c4a32
loc_5c4a90:
mov edx, dword ptr [ebx + 018h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [edx], eax
mov ecx, dword ptr [ebx + 018h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], edx
mov ecx, 6
lea esi, [esp + 018h]
lea edi, [ebp + 0Ch]
rep movsd
mov ebx, dword ptr [ebx + 0BCh]
test ebx, ebx
je short loc_5c4ad2
mov eax, dword ptr [ebp + 024h]
test eax, eax
jne short loc_5c4acf
mov eax, dword ptr [ebp + 028h]
inc eax
and eax, 7
mov dword ptr [ebp + 024h], ebx
mov dword ptr [ebp + 028h], eax
loc_5c4acf:
dec dword ptr [ebp + 024h]
loc_5c4ad2:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 024h
ret
loc_5c4adc:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
