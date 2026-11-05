.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z:near
public ?finish_pass_huff@D3DX@@YGXPAUjpeg_compress_struct@1@@Z
public loc_5c4b48
public loc_5c4b59
.text segment byte public use32 'CODE'
?finish_pass_huff@D3DX@@YGXPAUjpeg_compress_struct@1@@Z:
sub esp, 024h
push ebx
mov ebx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [ebx + 015Ch]
mov eax, dword ptr [ebx + 018h]
mov edx, dword ptr [eax]
mov eax, dword ptr [eax + 4]
push ebp
push esi
lea ebp, [ecx + 0Ch]
push edi
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], edx
mov ecx, 6
mov esi, ebp
lea edi, [esp + 018h]
rep movsd
push 07Fh
mov eax, 7
lea esi, [esp + 014h]
mov dword ptr [esp + 034h], ebx
call near ptr ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z
add esp, 4
test al, al
je short loc_5c4b48
xor eax, eax
mov dword ptr [esp + 018h], eax
mov dword ptr [esp + 01Ch], eax
jmp short loc_5c4b59
loc_5c4b48:
mov ecx, dword ptr [ebx]
mov dword ptr [ecx + 014h], 018h
mov edx, dword ptr [ebx]
push ebx
call dword ptr [edx]
add esp, 4
loc_5c4b59:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax], ecx
mov edx, dword ptr [ebx + 018h]
mov eax, dword ptr [esp + 014h]
mov edi, ebp
mov ecx, 6
lea esi, [esp + 018h]
mov dword ptr [edx + 4], eax
rep movsd
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
