.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strcasecmp:near
public _TranslateName
public loc_8305f6
public loc_830628
public loc_830630
public loc_830633
public loc_830638
public loc_83063a
.text segment byte public use32 'CODE'
_TranslateName:
push ebp
mov ebp, esp
xor eax, eax
push ebx
xor ebx, ebx
inc eax
cmp dword ptr [ebp + 0Ch], ebx
jl short loc_83063a
push esi
push edi
loc_8305f6:
test eax, eax
je short loc_830638
mov eax, dword ptr [ebp + 0Ch]
add eax, ebx
cdq
sub eax, edx
mov esi, eax
mov eax, dword ptr [ebp + 8]
sar esi, 1
lea edi, [eax + esi*8]
push dword ptr [edi]
mov eax, dword ptr [ebp + 010h]
push dword ptr [eax]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_830628
mov ecx, dword ptr [ebp + 010h]
add edi, 4
mov dword ptr [ecx], edi
jmp short loc_830633
loc_830628:
jge short loc_830630
dec esi
mov dword ptr [ebp + 0Ch], esi
jmp short loc_830633
loc_830630:
lea ebx, [esi + 1]
loc_830633:
cmp ebx, dword ptr [ebp + 0Ch]
jle short loc_8305f6
loc_830638:
pop edi
pop esi
loc_83063a:
xor ecx, ecx
test eax, eax
sete cl
pop ebx
mov eax, ecx
pop ebp
ret
.text ends
end
