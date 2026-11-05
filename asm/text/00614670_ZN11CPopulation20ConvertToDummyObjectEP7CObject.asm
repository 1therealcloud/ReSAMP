.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CPopulation22TestRoomForDummyObjectEP7CObject:near
extern _ZN12CDummyObject16UpdateFromObjectEP7CObject:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
public _ZN11CPopulation20ConvertToDummyObjectEP7CObject
public loc_6146a0
public loc_6146d1
public loc_6146f7
public loc_614715
.text segment byte public use32 'CODE'
_ZN11CPopulation20ConvertToDummyObjectEP7CObject:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esi + 0170h]
test edi, edi
je short loc_6146a0
push esi
call near ptr _ZN11CPopulation22TestRoomForDummyObjectEP7CObject
add esp, 4
test al, al
je near ptr loc_614715
or dword ptr [edi + 01Ch], 080h
push esi
mov ecx, edi
call near ptr _ZN12CDummyObject16UpdateFromObjectEP7CObject
loc_6146a0:
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 4
jne short loc_6146f7
movsx ecx, word ptr [esi + 022h]
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
test eax, eax
je short loc_6146f7
mov ax, word ptr [eax + 012h]
and ax, 07800h
cmp ax, 02000h
je short loc_6146d1
cmp ax, 02800h
jne short loc_6146f7
loc_6146d1:
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor edx, edx
mov dx, word ptr [ecx + 012h]
and edx, 07800h
cmp edx, 02800h
je short loc_6146f7
and dword ptr [edi + 01Ch], 0FFFFFF7Fh
loc_6146f7:
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [esi]
add esp, 4
push 1
mov ecx, esi
call dword ptr [eax]
test edi, edi
je short loc_614715
push edi
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 4
loc_614715:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
