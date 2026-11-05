.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_782333:near
public sub_782404
public loc_78241f
public loc_782421
public loc_782444
public loc_782457
public loc_78245f
public loc_782463
public loc_782465
.text segment byte public use32 'CODE'
sub_782404:
push esi
push edi
push 020h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_78241f
mov ecx, eax
call near ptr sub_782333
mov esi, eax
jmp short loc_782421
loc_78241f:
xor esi, esi
loc_782421:
test esi, esi
je short loc_78245f
mov eax, dword ptr [edi + 010h]
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [edi + 014h]
mov dword ptr [esi + 014h], eax
mov ecx, dword ptr [edi + 018h]
test ecx, ecx
je short loc_782444
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 018h], eax
je short loc_782457
loc_782444:
mov ecx, dword ptr [edi + 01Ch]
test ecx, ecx
je short loc_782463
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 01Ch], eax
jne short loc_782463
loc_782457:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_78245f:
xor eax, eax
jmp short loc_782465
loc_782463:
mov eax, esi
loc_782465:
pop edi
pop esi
ret
.text ends
end
