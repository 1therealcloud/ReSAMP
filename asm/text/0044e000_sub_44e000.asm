.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_44e000
public loc_44e04b
public loc_44e055
public loc_44e086
public loc_44e0ee
public loc_44e101
public loc_44e111
public loc_44e12c
public loc_44e12e
.text segment byte public use32 'CODE'
sub_44e000:
sub esp, 0Ch
movzx eax, word ptr [esp + 010h]
push ebx
push ebp
mov ebp, dword ptr [ecx + eax*4 + 01424h]
push esi
mov esi, dword ptr [ecx + eax*4 + 0804h]
push edi
mov edi, dword ptr [esp + 020h]
shr edi, 010h
imul edi, edi, 01Ch
movsx ebx, word ptr [esi + edi*1 + 010h]
add edi, esi
cmp ebx, ebp
mov dword ptr [esp + 014h], ebx
jge near ptr loc_44e12c
mov esi, dword ptr [ecx + eax*4 + 0A44h]
lea esi, [esi + ebp*4]
xor edx, edx
cmp word ptr [esi], -1
je short loc_44e055
lea ebx, [ebx]
loc_44e04b:
add esi, 030h
inc edx
cmp word ptr [esi], -1
jne short loc_44e04b
loc_44e055:
lea edx, [edx + edx*2]
lea ebp, [ebp + edx*4]
mov dl, byte ptr [edi + 018h]
xor esi, esi
test dl, 0Fh
mov dword ptr [esp + 018h], ebp
jbe near ptr loc_44e0ee
lea edx, [ebp*4]
mov dword ptr [esp + 010h], edx
lea edx, [ebx*4]
mov dword ptr [esp + 020h], edx
lea ebx, [ebx]
loc_44e086:
mov edx, dword ptr [ecx + eax*4 + 0A44h]
mov ebx, dword ptr [esp + 020h]
mov ebx, dword ptr [edx + ebx*1]
mov ebp, dword ptr [esp + 010h]
mov dword ptr [ebp + edx*1], ebx
mov edx, dword ptr [ecx + eax*4 + 0B64h]
mov ebx, dword ptr [esp + 014h]
mov ebp, dword ptr [esp + 018h]
add edx, esi
mov bl, byte ptr [ebx + edx*1]
mov byte ptr [ebp + edx*1], bl
mov edx, dword ptr [ecx + eax*4 + 0C84h]
mov ebx, dword ptr [esp + 014h]
add edx, esi
mov bl, byte ptr [ebx + edx*1]
mov byte ptr [ebp + edx*1], bl
mov ebx, dword ptr [esp + 020h]
mov edx, 4
add ebx, edx
mov dword ptr [esp + 020h], ebx
mov ebx, dword ptr [esp + 010h]
add ebx, edx
xor edx, edx
mov dl, byte ptr [edi + 018h]
inc esi
mov dword ptr [esp + 010h], ebx
and edx, 0Fh
cmp esi, edx
jl short loc_44e086
loc_44e0ee:
cmp eax, 040h
jge short loc_44e12e
mov esi, eax
xor edx, edx
shl esi, 6
lea esi, [ecx + esi*1 + 01544h]
loc_44e101:
cmp dword ptr [esi], 0
jl short loc_44e111
inc edx
add esi, 4
cmp edx, 010h
jl short loc_44e101
jmp short loc_44e12e
loc_44e111:
mov esi, eax
shl esi, 4
add edx, esi
movsx esi, word ptr [edi + 010h]
mov dword ptr [ecx + edx*4 + 01544h], esi
mov dword ptr [ecx + edx*4 + 02544h], ebp
jmp short loc_44e12e
loc_44e12c:
mov ebp, ebx
loc_44e12e:
mov esi, dword ptr [ecx + eax*4 + 0A44h]
mov ebx, dword ptr [esp + 024h]
xor edx, edx
mov dl, byte ptr [edi + 018h]
and edx, 0Fh
add edx, ebp
mov dword ptr [esi + edx*4], ebx
mov esi, dword ptr [ecx + eax*4 + 0B64h]
xor edx, edx
mov dl, byte ptr [edi + 018h]
and edx, 0Fh
add edx, esi
mov byte ptr [ebp + edx*1], 5
mov esi, dword ptr [ecx + eax*4 + 0C84h]
xor edx, edx
mov dl, byte ptr [edi + 018h]
and edx, 0Fh
add edx, esi
mov byte ptr [ebp + edx*1], 0
mov al, byte ptr [edi + 018h]
mov cl, al
inc cl
xor cl, al
and cl, 0Fh
xor cl, al
mov word ptr [edi + 010h], bp
mov byte ptr [edi + 018h], cl
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 8
dec esp
wait
sti
db 0FFh,0BCh,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
