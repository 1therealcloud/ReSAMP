.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_793067
public loc_79306f
public loc_79308e
public loc_7930ae
public loc_7930b3
public loc_7930be
public loc_7930c8
public loc_7930d0
public loc_7930d2
public loc_7930d7
public loc_7930d9
.text segment byte public use32 'CODE'
sub_793067:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov ebx, ecx
loc_79306f:
test esi, esi
je short loc_7930d7
mov eax, dword ptr [esi + 4]
cmp eax, 1
jne short loc_79308e
push dword ptr [esi + 8]
mov ecx, ebx
call near ptr sub_793067
test eax, eax
jne short loc_7930d2
mov esi, dword ptr [esi + 0Ch]
jmp short loc_79306f
loc_79308e:
cmp eax, 0Dh
je short loc_7930b3
cmp eax, 0Ch
jne short loc_7930d7
mov eax, dword ptr [esi + 01Ch]
cmp eax, 017h
jg short loc_7930c8
cmp eax, 016h
jge short loc_7930ae
test eax, eax
jl short loc_7930d2
cmp eax, 1
jg short loc_7930be
loc_7930ae:
mov esi, dword ptr [esi + 020h]
jmp short loc_79306f
loc_7930b3:
xor eax, eax
cmp dword ptr [esi + 010h], 6
setne al
jmp short loc_7930d9
loc_7930be:
cmp eax, 013h
jle short loc_7930d2
cmp eax, 015h
jmp short loc_7930d0
loc_7930c8:
cmp eax, 019h
jl short loc_7930d2
cmp eax, 01Ah
loc_7930d0:
jle short loc_7930d7
loc_7930d2:
xor eax, eax
inc eax
jmp short loc_7930d9
loc_7930d7:
xor eax, eax
loc_7930d9:
pop esi
pop ebx
ret 4
.text ends
end
