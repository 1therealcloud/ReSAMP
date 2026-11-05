.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _rwSetHierarchyRoot:near
public _RwFrameAddChildNoUpdate
public loc_7f09e8
public loc_7f09f2
public loc_7f09fe
public loc_7f0a0a
public loc_7f0a2b
public loc_7f0a3f
public loc_7f0a9f
public loc_7f0ab2
public loc_7f0ae1
public loc_7f0af5
.text segment byte public use32 'CODE'
_RwFrameAddChildNoUpdate:
mov ecx, dword ptr [esp + 8]
push esi
mov eax, dword ptr [ecx + 4]
test eax, eax
je near ptr loc_7f0ab2
mov edx, dword ptr [eax + 098h]
cmp edx, ecx
jne short loc_7f09e8
mov edx, dword ptr [ecx + 09Ch]
mov dword ptr [eax + 098h], edx
jmp short loc_7f0a0a
loc_7f09e8:
mov eax, dword ptr [edx + 09Ch]
cmp eax, ecx
je short loc_7f09fe
loc_7f09f2:
mov edx, eax
mov eax, dword ptr [edx + 09Ch]
cmp eax, ecx
jne short loc_7f09f2
loc_7f09fe:
mov eax, dword ptr [ecx + 09Ch]
mov dword ptr [edx + 09Ch], eax
loc_7f0a0a:
mov edx, dword ptr [ecx + 098h]
mov dword ptr [ecx + 4], 0
test edx, edx
mov dword ptr [ecx + 09Ch], 0
mov dword ptr [ecx + 0A0h], ecx
je short loc_7f0a3f
loc_7f0a2b:
push ecx
push edx
call near ptr _rwSetHierarchyRoot
mov edx, dword ptr [edx + 09Ch]
add esp, 8
test edx, edx
jne short loc_7f0a2b
loc_7f0a3f:
mov edx, dword ptr [ecx + 0A0h]
xor eax, eax
mov al, byte ptr [edx + 3]
test al, 3
jne short loc_7f0a9f
mov esi, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [esi + 0BCh]
mov dword ptr [edx + 8], esi
mov edx, dword ptr ds:[_RwEngineInstance]
mov esi, dword ptr [ecx + 0A0h]
add edx, 0BCh
mov dword ptr [esi + 0Ch], edx
mov esi, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr [ecx + 0A0h]
mov esi, dword ptr [esi + 0BCh]
add edx, 8
mov dword ptr [esi + 4], edx
mov edx, dword ptr [ecx + 0A0h]
mov esi, dword ptr ds:[_RwEngineInstance]
add edx, 8
mov dword ptr [esi + 0BCh], edx
loc_7f0a9f:
mov edx, dword ptr [ecx + 0A0h]
or al, 3
mov byte ptr [edx + 3], al
mov al, byte ptr [ecx + 3]
or al, 0Ch
mov byte ptr [ecx + 3], al
loc_7f0ab2:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [edx + 098h]
mov dword ptr [ecx + 09Ch], eax
mov dword ptr [edx + 098h], ecx
mov dword ptr [ecx + 4], edx
mov esi, dword ptr [edx + 0A0h]
mov dword ptr [ecx + 0A0h], esi
mov ecx, dword ptr [ecx + 098h]
test ecx, ecx
je short loc_7f0af5
loc_7f0ae1:
push esi
push ecx
call near ptr _rwSetHierarchyRoot
mov ecx, dword ptr [ecx + 09Ch]
add esp, 8
test ecx, ecx
jne short loc_7f0ae1
loc_7f0af5:
mov eax, edx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
