.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_782904:near
public sub_782ac5
public loc_782ae0
public loc_782ae2
public loc_782b1b
public loc_782b2e
public loc_782b41
public loc_782b54
public loc_782b67
public loc_782b7a
public loc_782b8d
public loc_782b95
public loc_782b99
public loc_782b9b
.text segment byte public use32 'CODE'
sub_782ac5:
push esi
push edi
push 040h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_782ae0
mov ecx, eax
call near ptr sub_782904
mov esi, eax
jmp short loc_782ae2
loc_782ae0:
xor esi, esi
loc_782ae2:
test esi, esi
je near ptr loc_782b95
mov eax, dword ptr [edi + 010h]
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [edi + 014h]
mov dword ptr [esi + 014h], eax
mov eax, dword ptr [edi + 018h]
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [edi + 038h]
mov dword ptr [esi + 038h], eax
mov eax, dword ptr [edi + 03Ch]
mov dword ptr [esi + 03Ch], eax
mov ecx, dword ptr [edi + 01Ch]
test ecx, ecx
je short loc_782b1b
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 01Ch], eax
je short loc_782b8d
loc_782b1b:
mov ecx, dword ptr [edi + 020h]
test ecx, ecx
je short loc_782b2e
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 020h], eax
je short loc_782b8d
loc_782b2e:
mov ecx, dword ptr [edi + 024h]
test ecx, ecx
je short loc_782b41
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 024h], eax
je short loc_782b8d
loc_782b41:
mov ecx, dword ptr [edi + 028h]
test ecx, ecx
je short loc_782b54
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 028h], eax
je short loc_782b8d
loc_782b54:
mov ecx, dword ptr [edi + 02Ch]
test ecx, ecx
je short loc_782b67
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 02Ch], eax
je short loc_782b8d
loc_782b67:
mov ecx, dword ptr [edi + 030h]
test ecx, ecx
je short loc_782b7a
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 030h], eax
je short loc_782b8d
loc_782b7a:
mov ecx, dword ptr [edi + 034h]
test ecx, ecx
je short loc_782b99
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 034h], eax
jne short loc_782b99
loc_782b8d:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_782b95:
xor eax, eax
jmp short loc_782b9b
loc_782b99:
mov eax, esi
loc_782b9b:
pop edi
pop esi
ret
.text ends
end
