.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity9IsVisibleEv:near
public _ZN7CObject22TryToFreeUpTempObjectsEi
public loc_5a1861
public loc_5a18a1
public loc_5a18a5
public loc_5a18a9
public loc_5a18ac
.text segment byte public use32 'CODE'
_ZN7CObject22TryToFreeUpTempObjectsEi:
push ecx
mov eax, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
push edi
mov edi, dword ptr [eax + 8]
test edi, edi
mov dword ptr [esp + 4], eax
je short loc_5a18ac
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
mov ebp, edi
push esi
imul ebp, ebp, 019Ch
loc_5a1861:
dec edi
sub ebp, 019Ch
test ebx, ebx
jle short loc_5a18a9
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
js short loc_5a18a5
mov esi, dword ptr [eax]
add esi, ebp
je short loc_5a18a5
cmp byte ptr [esi + 013Ch], 3
jne short loc_5a18a5
mov ecx, esi
call near ptr _ZN7CEntity9IsVisibleEv
test al, al
jne short loc_5a18a1
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [edx]
dec ebx
loc_5a18a1:
mov eax, dword ptr [esp + 010h]
loc_5a18a5:
test edi, edi
jne short loc_5a1861
loc_5a18a9:
pop esi
pop ebp
pop ebx
loc_5a18ac:
pop edi
pop ecx
ret
db 090h
.text ends
end
