.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__IsBadWritePtr@8:byte
extern unk_c9c2dc:byte
extern unk_c9c2e0:byte
public ___sbh_heap_check
public loc_82ce78
public loc_82ce91
public loc_82ce93
public loc_82ce98
public loc_82ce9a
public loc_82ceda
public loc_82cedc
public loc_82cf1c
public loc_82cf38
public loc_82cf53
public loc_82cf61
public loc_82cf6a
public loc_82cfc0
public loc_82cfd8
public loc_82d016
public loc_82d028
public loc_82d03e
public loc_82d063
public loc_82d07f
public loc_82d08a
public loc_82d0c0
public loc_82d127
public loc_82d129
public loc_82d12f
public loc_82d133
public loc_82d137
public loc_82d13b
public loc_82d13f
public loc_82d143
public loc_82d147
public loc_82d14b
public loc_82d14f
public loc_82d153
public loc_82d157
public loc_82d15b
public loc_82d15f
public loc_82d163
.text segment byte public use32 'CODE'
___sbh_heap_check:
push ebp
mov ebp, esp
sub esp, 0138h
mov eax, dword ptr ds:[unk_c9c2dc]
lea eax, [eax + eax*4]
shl eax, 2
push eax
push dword ptr ds:[unk_c9c2e0]
call dword ptr ds:[__imp__IsBadWritePtr@8]
test eax, eax
je short loc_82ce78
or eax, 0FFFFFFFFh
leave
ret
loc_82ce78:
push ebx
mov ebx, dword ptr ds:[unk_c9c2e0]
push esi
push edi
xor edi, edi
cmp dword ptr ds:[unk_c9c2dc], edi
mov dword ptr [ebp - 034h], ebx
mov dword ptr [ebp - 01Ch], edi
jg short loc_82ce9a
loc_82ce91:
xor eax, eax
loc_82ce93:
pop edi
pop esi
pop ebx
leave
ret
loc_82ce98:
xor edi, edi
loc_82ce9a:
mov esi, dword ptr [ebx + 010h]
push 041C4h
push esi
call dword ptr ds:[__imp__IsBadWritePtr@8]
test eax, eax
jne near ptr loc_82d127
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [ebp - 8], eax
lea eax, [esi + 0144h]
mov dword ptr [ebp - 024h], eax
mov eax, dword ptr [ebx + 8]
add esi, 0C4h
mov dword ptr [ebp - 020h], eax
mov dword ptr [ebp - 010h], edi
mov dword ptr [ebp - 014h], edi
mov dword ptr [ebp - 0Ch], edi
mov dword ptr [ebp - 038h], esi
jmp short loc_82cedc
loc_82ceda:
xor edi, edi
loc_82cedc:
mov dword ptr [ebp - 028h], edi
mov dword ptr [ebp - 018h], edi
mov dword ptr [ebp - 4], edi
push 040h
xor eax, eax
cmp dword ptr [ebp - 020h], eax
pop ecx
lea edi, [ebp - 0138h]
rep stosd
jl near ptr loc_82d0c0
push 08000h
push dword ptr [ebp - 8]
call dword ptr ds:[__imp__IsBadWritePtr@8]
test eax, eax
jne near ptr loc_82d12f
mov edx, dword ptr [ebp - 8]
xor ebx, ebx
add edx, 0FFCh
loc_82cf1c:
cmp dword ptr [edx - 0FF4h], -1
lea esi, [edx - 0FF0h]
jne near ptr loc_82d13f
cmp dword ptr [edx], -1
jne near ptr loc_82d13f
loc_82cf38:
mov ecx, dword ptr [esi]
test cl, 1
mov edi, ecx
je short loc_82cf53
dec ecx
cmp ecx, 0400h
jg near ptr loc_82d133
inc dword ptr [ebp - 4]
jmp short loc_82cf6a
loc_82cf53:
mov eax, ecx
sar eax, 4
dec eax
cmp eax, 03Fh
jle short loc_82cf61
push 03Fh
pop eax
loc_82cf61:
lea eax, [ebp + eax*4 - 0138h]
inc dword ptr [eax]
loc_82cf6a:
cmp ecx, 010h
jl near ptr loc_82d13b
test cl, 0Fh
jne near ptr loc_82d13b
cmp ecx, 0FF0h
jg near ptr loc_82d13b
lea eax, [ecx + esi*1]
cmp dword ptr [eax - 4], edi
jne near ptr loc_82d137
mov esi, eax
cmp esi, edx
jb short loc_82cf38
jne near ptr loc_82d137
add edx, 01000h
inc ebx
cmp ebx, 8
jl near ptr loc_82cf1c
mov eax, dword ptr [ebp - 4]
mov edi, dword ptr [ebp - 024h]
cmp dword ptr [edi], eax
jne near ptr loc_82d143
xor esi, esi
loc_82cfc0:
and dword ptr [ebp - 4], 0
lea ebx, [edi + 8]
mov eax, dword ptr [ebx - 4]
cmp eax, edi
mov dword ptr [ebp - 02Ch], edi
mov dword ptr [ebp - 030h], ebx
je near ptr loc_82d08a
loc_82cfd8:
mov ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr [ebp + esi*4 - 0138h]
je short loc_82d063
mov ecx, dword ptr [ebp - 8]
cmp eax, ecx
jb near ptr loc_82d153
add ecx, 08000h
cmp eax, ecx
jae near ptr loc_82d153
mov ecx, eax
and ecx, 0FFFFF000h
add ecx, 0Ch
lea edx, [ecx + 0FF0h]
cmp ecx, edx
je near ptr loc_82d147
loc_82d016:
cmp ecx, eax
je short loc_82d028
mov ebx, dword ptr [ecx]
and ebx, 0FFFFFFFEh
add ecx, ebx
cmp ecx, edx
mov ebx, dword ptr [ebp - 030h]
jne short loc_82d016
loc_82d028:
cmp ecx, edx
je near ptr loc_82d147
mov ecx, dword ptr [eax]
sar ecx, 4
dec ecx
cmp ecx, 03Fh
jle short loc_82d03e
push 03Fh
pop ecx
loc_82d03e:
cmp ecx, esi
jne near ptr loc_82d14b
mov ecx, dword ptr [ebp - 02Ch]
cmp dword ptr [eax + 8], ecx
jne near ptr loc_82d14f
inc dword ptr [ebp - 4]
mov dword ptr [ebp - 02Ch], eax
mov eax, dword ptr [eax + 4]
cmp eax, edi
jne near ptr loc_82cfd8
loc_82d063:
cmp dword ptr [ebp - 4], 0
je short loc_82d08a
cmp esi, 020h
mov eax, 080000000h
jge short loc_82d07f
mov ecx, esi
shr eax, cl
or dword ptr [ebp - 028h], eax
or dword ptr [ebp - 010h], eax
jmp short loc_82d08a
loc_82d07f:
lea ecx, [esi - 020h]
shr eax, cl
or dword ptr [ebp - 018h], eax
or dword ptr [ebp - 014h], eax
loc_82d08a:
mov eax, dword ptr [ebp - 02Ch]
cmp dword ptr [eax + 4], edi
jne near ptr loc_82d15b
mov ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr [ebp + esi*4 - 0138h]
jne near ptr loc_82d15b
cmp dword ptr [ebx], eax
jne near ptr loc_82d157
inc esi
cmp esi, 040h
mov edi, ebx
jl near ptr loc_82cfc0
mov esi, dword ptr [ebp - 038h]
mov ebx, dword ptr [ebp - 034h]
loc_82d0c0:
mov eax, dword ptr [ebp - 028h]
cmp eax, dword ptr [esi - 080h]
jne near ptr loc_82d15f
mov eax, dword ptr [ebp - 018h]
cmp eax, dword ptr [esi]
jne near ptr loc_82d15f
add dword ptr [ebp - 8], 08000h
add dword ptr [ebp - 024h], 0204h
shl dword ptr [ebp - 020h], 1
inc dword ptr [ebp - 0Ch]
add esi, 4
cmp dword ptr [ebp - 0Ch], 020h
mov dword ptr [ebp - 038h], esi
jl near ptr loc_82ceda
mov eax, dword ptr [ebp - 010h]
cmp eax, dword ptr [ebx]
jne short loc_82d163
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [ebx + 4]
jne short loc_82d163
add ebx, 014h
inc dword ptr [ebp - 01Ch]
mov eax, dword ptr [ebp - 01Ch]
cmp eax, dword ptr ds:[unk_c9c2dc]
mov dword ptr [ebp - 034h], ebx
jl near ptr loc_82ce98
jmp near ptr loc_82ce91
loc_82d127:
push -2
loc_82d129:
pop eax
jmp near ptr loc_82ce93
loc_82d12f:
push -4
jmp short loc_82d129
loc_82d133:
push -6
jmp short loc_82d129
loc_82d137:
push -8
jmp short loc_82d129
loc_82d13b:
push -7
jmp short loc_82d129
loc_82d13f:
push -5
jmp short loc_82d129
loc_82d143:
push -9
jmp short loc_82d129
loc_82d147:
push -0Bh
jmp short loc_82d129
loc_82d14b:
push -0Ch
jmp short loc_82d129
loc_82d14f:
push -0Dh
jmp short loc_82d129
loc_82d153:
push -0Ah
jmp short loc_82d129
loc_82d157:
push -0Fh
jmp short loc_82d129
loc_82d15b:
push -0Eh
jmp short loc_82d129
loc_82d15f:
push -010h
jmp short loc_82d129
loc_82d163:
push -011h
jmp short loc_82d129
.text ends
end
