.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7e87b0
public loc_7e87e0
public loc_7e8800
public loc_7e8811
public loc_7e881f
public loc_7e8831
public loc_7e883a
public loc_7e8848
public loc_7e884f
public loc_7e8865
public loc_7e8875
public loc_7e887f
public loc_7e8892
.text segment byte public use32 'CODE'
sub_7e87b0:
push ecx
mov eax, dword ptr [esp + 0Ch]
push ebx
xor ecx, ecx
push esi
mov cx, word ptr [eax + 2]
push edi
xor edi, edi
mov dword ptr [esp + 0Ch], 0FFFFFFFFh
test ecx, ecx
mov edx, 7
mov esi, 4
jne short loc_7e87e0
mov edx, 08Ah
mov esi, 3
loc_7e87e0:
mov ebx, dword ptr [esp + 01Ch]
test ebx, ebx
mov word ptr [eax + ebx*4 + 6], 0FFFFh
jl near ptr loc_7e8892
inc ebx
push ebp
mov dword ptr [esp + 01Ch], ebx
mov ebx, dword ptr [esp + 018h]
lea ebp, [eax + 6]
loc_7e8800:
mov eax, ecx
xor ecx, ecx
mov cx, word ptr [ebp]
inc edi
cmp edi, edx
jge short loc_7e8811
cmp eax, ecx
je short loc_7e887f
loc_7e8811:
cmp edi, esi
jge short loc_7e881f
add word ptr [ebx + eax*4 + 0A74h], di
jmp short loc_7e884f
loc_7e881f:
test eax, eax
je short loc_7e883a
cmp eax, dword ptr [esp + 010h]
je short loc_7e8831
inc word ptr [ebx + eax*4 + 0A74h]
loc_7e8831:
inc word ptr [ebx + 0AB4h]
jmp short loc_7e884f
loc_7e883a:
cmp edi, 0Ah
jg short loc_7e8848
inc word ptr [ebx + 0AB8h]
jmp short loc_7e884f
loc_7e8848:
inc word ptr [ebx + 0ABCh]
loc_7e884f:
xor edi, edi
mov dword ptr [esp + 010h], eax
test ecx, ecx
jne short loc_7e8865
mov edx, 08Ah
mov esi, 3
jmp short loc_7e887f
loc_7e8865:
cmp eax, ecx
jne short loc_7e8875
mov edx, 6
mov esi, 3
jmp short loc_7e887f
loc_7e8875:
mov edx, 7
mov esi, 4
loc_7e887f:
mov eax, dword ptr [esp + 01Ch]
add ebp, 4
dec eax
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_7e8800
pop ebp
loc_7e8892:
pop edi
pop esi
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
