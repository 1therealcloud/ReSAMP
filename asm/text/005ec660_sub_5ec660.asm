.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5ec660
public loc_5ec67a
public loc_5ec682
public loc_5ec688
public loc_5ec69e
public loc_5ec6a2
public loc_5ec6aa
public loc_5ec6c1
public loc_5ec6c9
public loc_5ec6d4
public loc_5ec6dc
public loc_5ec6f0
public loc_5ec70f
public loc_5ec718
public loc_5ec724
public loc_5ec728
public loc_5ec731
.text segment byte public use32 'CODE'
sub_5ec660:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 014h]
test edi, edi
je short loc_5ec6a2
mov ebx, dword ptr [esp + 018h]
mov ecx, dword ptr [ebx + 4]
test ecx, ecx
jne short loc_5ec67a
xor eax, eax
jmp short loc_5ec682
loc_5ec67a:
mov eax, dword ptr [ebx + 8]
sub eax, ecx
sar eax, 2
loc_5ec682:
xor edx, edx
test eax, eax
jle short loc_5ec6a2
loc_5ec688:
mov esi, dword ptr [ecx]
cmp esi, edi
je short loc_5ec69e
inc edx
add ecx, 4
cmp edx, eax
jl short loc_5ec688
xor al, al
pop edi
pop esi
pop ebx
ret 0Ch
loc_5ec69e:
test esi, esi
jne short loc_5ec6aa
loc_5ec6a2:
xor al, al
pop edi
pop esi
pop ebx
ret 0Ch
loc_5ec6aa:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 014h]
mov eax, dword ptr [esi + 020h]
test eax, eax
jne short loc_5ec6c1
xor ecx, ecx
jmp short loc_5ec6c9
loc_5ec6c1:
mov ecx, dword ptr [esi + 024h]
sub ecx, eax
sar ecx, 2
loc_5ec6c9:
mov edx, dword ptr [esi + 010h]
test edx, edx
jne short loc_5ec6d4
xor eax, eax
jmp short loc_5ec6dc
loc_5ec6d4:
mov eax, dword ptr [esi + 014h]
sub eax, edx
sar eax, 2
loc_5ec6dc:
add eax, ecx
test eax, eax
jne short loc_5ec731
mov ecx, dword ptr [ebx + 4]
mov edx, dword ptr [ebx + 8]
cmp ecx, edx
je short loc_5ec728
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5ec6f0:
cmp dword ptr [ecx], esi
je short loc_5ec70f
mov eax, dword ptr [ebx + 8]
add ecx, 4
cmp ecx, eax
jne short loc_5ec6f0
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx + 4]
mov al, 1
pop edi
pop esi
pop ebx
ret 0Ch
loc_5ec70f:
lea eax, [ecx + 4]
cmp eax, edx
je short loc_5ec724
sub ecx, eax
loc_5ec718:
mov edi, dword ptr [eax]
mov dword ptr [ecx + eax*1], edi
add eax, 4
cmp eax, edx
jne short loc_5ec718
loc_5ec724:
add dword ptr [ebx + 8], -4
loc_5ec728:
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx + 4]
loc_5ec731:
pop edi
pop esi
mov al, 1
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
