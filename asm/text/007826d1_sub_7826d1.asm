.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_782612:near
public sub_7826d1
public loc_7826ec
public loc_7826ee
public loc_78270b
public loc_78271e
public loc_782726
public loc_78272a
public loc_78272c
.text segment byte public use32 'CODE'
sub_7826d1:
push esi
push edi
push 01Ch
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7826ec
mov ecx, eax
call near ptr sub_782612
mov esi, eax
jmp short loc_7826ee
loc_7826ec:
xor esi, esi
loc_7826ee:
test esi, esi
je short loc_782726
mov eax, dword ptr [edi + 010h]
mov dword ptr [esi + 010h], eax
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
je short loc_78270b
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 014h], eax
je short loc_78271e
loc_78270b:
mov ecx, dword ptr [edi + 018h]
test ecx, ecx
je short loc_78272a
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 018h], eax
jne short loc_78272a
loc_78271e:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_782726:
xor eax, eax
jmp short loc_78272c
loc_78272a:
mov eax, esi
loc_78272c:
pop edi
pop esi
ret
.text ends
end
