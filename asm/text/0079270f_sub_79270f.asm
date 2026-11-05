.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErrorU:byte
extern sub_79227b:near
public sub_79270f
public loc_792717
public loc_792736
public loc_79274b
public loc_792750
public loc_792755
public loc_79275a
public loc_79276c
public loc_792770
public loc_792778
.text segment byte public use32 'CODE'
sub_79270f:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, ecx
loc_792717:
test esi, esi
je short loc_79276c
mov eax, dword ptr [esi + 4]
cmp eax, 1
jne short loc_792736
push dword ptr [esi + 8]
mov ecx, edi
call near ptr sub_79270f
test eax, eax
jne short loc_792755
mov esi, dword ptr [esi + 0Ch]
jmp short loc_792717
loc_792736:
sub eax, 5
je short loc_792750
dec eax
dec eax
je short loc_79274b
dec eax
je short loc_792770
dec eax
dec eax
jne short loc_79275a
mov esi, dword ptr [esi + 020h]
jmp short loc_792717
loc_79274b:
mov esi, dword ptr [esi + 010h]
jmp short loc_792717
loc_792750:
mov esi, dword ptr [esi + 018h]
jmp short loc_792717
loc_792755:
xor eax, eax
inc eax
jmp short loc_792778
loc_79275a:
push offset aInternalErrorU
push 0
push 0
push edi
call near ptr sub_79227b
add esp, 010h
loc_79276c:
xor eax, eax
jmp short loc_792778
loc_792770:
mov eax, dword ptr [esi + 020h]
and eax, 0200h
loc_792778:
pop edi
pop esi
ret 4
.text ends
end
