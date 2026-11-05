.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __IncMan:near
extern __ZeroTail:near
public __RoundMan
public loc_832940
public loc_832943
public loc_83295e
.text segment byte public use32 'CODE'
__RoundMan:
push ebp
mov ebp, esp
push ecx
and dword ptr [ebp - 4], 0
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 0Ch]
dec edi
push 020h
lea eax, [edi + 1]
pop ecx
cdq
idiv ecx
push 01Fh
pop esi
sub esi, edx
xor edx, edx
inc edx
mov ecx, esi
shl edx, cl
mov ebx, eax
mov eax, dword ptr [ebp + 8]
test dword ptr [eax + ebx*4], edx
je short loc_832943
lea ecx, [edi + 1]
push ecx
push eax
call near ptr __ZeroTail
test eax, eax
pop ecx
pop ecx
jne short loc_832940
push edi
push dword ptr [ebp + 8]
call near ptr __IncMan
pop ecx
pop ecx
mov dword ptr [ebp - 4], eax
loc_832940:
mov eax, dword ptr [ebp + 8]
loc_832943:
or edx, 0FFFFFFFFh
mov ecx, esi
shl edx, cl
push 3
pop ecx
and dword ptr [eax + ebx*4], edx
inc ebx
cmp ebx, ecx
jge short loc_83295e
lea edi, [eax + ebx*4]
sub ecx, ebx
xor eax, eax
rep stosd
loc_83295e:
mov eax, dword ptr [ebp - 4]
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
