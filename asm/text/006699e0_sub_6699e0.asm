.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c48:byte
extern unk_96f854:byte
public sub_6699e0
public loc_669a05
public loc_669a8f
public loc_669b19
public loc_669ba2
public loc_669c2c
public loc_669c3b
public loc_669c43
public loc_669ccd
public loc_669cd6
public loc_669d00
public loc_669d02
.text segment byte public use32 'CODE'
sub_6699e0:
mov eax, dword ptr [ecx + 030h]
sub esp, 010h
push ebx
mov dword ptr [eax], 0
mov edx, dword ptr [ecx + 02Ch]
mov ebx, dword ptr [edx]
push esi
push edi
xor edi, edi
cmp ebx, 4
jl near ptr loc_669c3b
mov esi, 3
push ebp
loc_669a05:
mov eax, dword ptr [ecx + 02Ch]
mov eax, dword ptr [eax + esi*4 - 8]
movzx edx, ax
mov edx, dword ptr [edx*4 + unk_96f854]
test edx, edx
mov dword ptr [esp + 010h], eax
je short loc_669a8f
shr eax, 010h
imul eax, eax, 01Ch
add eax, edx
movsx edx, word ptr [eax + 8]
mov dword ptr [esp + 010h], edx
movsx edx, word ptr [eax + 0Ah]
fild dword ptr [esp + 010h]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 010h], edx
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + 030h]
mov edx, dword ptr [eax]
cmp edx, 8
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 01Ch]
jge short loc_669a8f
mov ebp, dword ptr [esp + 014h]
lea edx, [edx + edx*2]
lea edx, [eax + edx*4 + 4]
mov dword ptr [edx], ebp
mov ebp, dword ptr [esp + 018h]
mov dword ptr [edx + 4], ebp
mov ebp, dword ptr [esp + 01Ch]
mov dword ptr [edx + 8], ebp
inc dword ptr [eax]
loc_669a8f:
mov eax, dword ptr [ecx + 02Ch]
mov eax, dword ptr [eax + esi*4 - 4]
movzx edx, ax
mov edx, dword ptr [edx*4 + unk_96f854]
test edx, edx
mov dword ptr [esp + 010h], eax
je short loc_669b19
shr eax, 010h
imul eax, eax, 01Ch
add eax, edx
movsx edx, word ptr [eax + 8]
mov dword ptr [esp + 010h], edx
movsx edx, word ptr [eax + 0Ah]
fild dword ptr [esp + 010h]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 010h], edx
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + 030h]
mov edx, dword ptr [eax]
cmp edx, 8
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 01Ch]
jge short loc_669b19
mov ebp, dword ptr [esp + 014h]
lea edx, [edx + edx*2]
lea edx, [eax + edx*4 + 4]
mov dword ptr [edx], ebp
mov ebp, dword ptr [esp + 018h]
mov dword ptr [edx + 4], ebp
mov ebp, dword ptr [esp + 01Ch]
mov dword ptr [edx + 8], ebp
inc dword ptr [eax]
loc_669b19:
mov eax, dword ptr [ecx + 02Ch]
mov eax, dword ptr [eax + esi*4]
movzx edx, ax
mov edx, dword ptr [edx*4 + unk_96f854]
test edx, edx
mov dword ptr [esp + 010h], eax
je short loc_669ba2
shr eax, 010h
imul eax, eax, 01Ch
add eax, edx
movsx edx, word ptr [eax + 8]
mov dword ptr [esp + 010h], edx
movsx edx, word ptr [eax + 0Ah]
fild dword ptr [esp + 010h]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 010h], edx
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + 030h]
mov edx, dword ptr [eax]
cmp edx, 8
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 01Ch]
jge short loc_669ba2
mov ebp, dword ptr [esp + 014h]
lea edx, [edx + edx*2]
lea edx, [eax + edx*4 + 4]
mov dword ptr [edx], ebp
mov ebp, dword ptr [esp + 018h]
mov dword ptr [edx + 4], ebp
mov ebp, dword ptr [esp + 01Ch]
mov dword ptr [edx + 8], ebp
inc dword ptr [eax]
loc_669ba2:
mov eax, dword ptr [ecx + 02Ch]
mov eax, dword ptr [eax + esi*4 + 4]
movzx edx, ax
mov edx, dword ptr [edx*4 + unk_96f854]
test edx, edx
mov dword ptr [esp + 010h], eax
je short loc_669c2c
shr eax, 010h
imul eax, eax, 01Ch
add eax, edx
movsx edx, word ptr [eax + 8]
mov dword ptr [esp + 010h], edx
movsx edx, word ptr [eax + 0Ah]
fild dword ptr [esp + 010h]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 010h], edx
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 010h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ecx + 030h]
mov edx, dword ptr [eax]
cmp edx, 8
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 018h]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 01Ch]
jge short loc_669c2c
mov ebp, dword ptr [esp + 014h]
lea edx, [edx + edx*2]
lea edx, [eax + edx*4 + 4]
mov dword ptr [edx], ebp
mov ebp, dword ptr [esp + 018h]
mov dword ptr [edx + 4], ebp
mov ebp, dword ptr [esp + 01Ch]
mov dword ptr [edx + 8], ebp
inc dword ptr [eax]
loc_669c2c:
add esi, 4
add edi, 4
cmp esi, ebx
jl near ptr loc_669a05
pop ebp
loc_669c3b:
cmp edi, ebx
jge near ptr loc_669cd6
loc_669c43:
mov eax, dword ptr [ecx + 02Ch]
mov eax, dword ptr [eax + edi*4 + 4]
movzx edx, ax
mov edx, dword ptr [edx*4 + unk_96f854]
test edx, edx
mov dword ptr [esp + 0Ch], eax
je short loc_669ccd
shr eax, 010h
imul eax, eax, 01Ch
add eax, edx
movsx edx, word ptr [eax + 8]
mov dword ptr [esp + 0Ch], edx
movsx edx, word ptr [eax + 0Ah]
fild dword ptr [esp + 0Ch]
movsx eax, word ptr [eax + 0Ch]
fmul dword ptr ds:[unk_858c48]
mov dword ptr [esp + 0Ch], edx
fstp dword ptr [esp + 010h]
fild dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [ecx + 030h]
mov edx, dword ptr [eax]
cmp edx, 8
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858c48]
fstp dword ptr [esp + 018h]
jge short loc_669ccd
mov esi, dword ptr [esp + 010h]
lea edx, [edx + edx*2]
lea edx, [eax + edx*4 + 4]
mov dword ptr [edx], esi
mov esi, dword ptr [esp + 014h]
mov dword ptr [edx + 4], esi
mov esi, dword ptr [esp + 018h]
mov dword ptr [edx + 8], esi
inc dword ptr [eax]
loc_669ccd:
inc edi
cmp edi, ebx
jl near ptr loc_669c43
loc_669cd6:
mov eax, dword ptr [ecx + 030h]
mov edx, dword ptr [eax]
cmp edx, 8
jge short loc_669d00
lea edx, [edx + edx*2]
lea edx, [eax + edx*4 + 4]
lea esi, [ecx + 0Ch]
mov edi, dword ptr [esi]
mov dword ptr [edx], edi
mov edi, dword ptr [esi + 4]
mov dword ptr [edx + 4], edi
mov esi, dword ptr [esi + 8]
mov dword ptr [edx + 8], esi
inc dword ptr [eax]
mov al, 1
jmp short loc_669d02
loc_669d00:
xor al, al
loc_669d02:
mov edi, dword ptr [ecx + 04Ch]
movzx eax, al
shl eax, 1
xor eax, edi
mov edx, edi
pop edi
and eax, 2
xor edx, eax
pop esi
mov dword ptr [ecx + 04Ch], edx
pop ebx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
