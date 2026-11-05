.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c24:byte
public sub_61c650
public loc_61c69c
public loc_61c6ac
public loc_61c6af
public loc_61c6e1
public loc_61c6f9
public loc_61c708
public loc_61c718
public loc_61c71f
public loc_61c72b
.text segment byte public use32 'CODE'
sub_61c650:
cmp byte ptr [ecx + 027h], 2
push ebx
push ebp
jne near ptr loc_61c718
mov ebp, dword ptr [ecx + 01Ch]
test ebp, ebp
je near ptr loc_61c718
test byte ptr [ebp + 02Eh], 1
jne near ptr loc_61c718
fld dword ptr [ebp + 020h]
mov eax, dword ptr [ebp + 014h]
fld dword ptr [eax + 010h]
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_61c718
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [edx + 014h]
push esi
xor bl, bl
test eax, eax
push edi
lea esi, [eax + 030h]
jne short loc_61c69c
lea esi, [edx + 4]
loc_61c69c:
mov edi, dword ptr [esp + 018h]
mov edx, dword ptr [edi + 014h]
test edx, edx
je short loc_61c6ac
add edx, 030h
jmp short loc_61c6af
loc_61c6ac:
lea edx, [edi + 4]
loc_61c6af:
fld dword ptr [edx]
pop edi
fsub dword ptr [esi]
fld dword ptr [edx + 4]
fsub dword ptr [esi + 4]
fld dword ptr [edx + 8]
fsub dword ptr [esi + 8]
pop esi
fmul dword ptr [eax + 018h]
fxch st(1)
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 5
jp short loc_61c6e1
mov bl, 1
loc_61c6e1:
mov dl, byte ptr [esp + 014h]
cmp dl, 8
je short loc_61c6f9
cmp dl, 0Ah
je short loc_61c6f9
cmp dl, 0Bh
je short loc_61c6f9
cmp dl, 0Ch
jne short loc_61c708
loc_61c6f9:
mov al, byte ptr [ecx + 024h]
cmp al, 8
jl short loc_61c718
cmp al, 0Ch
jg short loc_61c718
cmp al, 9
je short loc_61c718
loc_61c708:
cmp dl, 9
jne short loc_61c71f
mov al, byte ptr [ecx + 024h]
cmp al, 8
jl short loc_61c718
cmp al, 0Ch
jle short loc_61c72b
loc_61c718:
pop ebp
xor al, al
pop ebx
ret 010h
loc_61c71f:
cmp dl, 7
jne short loc_61c72b
cmp byte ptr [esp + 018h], 1
je short loc_61c718
loc_61c72b:
test bl, bl
jne short loc_61c718
or byte ptr [ebp + 02Eh], 1
pop ebp
mov al, 1
pop ebx
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
