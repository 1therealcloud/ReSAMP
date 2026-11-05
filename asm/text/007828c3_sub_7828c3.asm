.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_782811:near
public sub_7828c3
public loc_7828db
public loc_7828dd
public loc_7828e3
.text segment byte public use32 'CODE'
sub_7828c3:
push esi
push 024h
mov esi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7828db
mov ecx, eax
call near ptr sub_782811
jmp short loc_7828dd
loc_7828db:
xor eax, eax
loc_7828dd:
test eax, eax
jne short loc_7828e3
pop esi
ret
loc_7828e3:
mov ecx, dword ptr [esi + 010h]
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [esi + 014h]
mov dword ptr [eax + 014h], ecx
mov ecx, dword ptr [esi + 018h]
mov dword ptr [eax + 018h], ecx
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [eax + 01Ch], ecx
mov ecx, dword ptr [esi + 020h]
mov dword ptr [eax + 020h], ecx
pop esi
ret
.text ends
end
