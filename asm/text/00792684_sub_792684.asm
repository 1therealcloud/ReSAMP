.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aDuplicateUsage:byte
extern aSyntaxError:byte
extern sub_781f55:near
extern sub_7920ae:near
extern sub_7921dc:near
public sub_792684
public loc_7926b5
public loc_7926df
public loc_792706
public loc_792708
.text segment byte public use32 'CODE'
sub_792684:
push ebp
mov ebp, esp
push ecx
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
mov esi, dword ptr [ebp + 0Ch]
mov eax, dword ptr [esi + 010h]
test dword ptr [ebx + 010h], eax
push edi
mov edi, ecx
mov dword ptr [ebp - 4], edi
je short loc_7926b5
push offset aDuplicateUsage
push 0BE8h
lea eax, [edi + 020h]
push eax
push edi
call near ptr sub_7921dc
add esp, 010h
loc_7926b5:
cmp dword ptr [ebx + 014h], 0
je short loc_7926df
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_7926df
push 8
pop ecx
push offset aSyntaxError
push dword ptr [ebp - 4]
lea esi, [eax + 010h]
add edi, 020h
rep movsd
call near ptr sub_7920ae
mov esi, dword ptr [ebp + 0Ch]
pop ecx
pop ecx
loc_7926df:
mov eax, dword ptr [esi + 010h]
or dword ptr [ebx + 010h], eax
cmp dword ptr [ebx + 014h], 0
jne short loc_792706
mov esi, dword ptr [esi + 014h]
test esi, esi
je short loc_792706
push esi
call near ptr sub_781f55
test eax, eax
mov dword ptr [ebx + 014h], eax
jne short loc_792706
mov eax, 08007000Eh
jmp short loc_792708
loc_792706:
xor eax, eax
loc_792708:
pop edi
pop esi
pop ebx
leave
ret 8
.text ends
end
