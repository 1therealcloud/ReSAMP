.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jpeg_gen_optimal_table@D3DX@@YGXPAUjpeg_compress_struct@1@PAUJHUFF_TBL@1@QAJ@Z
public loc_5c4da0
public loc_5c4db0
public loc_5c4dbf
public loc_5c4dd2
public loc_5c4de5
public loc_5c4e23
public loc_5c4e40
public loc_5c4e70
public loc_5c4e92
public loc_5c4e97
public loc_5c4eb5
public loc_5c4ec1
public loc_5c4ed6
public loc_5c4ee0
public loc_5c4ef0
public loc_5c4ef9
public loc_5c4f1b
public loc_5c4f27
public loc_5c4f30
public loc_5c4f70
public loc_5c4f72
public loc_5c4f7d
.text segment byte public use32 'CODE'
?jpeg_gen_optimal_table@D3DX@@YGXPAUjpeg_compress_struct@1@PAUJHUFF_TBL@1@QAJ@Z:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 0834h
push ebx
mov ebx, dword ptr [ebp + 010h]
push esi
push edi
xor eax, eax
mov ecx, 8
lea edi, [esp + 0Ch]
rep stosd
stosb
xor eax, eax
mov ecx, 0101h
lea edi, [esp + 030h]
rep stosd
mov ecx, 0101h
or eax, 0FFFFFFFFh
lea edi, [esp + 0438h]
rep stosd
mov dword ptr [ebx + 0400h], 1
jmp short loc_5c4da0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c4da0:
or eax, 0FFFFFFFFh
mov esi, 03B9ACA00h
xor ecx, ecx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c4db0:
mov edx, dword ptr [ebx + ecx*4]
test edx, edx
je short loc_5c4dbf
cmp edx, esi
jg short loc_5c4dbf
mov esi, edx
mov eax, ecx
loc_5c4dbf:
inc ecx
cmp ecx, 0100h
jle short loc_5c4db0
or edx, 0FFFFFFFFh
mov edi, 03B9ACA00h
xor ecx, ecx
loc_5c4dd2:
mov esi, dword ptr [ebx + ecx*4]
test esi, esi
je short loc_5c4de5
cmp esi, edi
jg short loc_5c4de5
cmp ecx, eax
je short loc_5c4de5
mov edi, esi
mov edx, ecx
loc_5c4de5:
inc ecx
cmp ecx, 0100h
jle short loc_5c4dd2
test edx, edx
jl near ptr loc_5c4e92
mov ecx, dword ptr [ebx + edx*4]
mov esi, dword ptr [ebx + eax*4]
mov edi, dword ptr [esp + eax*4 + 030h]
add esi, ecx
mov dword ptr [ebx + eax*4], esi
mov esi, dword ptr [esp + eax*4 + 0438h]
lea ecx, [esp + eax*4 + 0438h]
inc edi
test esi, esi
mov dword ptr [ebx + edx*4], 0
mov dword ptr [esp + eax*4 + 030h], edi
jl short loc_5c4e40
loc_5c4e23:
mov eax, dword ptr [ecx]
mov edi, dword ptr [esp + eax*4 + 030h]
mov esi, dword ptr [esp + eax*4 + 0438h]
lea ecx, [esp + eax*4 + 0438h]
inc edi
test esi, esi
mov dword ptr [esp + eax*4 + 030h], edi
jge short loc_5c4e23
loc_5c4e40:
mov esi, dword ptr [esp + edx*4 + 030h]
mov dword ptr [esp + eax*4 + 0438h], edx
mov ecx, dword ptr [esp + edx*4 + 0438h]
lea eax, [esp + edx*4 + 0438h]
inc esi
test ecx, ecx
mov dword ptr [esp + edx*4 + 030h], esi
jl near ptr loc_5c4da0
jmp short loc_5c4e70
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_5c4e70:
mov eax, dword ptr [eax]
mov edx, dword ptr [esp + eax*4 + 030h]
mov ecx, dword ptr [esp + eax*4 + 0438h]
inc edx
test ecx, ecx
mov dword ptr [esp + eax*4 + 030h], edx
lea eax, [esp + eax*4 + 0438h]
jge short loc_5c4e70
jmp near ptr loc_5c4da0
loc_5c4e92:
mov ebx, dword ptr [ebp + 8]
xor edi, edi
loc_5c4e97:
mov esi, dword ptr [esp + edi*4 + 030h]
test esi, esi
je short loc_5c4ec1
cmp esi, 020h
jle short loc_5c4eb5
mov edx, dword ptr [ebx]
mov dword ptr [edx + 014h], 027h
mov eax, dword ptr [ebx]
push ebx
call dword ptr [eax]
add esp, 4
loc_5c4eb5:
mov cl, byte ptr [esp + esi*1 + 0Ch]
lea eax, [esp + esi*1 + 0Ch]
inc cl
mov byte ptr [eax], cl
loc_5c4ec1:
inc edi
cmp edi, 0100h
jle short loc_5c4e97
mov esi, 010h
mov ecx, 01Eh
mov edx, esi
loc_5c4ed6:
mov al, byte ptr [esp + ecx*1 + 0Eh]
test al, al
jbe short loc_5c4f1b
mov edi, edi
loc_5c4ee0:
mov bl, byte ptr [esp + ecx*1 + 0Ch]
test bl, bl
mov eax, ecx
jne short loc_5c4ef9
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c4ef0:
mov bl, byte ptr [esp + eax*1 + 0Bh]
dec eax
test bl, bl
je short loc_5c4ef0
loc_5c4ef9:
add byte ptr [esp + ecx*1 + 0Eh], 0FEh
inc byte ptr [esp + ecx*1 + 0Dh]
add byte ptr [esp + eax*1 + 0Dh], 2
mov bl, byte ptr [esp + eax*1 + 0Ch]
lea eax, [esp + eax*1 + 0Ch]
dec bl
mov byte ptr [eax], bl
mov al, byte ptr [esp + ecx*1 + 0Eh]
test al, al
ja short loc_5c4ee0
loc_5c4f1b:
dec ecx
dec esi
jne short loc_5c4ed6
mov al, byte ptr [esp + 01Ch]
test al, al
jne short loc_5c4f30
loc_5c4f27:
mov al, byte ptr [esp + edx*1 + 0Bh]
dec edx
test al, al
je short loc_5c4f27
loc_5c4f30:
mov cl, byte ptr [esp + edx*1 + 0Ch]
mov esi, dword ptr [ebp + 0Ch]
lea eax, [esp + edx*1 + 0Ch]
dec cl
mov byte ptr [eax], cl
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 010h]
mov ecx, esi
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], edx
mov dl, byte ptr [esp + 01Ch]
mov dword ptr [ecx + 0Ch], eax
mov byte ptr [ecx + 010h], dl
xor ecx, ecx
mov edx, 1
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5c4f70:
xor eax, eax
loc_5c4f72:
cmp dword ptr [esp + eax*4 + 030h], edx
jne short loc_5c4f7d
mov byte ptr [ecx + esi*1 + 011h], al
inc ecx
loc_5c4f7d:
inc eax
cmp eax, 0FFh
jle short loc_5c4f72
inc edx
cmp edx, 020h
jle short loc_5c4f70
pop edi
mov byte ptr [esi + 0111h], 0
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
