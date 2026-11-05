.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErrorU:byte
extern sub_79227b:near
public sub_79279c
public loc_7927a4
public loc_7927c3
public loc_7927d8
public loc_7927dd
public loc_7927e2
public loc_7927e7
public loc_7927fb
public loc_792807
public loc_792809
.text segment byte public use32 'CODE'
sub_79279c:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
loc_7927a4:
test esi, esi
je short loc_7927e2
mov eax, dword ptr [esi + 4]
cmp eax, 1
jne short loc_7927c3
push dword ptr [esi + 8]
mov ecx, edi
call near ptr sub_79279c
test eax, eax
je short loc_792807
mov esi, dword ptr [esi + 0Ch]
jmp short loc_7927a4
loc_7927c3:
sub eax, 5
je short loc_7927dd
dec eax
dec eax
je short loc_7927d8
dec eax
je short loc_7927fb
dec eax
dec eax
jne short loc_7927e7
mov esi, dword ptr [esi + 020h]
jmp short loc_7927a4
loc_7927d8:
mov esi, dword ptr [esi + 010h]
jmp short loc_7927a4
loc_7927dd:
mov esi, dword ptr [esi + 018h]
jmp short loc_7927a4
loc_7927e2:
xor eax, eax
inc eax
jmp short loc_792809
loc_7927e7:
push offset aInternalErrorU
push 0
push 0
push edi
call near ptr sub_79227b
add esp, 010h
jmp short loc_792807
loc_7927fb:
mov esi, dword ptr [esi + 010h]
test esi, esi
jl short loc_792807
cmp esi, 2
jle short loc_7927e2
loc_792807:
xor eax, eax
loc_792809:
pop edi
pop esi
ret 4
.text ends
end
