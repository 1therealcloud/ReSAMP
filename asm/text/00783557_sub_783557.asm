.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_783484:near
public sub_783557
public loc_783572
public loc_783574
public loc_78358b
public loc_78359e
public loc_7835b1
public loc_7835b9
public loc_7835bd
public loc_7835bf
.text segment byte public use32 'CODE'
sub_783557:
push esi
push edi
push 01Ch
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_783572
mov ecx, eax
call near ptr sub_783484
mov esi, eax
jmp short loc_783574
loc_783572:
xor esi, esi
loc_783574:
test esi, esi
je short loc_7835b9
mov ecx, dword ptr [edi + 010h]
test ecx, ecx
je short loc_78358b
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 010h], eax
je short loc_7835b1
loc_78358b:
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
je short loc_78359e
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 014h], eax
je short loc_7835b1
loc_78359e:
mov ecx, dword ptr [edi + 018h]
test ecx, ecx
je short loc_7835bd
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 018h], eax
jne short loc_7835bd
loc_7835b1:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_7835b9:
xor eax, eax
jmp short loc_7835bf
loc_7835bd:
mov eax, esi
loc_7835bf:
pop edi
pop esi
ret
.text ends
end
