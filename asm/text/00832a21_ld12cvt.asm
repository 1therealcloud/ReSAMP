.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CopyMan:near
extern __IsZeroMan:near
extern __RoundMan:near
extern __ShrMan:near
public __ld12cvt
public loc_832a82
public loc_832a8a
public loc_832aa7
public loc_832abd
public loc_832af9
public loc_832afd
public loc_832b25
public loc_832b39
public loc_832b3b
public loc_832b6a
public loc_832b74
.text segment byte public use32 'CODE'
__ld12cvt:
push ebp
mov ebp, esp
sub esp, 018h
mov eax, dword ptr [ebp + 8]
movzx ecx, word ptr [eax + 0Ah]
push ebx
push esi
mov esi, dword ptr [ebp + 010h]
push edi
mov edi, ecx
and ecx, 08000h
mov dword ptr [ebp + 8], ecx
mov ecx, dword ptr [eax + 6]
mov dword ptr [ebp - 0Ch], ecx
mov ecx, dword ptr [eax + 2]
movzx eax, word ptr [eax]
shl eax, 010h
and edi, 07FFFh
sub edi, 03FFFh
cmp edi, 0FFFFC001h
mov dword ptr [ebp - 4], eax
lea eax, [ebp - 0Ch]
mov dword ptr [ebp - 8], ecx
push eax
jne short loc_832a8a
xor ebx, ebx
call near ptr __IsZeroMan
test eax, eax
pop ecx
jne near ptr loc_832b39
lea edi, [ebp - 0Ch]
stosd
stosd
stosd
loc_832a82:
push 2
pop eax
jmp near ptr loc_832b3b
loc_832a8a:
lea eax, [ebp - 018h]
push eax
call near ptr __CopyMan
push dword ptr [esi + 8]
lea eax, [ebp - 0Ch]
push eax
call near ptr __RoundMan
add esp, 010h
test eax, eax
je short loc_832aa7
inc edi
loc_832aa7:
mov eax, dword ptr [esi + 4]
mov ecx, eax
sub ecx, dword ptr [esi + 8]
cmp edi, ecx
jge short loc_832abd
xor eax, eax
lea edi, [ebp - 0Ch]
stosd
stosd
stosd
jmp short loc_832af9
loc_832abd:
cmp edi, eax
jg short loc_832afd
sub eax, edi
mov edi, eax
lea eax, [ebp - 018h]
push eax
lea eax, [ebp - 0Ch]
push eax
call near ptr __CopyMan
lea eax, [ebp - 0Ch]
push edi
push eax
call near ptr __ShrMan
push dword ptr [esi + 8]
lea eax, [ebp - 0Ch]
push eax
call near ptr __RoundMan
mov eax, dword ptr [esi + 0Ch]
inc eax
push eax
lea eax, [ebp - 0Ch]
push eax
call near ptr __ShrMan
add esp, 020h
loc_832af9:
xor ebx, ebx
jmp short loc_832a82
loc_832afd:
cmp edi, dword ptr [esi]
push dword ptr [esi + 0Ch]
jl short loc_832b25
xor eax, eax
lea edi, [ebp - 0Ch]
stosd
stosd
stosd
or byte ptr [ebp - 9], 080h
lea eax, [ebp - 0Ch]
push eax
call near ptr __ShrMan
mov ebx, dword ptr [esi + 014h]
add ebx, dword ptr [esi]
pop ecx
xor eax, eax
pop ecx
inc eax
jmp short loc_832b3b
loc_832b25:
mov ebx, dword ptr [esi + 014h]
and byte ptr [ebp - 9], 07Fh
lea eax, [ebp - 0Ch]
push eax
add ebx, edi
call near ptr __ShrMan
pop ecx
pop ecx
loc_832b39:
xor eax, eax
loc_832b3b:
push 01Fh
pop ecx
sub ecx, dword ptr [esi + 0Ch]
mov esi, dword ptr [esi + 010h]
shl ebx, cl
mov ecx, dword ptr [ebp + 8]
neg ecx
sbb ecx, ecx
and ecx, 080000000h
or ebx, ecx
or ebx, dword ptr [ebp - 0Ch]
cmp esi, 040h
jne short loc_832b6a
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp - 8]
mov dword ptr [ecx + 4], ebx
mov dword ptr [ecx], edx
jmp short loc_832b74
loc_832b6a:
cmp esi, 020h
jne short loc_832b74
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [ecx], ebx
loc_832b74:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
