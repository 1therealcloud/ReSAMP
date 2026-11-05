.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z:near
public ?emit_restart@D3DX@@YGHPAUworking_state@1@H@Z
public loc_5c494c
public loc_5c497c
public loc_5c4990
public loc_5c49a7
public loc_5c49ad
public loc_5c49b2
.text segment byte public use32 'CODE'
?emit_restart@D3DX@@YGHPAUworking_state@1@H@Z:
push ebx
mov bl, byte ptr [esp + 8]
push esi
mov esi, eax
push 07Fh
mov eax, 7
call near ptr ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z
add esp, 4
test al, al
je near ptr loc_5c49ad
mov eax, dword ptr [esi]
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], 0
mov byte ptr [eax], 0FFh
mov ecx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
inc ecx
dec eax
push edi
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], eax
jne short loc_5c494c
mov eax, dword ptr [esi + 020h]
mov edi, dword ptr [eax + 018h]
push eax
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je short loc_5c49b2
mov ecx, dword ptr [edi]
mov dword ptr [esi], ecx
mov edx, dword ptr [edi + 4]
mov dword ptr [esi + 4], edx
loc_5c494c:
mov eax, dword ptr [esi]
sub bl, 030h
mov byte ptr [eax], bl
mov ecx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
inc ecx
dec eax
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], eax
jne short loc_5c497c
mov eax, dword ptr [esi + 020h]
mov edi, dword ptr [eax + 018h]
push eax
call dword ptr [edi + 0Ch]
add esp, 4
test al, al
je short loc_5c49b2
mov ecx, dword ptr [edi]
mov dword ptr [esi], ecx
mov edx, dword ptr [edi + 4]
mov dword ptr [esi + 4], edx
loc_5c497c:
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [ecx + 0E4h]
xor eax, eax
test edx, edx
jle short loc_5c49a7
lea ecx, [esi + 010h]
mov edi, edi
loc_5c4990:
mov dword ptr [ecx], 0
mov edx, dword ptr [esi + 020h]
mov edi, dword ptr [edx + 0E4h]
inc eax
add ecx, 4
cmp eax, edi
jl short loc_5c4990
loc_5c49a7:
pop edi
pop esi
mov al, 1
pop ebx
ret
loc_5c49ad:
pop esi
xor al, al
pop ebx
ret
loc_5c49b2:
pop edi
pop esi
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
