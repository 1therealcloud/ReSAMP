.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _rwFrameCloneRecurse:near
extern _rwSetHierarchyRoot:near
public _RwFrameCloneHierarchy
public loc_7f02cf
public loc_7f02e2
public loc_7f02ff
public loc_7f0318
public loc_7f0322
public loc_7f0336
.text segment byte public use32 'CODE'
_RwFrameCloneHierarchy:
push esi
mov esi, dword ptr [esp + 8]
push edi
push 0
push esi
call near ptr _rwFrameCloneRecurse
mov edx, eax
add esp, 8
test edx, edx
je short loc_7f02e2
mov al, byte ptr [edx + 3]
mov ecx, dword ptr [edx + 0A0h]
and al, 0FCh
mov byte ptr [edx + 3], al
xor eax, eax
mov al, byte ptr [ecx + 3]
test al, 3
jne short loc_7f02cf
mov edi, dword ptr ds:[_RwEngineInstance]
mov edi, dword ptr [edi + 0BCh]
mov dword ptr [ecx + 8], edi
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edi, dword ptr [edx + 0A0h]
add ecx, 0BCh
mov dword ptr [edi + 0Ch], ecx
mov edi, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr [edx + 0A0h]
mov edi, dword ptr [edi + 0BCh]
add ecx, 8
mov dword ptr [edi + 4], ecx
mov ecx, dword ptr [edx + 0A0h]
mov edi, dword ptr ds:[_RwEngineInstance]
add ecx, 8
mov dword ptr [edi + 0BCh], ecx
loc_7f02cf:
mov ecx, dword ptr [edx + 0A0h]
or al, 3
mov byte ptr [ecx + 3], al
mov al, byte ptr [edx + 3]
or al, 0Ch
mov byte ptr [edx + 3], al
loc_7f02e2:
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [esi + 098h]
test eax, eax
je short loc_7f0318
mov edi, dword ptr [eax + 0A0h]
test ecx, ecx
mov dword ptr [esi + 0A0h], edi
je short loc_7f0336
loc_7f02ff:
push edi
push ecx
call near ptr _rwSetHierarchyRoot
mov ecx, dword ptr [ecx + 09Ch]
add esp, 8
test ecx, ecx
jne short loc_7f02ff
pop edi
mov eax, edx
pop esi
ret
loc_7f0318:
test ecx, ecx
mov dword ptr [esi + 0A0h], esi
je short loc_7f0336
loc_7f0322:
push esi
push ecx
call near ptr _rwSetHierarchyRoot
mov ecx, dword ptr [ecx + 09Ch]
add esp, 8
test ecx, ecx
jne short loc_7f0322
loc_7f0336:
pop edi
mov eax, edx
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
