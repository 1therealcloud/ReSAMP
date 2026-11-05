.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?set_wraparound_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z
public loc_5caacf
public loc_5caad3
public loc_5cab14
public loc_5cab43
public loc_5cab5a
.text segment byte public use32 'CODE'
?set_wraparound_pointers@D3DX@@YGXPAUjpeg_decompress_struct@1@@Z:
sub esp, 010h
push ebx
mov ebx, dword ptr [esp + 018h]
mov eax, dword ptr [ebx + 0118h]
push ebp
mov ebp, dword ptr [ebx + 0C4h]
push esi
mov esi, dword ptr [ebx + 0184h]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [ebx + 024h]
push edi
xor edi, edi
test eax, eax
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 010h], edi
jle near ptr loc_5cab5a
add ebp, 0Ch
mov dword ptr [esp + 014h], ebp
jmp short loc_5caad3
loc_5caacf:
mov esi, dword ptr [esp + 018h]
loc_5caad3:
mov eax, dword ptr [ebp + 018h]
imul eax, dword ptr [ebp]
cdq
idiv dword ptr [ebx + 0118h]
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [esi + 024h]
mov ecx, dword ptr [ecx + edi*4]
mov esi, dword ptr [edx + edi*4]
test eax, eax
jle short loc_5cab43
mov edi, dword ptr [esp + 01Ch]
lea edx, [edi + 2]
imul edx, eax
lea ebx, [esi + edx*4]
lea edx, [eax*4]
mov ebp, edx
mov edx, esi
sub edx, ebp
inc edi
imul edi, eax
lea edi, [esi + edi*4]
sub ecx, esi
loc_5cab14:
mov ebp, dword ptr [ecx + edi*1]
mov dword ptr [ecx + edx*1], ebp
mov ebp, dword ptr [edi]
mov dword ptr [edx], ebp
mov ebp, dword ptr [ecx + esi*1]
mov dword ptr [ecx + ebx*1], ebp
mov ebp, dword ptr [esi]
mov dword ptr [ebx], ebp
add edi, 4
add edx, 4
add esi, 4
add ebx, 4
dec eax
jne short loc_5cab14
mov ebp, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 024h]
loc_5cab43:
mov eax, dword ptr [ebx + 024h]
inc edi
add ebp, 054h
cmp edi, eax
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 014h], ebp
jl near ptr loc_5caacf
loc_5cab5a:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
