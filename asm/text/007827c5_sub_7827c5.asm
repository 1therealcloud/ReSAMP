.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_782733:near
public sub_7827c5
public loc_7827e0
public loc_7827e2
public loc_782807
public loc_78280b
public loc_78280d
.text segment byte public use32 'CODE'
sub_7827c5:
push esi
push edi
push 018h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7827e0
mov ecx, eax
call near ptr sub_782733
mov esi, eax
jmp short loc_7827e2
loc_7827e0:
xor esi, esi
loc_7827e2:
test esi, esi
je short loc_782807
mov eax, dword ptr [edi + 014h]
mov dword ptr [esi + 014h], eax
mov ecx, dword ptr [edi + 010h]
test ecx, ecx
je short loc_78280b
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 010h], eax
jne short loc_78280b
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_782807:
xor eax, eax
jmp short loc_78280d
loc_78280b:
mov eax, esi
loc_78280d:
pop edi
pop esi
ret
.text ends
end
