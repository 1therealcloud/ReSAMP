.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z
public loc_5c4663
public loc_5c4690
public loc_5c46c7
public loc_5c4701
public loc_5c4710
public loc_5c471c
.text segment byte public use32 'CODE'
?emit_bits@D3DX@@YGHPAUworking_state@1@IH@Z:
push ebx
push ebp
mov ebp, dword ptr [esi + 0Ch]
mov ebx, eax
test ebx, ebx
push edi
jne short loc_5c4663
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 028h
mov eax, dword ptr [esi + 020h]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx]
add esp, 4
loc_5c4663:
mov eax, dword ptr [esp + 010h]
mov ecx, ebx
mov edi, 1
shl edi, cl
add ebp, ebx
mov ecx, 018h
sub ecx, ebp
dec edi
and edi, eax
shl edi, cl
or edi, dword ptr [esi + 8]
cmp ebp, 8
mov dword ptr [esp + 010h], edi
jl near ptr loc_5c4710
mov edi, edi
loc_5c4690:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esi]
shr eax, 010h
movzx eax, al
mov byte ptr [ecx], al
mov ecx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
inc ecx
dec eax
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], eax
jne short loc_5c46c7
mov eax, dword ptr [esi + 020h]
mov ebx, dword ptr [eax + 018h]
push eax
call dword ptr [ebx + 0Ch]
add esp, 4
test al, al
je short loc_5c471c
mov edx, dword ptr [ebx]
mov dword ptr [esi], edx
mov eax, dword ptr [ebx + 4]
mov dword ptr [esi + 4], eax
loc_5c46c7:
movzx eax, byte ptr [esp + 012h]
cmp eax, 0FFh
jne short loc_5c4701
mov ecx, dword ptr [esi]
mov byte ptr [ecx], 0
mov ecx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
inc ecx
dec eax
mov dword ptr [esi], ecx
mov dword ptr [esi + 4], eax
jne short loc_5c4701
mov eax, dword ptr [esi + 020h]
mov ebx, dword ptr [eax + 018h]
push eax
call dword ptr [ebx + 0Ch]
add esp, 4
test al, al
je short loc_5c471c
mov edx, dword ptr [ebx]
mov dword ptr [esi], edx
mov eax, dword ptr [ebx + 4]
mov dword ptr [esi + 4], eax
loc_5c4701:
shl edi, 8
sub ebp, 8
cmp ebp, 8
mov dword ptr [esp + 010h], edi
jge short loc_5c4690
loc_5c4710:
mov dword ptr [esi + 8], edi
pop edi
mov dword ptr [esi + 0Ch], ebp
pop ebp
mov al, 1
pop ebx
ret
loc_5c471c:
pop edi
pop ebp
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
