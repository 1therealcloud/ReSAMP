.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public sub_77f381
public loc_77f3ac
public loc_77f3ca
public loc_77f3d0
public loc_77f3fc
public loc_77f400
.text segment byte public use32 'CODE'
sub_77f381:
push ebp
mov ebp, esp
push ebx
push esi
mov esi, dword ptr [ebp + 8]
movzx eax, word ptr [esi + 4]
movzx edx, word ptr [esi + 6]
shl eax, 0Ch
add eax, edx
movzx edx, word ptr [esi + 8]
shl eax, 0Ch
push edi
add eax, edx
push 0Bh
cdq
pop edi
idiv edi
lea ebx, [ecx + edx*4 + 010h]
jmp short loc_77f3d0
loc_77f3ac:
mov eax, dword ptr [ebx]
push 5
mov edi, esi
pop ecx
mov esi, eax
xor edx, edx
repe cmpsd
jne short loc_77f3ca
mov edi, dword ptr [ebp + 0Ch]
push 4
pop ecx
lea esi, [eax + 014h]
xor edx, edx
repe cmpsd
je short loc_77f3fc
loc_77f3ca:
mov esi, dword ptr [ebp + 8]
lea ebx, [eax + 024h]
loc_77f3d0:
cmp dword ptr [ebx], 0
jne short loc_77f3ac
push 028h
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebx], eax
je short loc_77f400
push 5
mov edi, eax
pop ecx
rep movsd
mov edi, dword ptr [ebx]
mov esi, dword ptr [ebp + 0Ch]
add edi, 014h
movsd
movsd
movsd
movsd
mov eax, dword ptr [ebx]
and dword ptr [eax + 024h], 0
loc_77f3fc:
mov eax, dword ptr [ebx]
neg eax
loc_77f400:
pop edi
pop esi
pop ebx
pop ebp
ret 8
.text ends
end
