.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_782469:near
public sub_782588
public loc_7825a3
public loc_7825a5
public loc_7825da
public loc_7825ed
public loc_782600
public loc_782608
public loc_78260c
public loc_78260e
.text segment byte public use32 'CODE'
sub_782588:
push esi
push edi
push 030h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7825a3
mov ecx, eax
call near ptr sub_782469
mov esi, eax
jmp short loc_7825a5
loc_7825a3:
xor esi, esi
loc_7825a5:
test esi, esi
je short loc_782608
mov eax, dword ptr [edi + 010h]
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [edi + 020h]
mov dword ptr [esi + 020h], eax
mov eax, dword ptr [edi + 024h]
mov dword ptr [esi + 024h], eax
mov eax, dword ptr [edi + 028h]
mov dword ptr [esi + 028h], eax
mov eax, dword ptr [edi + 02Ch]
mov dword ptr [esi + 02Ch], eax
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
je short loc_7825da
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 014h], eax
je short loc_782600
loc_7825da:
mov ecx, dword ptr [edi + 018h]
test ecx, ecx
je short loc_7825ed
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 018h], eax
je short loc_782600
loc_7825ed:
mov ecx, dword ptr [edi + 01Ch]
test ecx, ecx
je short loc_78260c
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 01Ch], eax
jne short loc_78260c
loc_782600:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_782608:
xor eax, eax
jmp short loc_78260e
loc_78260c:
mov eax, esi
loc_78260e:
pop edi
pop esi
ret
.text ends
end
