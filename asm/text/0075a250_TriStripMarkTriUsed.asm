.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _TriStripMarkTriUsed
public loc_75a263
public loc_75a29d
public loc_75a2aa
public loc_75a2b7
public loc_75a2c2
public loc_75a2d5
public loc_75a2e1
public loc_75a30a
public loc_75a317
public loc_75a324
public loc_75a33f
public loc_75a34a
.text segment byte public use32 'CODE'
_TriStripMarkTriUsed:
cmp dword ptr [esp + 0Ch], 4
jge short loc_75a263
mov eax, dword ptr [esp + 4]
mov dword ptr [eax + 01Ch], 1
ret
loc_75a263:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
xor ecx, ecx
mov cl, byte ptr [ebx + 020h]
push esi
mov esi, dword ptr [esp + 014h]
mov dword ptr [ebx + 018h], 1
push edi
xor edi, edi
lea eax, [esi + ecx*4]
mov ecx, dword ptr [esi + ecx*4]
cmp ecx, ebx
jne short loc_75a29d
mov edx, dword ptr [ecx + 010h]
mov dword ptr [eax], edx
xor eax, eax
mov al, byte ptr [ebx + 020h]
mov eax, dword ptr [esi + eax*4]
cmp eax, edi
je short loc_75a2b7
mov dword ptr [eax + 014h], edi
jmp short loc_75a2b7
loc_75a29d:
mov eax, dword ptr [ebx + 010h]
cmp eax, edi
je short loc_75a2aa
mov ecx, dword ptr [ebx + 014h]
mov dword ptr [eax + 014h], ecx
loc_75a2aa:
mov eax, dword ptr [ebx + 014h]
cmp eax, edi
je short loc_75a2b7
mov edx, dword ptr [ebx + 010h]
mov dword ptr [eax + 010h], edx
loc_75a2b7:
lea ebp, [ebx + 4]
mov dword ptr [esp + 014h], 3
loc_75a2c2:
mov ecx, dword ptr [ebp]
mov eax, dword ptr [ecx + 4]
cmp eax, edi
je short loc_75a2d5
cmp eax, ebx
je short loc_75a2d5
cmp dword ptr [eax + 018h], edi
je short loc_75a2e1
loc_75a2d5:
mov eax, dword ptr [ecx + 8]
cmp eax, edi
je short loc_75a34a
cmp dword ptr [eax + 018h], edi
jne short loc_75a34a
loc_75a2e1:
cmp eax, edi
je short loc_75a34a
xor ecx, ecx
mov cl, byte ptr [eax + 020h]
mov edx, dword ptr [esi + ecx*4]
lea ecx, [esi + ecx*4]
cmp edx, eax
jne short loc_75a30a
mov edx, dword ptr [edx + 010h]
mov dword ptr [ecx], edx
xor ecx, ecx
mov cl, byte ptr [eax + 020h]
mov ecx, dword ptr [esi + ecx*4]
cmp ecx, edi
je short loc_75a324
mov dword ptr [ecx + 014h], edi
jmp short loc_75a324
loc_75a30a:
mov ecx, dword ptr [eax + 010h]
cmp ecx, edi
je short loc_75a317
mov edx, dword ptr [eax + 014h]
mov dword ptr [ecx + 014h], edx
loc_75a317:
mov ecx, dword ptr [eax + 014h]
cmp ecx, edi
je short loc_75a324
mov edx, dword ptr [eax + 010h]
mov dword ptr [ecx + 010h], edx
loc_75a324:
mov cl, byte ptr [eax + 020h]
dec cl
mov byte ptr [eax + 020h], cl
and ecx, 0FFh
mov ecx, dword ptr [esi + ecx*4]
cmp ecx, edi
mov dword ptr [eax + 010h], ecx
je short loc_75a33f
mov dword ptr [ecx + 014h], eax
loc_75a33f:
xor ecx, ecx
mov cl, byte ptr [eax + 020h]
mov dword ptr [esi + ecx*4], eax
mov dword ptr [eax + 014h], edi
loc_75a34a:
mov eax, dword ptr [esp + 014h]
add ebp, 4
dec eax
mov dword ptr [esp + 014h], eax
jne near ptr loc_75a2c2
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
