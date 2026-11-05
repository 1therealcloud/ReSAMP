.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation20ConvertToDummyObjectEP7CObject:near
extern _ZN6CPools14ms_pObjectPoolE:byte
public _ZN11CPopulation31ConvertAllObjectsToDummyObjectsEv
public loc_616437
public loc_616467
public loc_61646c
.text segment byte public use32 'CODE'
_ZN11CPopulation31ConvertAllObjectsToDummyObjectsEv:
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
push esi
mov esi, dword ptr [ecx + 8]
test esi, esi
je short loc_61646c
push edi
mov edi, esi
imul edi, edi, 019Ch
loc_616437:
mov eax, dword ptr [ecx + 4]
mov dl, byte ptr [esi + eax*1 - 1]
dec esi
sub edi, 019Ch
test dl, dl
js short loc_616467
mov eax, dword ptr [ecx]
add eax, edi
je short loc_616467
cmp byte ptr [eax + 013Ch], 1
jne short loc_616467
push eax
call near ptr _ZN11CPopulation20ConvertToDummyObjectEP7CObject
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
add esp, 4
loc_616467:
test esi, esi
jne short loc_616437
pop edi
loc_61646c:
pop esi
ret
db 090h,090h
.text ends
end
