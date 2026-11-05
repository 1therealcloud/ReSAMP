.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c09860:byte
extern unk_c09864:byte
public sub_5ec500
public loc_5ec510
public loc_5ec526
public loc_5ec533
public loc_5ec53f
public loc_5ec547
public loc_5ec561
public loc_5ec576
public loc_5ec580
public loc_5ec592
public loc_5ec59b
.text segment byte public use32 'CODE'
sub_5ec500:
mov eax, dword ptr [ecx + 030h]
push ebx
push esi
xor esi, esi
test eax, eax
push edi
jne short loc_5ec510
xor edx, edx
jmp short loc_5ec526
loc_5ec510:
mov edx, dword ptr [ecx + 034h]
sub edx, eax
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_5ec526:
xor eax, eax
test edx, edx
jle short loc_5ec53f
mov edi, dword ptr [ecx + 030h]
mov ecx, dword ptr [esp + 010h]
loc_5ec533:
cmp dword ptr [edi], ecx
je short loc_5ec547
inc eax
add edi, 014h
cmp eax, edx
jl short loc_5ec533
loc_5ec53f:
mov eax, esi
pop edi
pop esi
pop ebx
ret 4
loc_5ec547:
mov cl, byte ptr [edi + 010h]
test cl, cl
mov eax, dword ptr [edi + 4]
jne short loc_5ec59b
mov edx, dword ptr ds:[unk_c09860]
mov esi, dword ptr ds:[unk_c09864]
cmp edx, esi
je short loc_5ec59b
loc_5ec561:
cmp dword ptr [edx], eax
je short loc_5ec576
add edx, 4
cmp edx, esi
jne short loc_5ec561
mov byte ptr [edi + 010h], 1
pop edi
pop esi
pop ebx
ret 4
loc_5ec576:
lea ecx, [edx + 4]
cmp ecx, esi
je short loc_5ec592
sub edx, ecx
nop
loc_5ec580:
mov ebx, dword ptr [ecx]
mov dword ptr [edx + ecx*1], ebx
add ecx, 4
cmp ecx, esi
jne short loc_5ec580
mov esi, dword ptr ds:[unk_c09864]
loc_5ec592:
sub esi, 4
mov dword ptr ds:[unk_c09864], esi
loc_5ec59b:
mov byte ptr [edi + 010h], 1
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
