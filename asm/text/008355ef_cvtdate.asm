.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e3af0:byte
extern unk_8e3b80:byte
extern unk_8e3b84:byte
extern unk_8e3b88:byte
extern unk_8e3b8c:byte
extern unk_8e3b90:byte
extern unk_8e3b94:byte
extern unk_8e3b98:byte
extern unk_8e3bc8:byte
extern unk_8e3bcc:byte
public _cvtdate
public loc_835621
public loc_835640
public loc_83564b
public loc_8356ae
public loc_8356b0
public loc_8356c8
public loc_8356e5
public loc_8356ee
public loc_8356f7
public loc_835707
public loc_835722
public loc_835729
public loc_83572c
public loc_83575b
public loc_835784
public loc_835790
public loc_83579c
public loc_8357a2
.text segment byte public use32 'CODE'
_cvtdate:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 010h]
mov esi, eax
mov eax, edi
push 4
cdq
pop ebx
idiv ebx
cmp dword ptr [ebp + 0Ch], 1
jne near ptr loc_8356f7
test edx, edx
mov dword ptr [ebp - 8], edx
jne short loc_835621
mov eax, edi
push 064h
cdq
pop ebx
idiv ebx
test edx, edx
jne short loc_835640
loc_835621:
lea eax, [edi + 076Ch]
cdq
mov ebx, 0190h
idiv ebx
test edx, edx
je short loc_835640
mov eax, esi
shl eax, 2
mov esi, dword ptr [eax + unk_8e3bc8]
jmp short loc_83564b
loc_835640:
mov eax, esi
shl eax, 2
mov esi, dword ptr [eax + unk_8e3b94]
loc_83564b:
mov dword ptr [ebp + 0Ch], eax
lea eax, [edi + 012Bh]
cdq
lea ebx, [edi - 1]
mov edi, 0190h
idiv edi
push 064h
pop edi
inc esi
push 4
mov dword ptr [ebp - 4], eax
mov eax, ebx
cdq
idiv edi
mov edx, dword ptr [ebp - 4]
pop edi
push 7
sub edx, eax
mov eax, dword ptr [ebp + 010h]
dec eax
mov ebx, edx
cdq
idiv edi
mov edi, dword ptr [ebp + 010h]
mov edx, edi
imul edx, edx, 016Dh
add eax, esi
add eax, ebx
lea eax, [edx + eax*1 - 063DBh]
cdq
pop ebx
idiv ebx
mov eax, dword ptr [ebp + 014h]
imul eax, eax, 7
sub eax, edx
add eax, dword ptr [ebp + 018h]
cmp edx, dword ptr [ebp + 018h]
jg short loc_8356ae
lea esi, [esi + eax*1 - 7]
jmp short loc_8356b0
loc_8356ae:
add esi, eax
loc_8356b0:
cmp dword ptr [ebp + 014h], 5
jne short loc_83572c
cmp dword ptr [ebp - 8], 0
jne short loc_8356c8
mov eax, edi
push 064h
cdq
pop ebx
idiv ebx
test edx, edx
jne short loc_8356e5
loc_8356c8:
lea eax, [edi + 076Ch]
cdq
mov ebx, 0190h
idiv ebx
test edx, edx
je short loc_8356e5
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + unk_8e3bcc]
jmp short loc_8356ee
loc_8356e5:
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + unk_8e3b98]
loc_8356ee:
cmp esi, eax
jle short loc_83572c
sub esi, 7
jmp short loc_83572c
loc_8356f7:
test edx, edx
jne short loc_835707
mov eax, edi
push 064h
cdq
pop ebx
idiv ebx
test edx, edx
jne short loc_835722
loc_835707:
lea eax, [edi + 076Ch]
cdq
mov ebx, 0190h
idiv ebx
test edx, edx
je short loc_835722
mov esi, dword ptr [esi*4 + unk_8e3bc8]
jmp short loc_835729
loc_835722:
mov esi, dword ptr [esi*4 + unk_8e3b94]
loc_835729:
add esi, dword ptr [ebp + 01Ch]
loc_83572c:
imul ecx, ecx, 03Ch
add ecx, dword ptr [ebp + 020h]
imul ecx, ecx, 03Ch
cmp dword ptr [ebp + 8], 1
jne short loc_83575b
add ecx, dword ptr [ebp + 024h]
mov dword ptr ds:[unk_8e3b84], esi
imul ecx, ecx, 03E8h
add ecx, dword ptr [ebp + 028h]
mov dword ptr ds:[unk_8e3b80], edi
mov dword ptr ds:[unk_8e3b88], ecx
jmp short loc_8357a2
loc_83575b:
add ecx, dword ptr ds:[unk_8e3af0]
mov dword ptr ds:[unk_8e3b90], esi
add ecx, dword ptr [ebp + 024h]
imul ecx, ecx, 03E8h
add ecx, dword ptr [ebp + 028h]
mov dword ptr ds:[unk_8e3b94], ecx
jns short loc_835784
add ecx, 05265C00h
dec esi
jmp short loc_835790
loc_835784:
mov eax, 05265C00h
cmp ecx, eax
jl short loc_83579c
sub ecx, eax
inc esi
loc_835790:
mov dword ptr ds:[unk_8e3b94], ecx
mov dword ptr ds:[unk_8e3b90], esi
loc_83579c:
mov dword ptr ds:[unk_8e3b8c], edi
loc_8357a2:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
