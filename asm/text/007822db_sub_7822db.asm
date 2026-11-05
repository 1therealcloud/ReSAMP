.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_782225:near
public sub_7822db
public loc_7822f6
public loc_7822f8
public loc_782329
public loc_78232d
public loc_78232f
.text segment byte public use32 'CODE'
sub_7822db:
push esi
push edi
push 020h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7822f6
mov ecx, eax
call near ptr sub_782225
mov esi, eax
jmp short loc_7822f8
loc_7822f6:
xor esi, esi
loc_7822f8:
test esi, esi
je short loc_782329
mov eax, dword ptr [edi + 010h]
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [edi + 014h]
mov dword ptr [esi + 014h], eax
mov eax, dword ptr [edi + 018h]
mov dword ptr [esi + 018h], eax
mov ecx, dword ptr [edi + 01Ch]
test ecx, ecx
je short loc_78232d
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 01Ch], eax
jne short loc_78232d
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_782329:
xor eax, eax
jmp short loc_78232f
loc_78232d:
mov eax, esi
loc_78232f:
pop edi
pop esi
ret
.text ends
end
