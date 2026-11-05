.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_7836c1:near
public sub_78376e
public loc_783789
public loc_78378b
public loc_7837a2
public loc_7837b5
public loc_7837bd
public loc_7837c1
public loc_7837c3
.text segment byte public use32 'CODE'
sub_78376e:
push esi
push edi
push 018h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_783789
mov ecx, eax
call near ptr sub_7836c1
mov esi, eax
jmp short loc_78378b
loc_783789:
xor esi, esi
loc_78378b:
test esi, esi
je short loc_7837bd
mov ecx, dword ptr [edi + 010h]
test ecx, ecx
je short loc_7837a2
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 010h], eax
je short loc_7837b5
loc_7837a2:
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
je short loc_7837c1
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 014h], eax
jne short loc_7837c1
loc_7837b5:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_7837bd:
xor eax, eax
jmp short loc_7837c3
loc_7837c1:
mov eax, esi
loc_7837c3:
pop edi
pop esi
ret
.text ends
end
