.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?latch_quant_tables@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5ca656
public loc_5ca67a
public loc_5ca690
public loc_5ca6b5
public loc_5ca6d6
.text segment byte public use32 'CODE'
?latch_quant_tables@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
sub esp, 8
mov eax, dword ptr [ebx + 0124h]
test eax, eax
mov dword ptr [esp + 4], 0
jle near ptr loc_5ca6d6
push ebp
lea eax, [ebx + 0128h]
push esi
mov dword ptr [esp + 8], eax
push edi
loc_5ca656:
mov ecx, dword ptr [esp + 0Ch]
mov ebp, dword ptr [ecx]
mov eax, dword ptr [ebp + 04Ch]
test eax, eax
jne short loc_5ca6b5
mov esi, dword ptr [ebp + 010h]
test esi, esi
jl short loc_5ca67a
cmp esi, 4
jge short loc_5ca67a
mov eax, dword ptr [ebx + esi*4 + 090h]
test eax, eax
jne short loc_5ca690
loc_5ca67a:
mov edx, dword ptr [ebx]
mov dword ptr [edx + 014h], 034h
mov eax, dword ptr [ebx]
mov dword ptr [eax + 018h], esi
mov ecx, dword ptr [ebx]
push ebx
call dword ptr [ecx]
add esp, 4
loc_5ca690:
mov edx, dword ptr [ebx + 4]
push 082h
push 1
push ebx
call dword ptr [edx]
mov esi, dword ptr [ebx + esi*4 + 090h]
mov ecx, 020h
mov edi, eax
rep movsd
movsw
add esp, 0Ch
mov dword ptr [ebp + 04Ch], eax
loc_5ca6b5:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [ebx + 0124h]
inc eax
add edx, 4
cmp eax, ecx
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 0Ch], edx
jl short loc_5ca656
pop edi
pop esi
pop ebp
loc_5ca6d6:
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
