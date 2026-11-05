.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_470510
public loc_470544
public loc_47055a
public loc_47055e
public loc_470575
public loc_470579
public loc_47058f
public loc_470593
public loc_4705aa
public loc_4705ae
public loc_4705c5
public loc_4705c9
public loc_470604
.text segment byte public use32 'CODE'
sub_470510:
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 018h]
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
mov eax, ecx
push edi
mov edi, dword ptr [esp + 028h]
mov dword ptr [esp + 018h], eax
or esi, 0FFFFFFFFh
mov dword ptr [esp + 010h], 0
mov edx, 2
add eax, 4
mov dword ptr [esp + 014h], 0Fh
loc_470544:
cmp dword ptr [eax - 4], ebp
jne short loc_47055e
movzx ecx, word ptr [eax + 4]
cmp ecx, ebx
jne short loc_47055e
cmp dword ptr [eax], edi
jne short loc_47055a
lea esi, [edx - 2]
jmp short loc_47055e
loc_47055a:
inc dword ptr [esp + 010h]
loc_47055e:
cmp dword ptr [eax + 8], ebp
jne short loc_470579
movzx ecx, word ptr [eax + 010h]
cmp ecx, ebx
jne short loc_470579
cmp dword ptr [eax + 0Ch], edi
jne short loc_470575
lea esi, [edx - 1]
jmp short loc_470579
loc_470575:
inc dword ptr [esp + 010h]
loc_470579:
cmp dword ptr [eax + 014h], ebp
jne short loc_470593
movzx ecx, word ptr [eax + 01Ch]
cmp ecx, ebx
jne short loc_470593
cmp dword ptr [eax + 018h], edi
jne short loc_47058f
mov esi, edx
jmp short loc_470593
loc_47058f:
inc dword ptr [esp + 010h]
loc_470593:
cmp dword ptr [eax + 020h], ebp
jne short loc_4705ae
movzx ecx, word ptr [eax + 028h]
cmp ecx, ebx
jne short loc_4705ae
cmp dword ptr [eax + 024h], edi
jne short loc_4705aa
lea esi, [edx + 1]
jmp short loc_4705ae
loc_4705aa:
inc dword ptr [esp + 010h]
loc_4705ae:
cmp dword ptr [eax + 02Ch], ebp
jne short loc_4705c9
movzx ecx, word ptr [eax + 034h]
cmp ecx, ebx
jne short loc_4705c9
cmp dword ptr [eax + 030h], edi
jne short loc_4705c5
lea esi, [edx + 2]
jmp short loc_4705c9
loc_4705c5:
inc dword ptr [esp + 010h]
loc_4705c9:
mov ecx, dword ptr [esp + 014h]
add edx, 5
add eax, 03Ch
dec ecx
mov dword ptr [esp + 014h], ecx
jne near ptr loc_470544
push eax
mov eax, 0FFFFFFFFh
cmp esi, eax
lea ecx, [ecx]
pop eax
je short loc_470604
mov eax, dword ptr [esp + 018h]
lea edx, [esi + esi*2]
lea eax, [eax + edx*4]
xor ecx, ecx
mov dword ptr [eax], 0FFFFFFFFh
mov word ptr [eax + 8], cx
mov dword ptr [eax + 4], ecx
loc_470604:
mov edx, dword ptr [esp + 010h]
pop edi
xor ecx, ecx
cmp ecx, edx
pop esi
sbb al, al
pop ebp
inc al
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
