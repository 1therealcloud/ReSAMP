.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErrorU:byte
extern sub_79227b:near
public sub_7925f1
public loc_792629
public loc_792631
public loc_79263d
public loc_792643
public loc_79264b
public loc_792653
public loc_79266d
public loc_792675
public loc_79267c
.text segment byte public use32 'CODE'
sub_7925f1:
push ebp
mov ebp, esp
push esi
mov esi, dword ptr [ebp + 8]
test esi, esi
push edi
mov edi, ecx
je short loc_79267c
mov eax, dword ptr [esi + 4]
dec eax
je short loc_792653
sub eax, 4
je short loc_79264b
dec eax
dec eax
je short loc_792643
dec eax
je short loc_792631
dec eax
dec eax
je short loc_792629
push offset aInternalErrorU
push 0
push 0
push edi
call near ptr sub_79227b
add esp, 010h
jmp short loc_79267c
loc_792629:
push dword ptr [ebp + 0Ch]
push dword ptr [esi + 020h]
jmp short loc_792675
loc_792631:
cmp dword ptr [ebp + 0Ch], 0
je short loc_79263d
or byte ptr [esi + 021h], 2
jmp short loc_79267c
loc_79263d:
and byte ptr [esi + 021h], 0FDh
jmp short loc_79267c
loc_792643:
push dword ptr [ebp + 0Ch]
push dword ptr [esi + 010h]
jmp short loc_792675
loc_79264b:
push dword ptr [ebp + 0Ch]
push dword ptr [esi + 018h]
jmp short loc_792675
loc_792653:
cmp dword ptr [esi + 4], 1
jne short loc_79266d
push dword ptr [ebp + 0Ch]
mov ecx, edi
push dword ptr [esi + 8]
call near ptr sub_7925f1
mov esi, dword ptr [esi + 0Ch]
test esi, esi
jne short loc_792653
loc_79266d:
test esi, esi
je short loc_79267c
push dword ptr [ebp + 0Ch]
push esi
loc_792675:
mov ecx, edi
call near ptr sub_7925f1
loc_79267c:
pop edi
xor eax, eax
pop esi
pop ebp
ret 8
.text ends
end
