.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __ShrMan
public loc_8329d4
public loc_832a04
public loc_832a10
public loc_832a14
.text segment byte public use32 'CODE'
__ShrMan:
push ebp
mov ebp, esp
sub esp, 0Ch
mov eax, dword ptr [ebp + 0Ch]
push ebx
push esi
push edi
push 020h
pop esi
cdq
mov ecx, esi
idiv ecx
mov ebx, dword ptr [ebp + 8]
or edi, 0FFFFFFFFh
mov dword ptr [ebp + 0Ch], esi
mov ecx, edx
shl edi, cl
mov dword ptr [ebp - 8], eax
xor eax, eax
sub dword ptr [ebp + 0Ch], edx
not edi
mov dword ptr [ebp - 4], eax
loc_8329d4:
mov esi, dword ptr [ebx + eax*4]
mov ecx, esi
and ecx, edi
mov dword ptr [ebp - 0Ch], ecx
mov ecx, edx
shr esi, cl
mov ecx, dword ptr [ebp + 0Ch]
or esi, dword ptr [ebp - 4]
mov dword ptr [ebx + eax*4], esi
mov esi, dword ptr [ebp - 0Ch]
shl esi, cl
inc eax
cmp eax, 3
mov dword ptr [ebp - 4], esi
jl short loc_8329d4
push 2
pop eax
mov ecx, eax
sub ecx, dword ptr [ebp - 8]
lea ecx, [ebx + ecx*4]
loc_832a04:
cmp eax, dword ptr [ebp - 8]
jl short loc_832a10
mov edx, dword ptr [ecx]
mov dword ptr [ebx + eax*4], edx
jmp short loc_832a14
loc_832a10:
and dword ptr [ebx + eax*4], 0
loc_832a14:
dec eax
sub ecx, 4
test eax, eax
jge short loc_832a04
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
