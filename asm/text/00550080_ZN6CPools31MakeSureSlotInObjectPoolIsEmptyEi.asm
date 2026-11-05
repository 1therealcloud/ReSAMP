.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CObjectC2Eib:near
extern _ZN7CObjectnwEj:near
extern _eh_handler_550080:near
extern sub_739a40:near
public _ZN6CPools31MakeSureSlotInObjectPoolIsEmptyEi
public loc_5500e8
public loc_55011e
public loc_550150
.text segment byte public use32 'CODE'
_ZN6CPools31MakeSureSlotInObjectPoolIsEmptyEi:
mov eax, dword ptr fs:[0]
mov ecx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
push -1
push offset _eh_handler_550080
push eax
mov dword ptr fs:[0], esp
mov eax, dword ptr [ecx + 4]
push ebx
mov ebx, dword ptr [esp + 014h]
mov al, byte ptr [ebx + eax*1]
test al, al
push ebp
push esi
push edi
js near ptr loc_550150
mov eax, dword ptr [ecx]
imul ebx, ebx, 019Ch
add ebx, eax
cmp byte ptr [ebx + 013Ch], 3
push ebx
jne short loc_5500e8
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [ebx]
add esp, 4
push 1
mov ecx, ebx
call dword ptr [edx]
mov ecx, dword ptr [esp + 010h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_5500e8:
call near ptr sub_739a40
add esp, 4
test al, al
jne short loc_550150
push 017Ch
call near ptr _ZN7CObjectnwEj
add esp, 4
mov dword ptr [esp + 020h], eax
xor ebp, ebp
cmp eax, ebp
mov dword ptr [esp + 018h], ebp
je short loc_55011e
movsx ecx, word ptr [ebx + 022h]
push ebp
push ecx
mov ecx, eax
call near ptr _ZN7CObjectC2Eib
mov ebp, eax
loc_55011e:
push ebx
mov dword ptr [esp + 01Ch], 0FFFFFFFFh
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, 067h
mov esi, ebx
mov edi, ebp
push ebp
rep movsd
call near ptr _ZN6CWorld3AddEP7CEntity
xor esi, esi
add esp, 8
mov dword ptr [ebx + 018h], esi
mov edx, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [edx]
mov dword ptr [ebp + 024h], esi
loc_550150:
mov ecx, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
