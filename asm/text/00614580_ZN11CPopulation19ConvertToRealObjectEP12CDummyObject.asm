.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEntity__isBreakable?:near
extern MI_BUOY:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CPopulation21TestSafeForRealObjectEP12CDummyObject:near
extern _ZN12CDummyObject12CreateObjectEv:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity17ResolveReferencesEv:near
extern _ZN7CObject15SetRelatedDummyEP12CDummyObject:near
extern _ZN9CPhysical15AddToMovingListEv:near
public _ZN11CPopulation19ConvertToRealObjectEP12CDummyObject
public loc_6145ff
public loc_614600
public loc_614605
public loc_61461f
.text segment byte public use32 'CODE'
_ZN11CPopulation19ConvertToRealObjectEP12CDummyObject:
sub esp, 0Ch
push edi
mov edi, dword ptr [esp + 014h]
push edi
call near ptr _ZN11CPopulation21TestSafeForRealObjectEP12CDummyObject
add esp, 4
test al, al
je short loc_614600
push esi
mov ecx, edi
call near ptr _ZN12CDummyObject12CreateObjectEv
mov esi, eax
test esi, esi
je short loc_6145ff
push edi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov eax, dword ptr [edi + 01Ch]
and eax, 0FFFFFF7Fh
add esp, 4
mov ecx, edi
mov dword ptr [edi + 01Ch], eax
call near ptr _ZN7CEntity17ResolveReferencesEv
push edi
mov ecx, esi
call near ptr _ZN7CObject15SetRelatedDummyEP12CDummyObject
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
push esi
call near ptr CEntity__isBreakable?
add esp, 8
test al, al
je short loc_614605
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor edx, edx
mov dx, word ptr [ecx + 012h]
and edx, 07800h
cmp edx, 02800h
je short loc_614605
and dword ptr [esi + 01Ch], 0FFFFFF7Fh
loc_6145ff:
pop esi
loc_614600:
pop edi
add esp, 0Ch
ret
loc_614605:
movsx eax, word ptr [esi + 022h]
movzx ecx, word ptr ds:[MI_BUOY]
cmp eax, ecx
je short loc_61461f
mov edx, dword ptr [esi + 040h]
shr edx, 019h
test dl, 1
je short loc_6145ff
loc_61461f:
mov eax, dword ptr [esi]
push 0
mov ecx, esi
call dword ptr [eax + 010h]
lea ecx, [esi + 044h]
mov dword ptr [esp + 8], 0
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx], edx
mov dword ptr [esp + 0Ch], 0
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esi + 040h]
mov dword ptr [esp + 010h], 0BA83126Fh
mov edx, dword ptr [esp + 010h]
or eax, 08000000h
mov dword ptr [ecx + 8], edx
mov dword ptr [esi + 040h], eax
mov ecx, esi
pop esi
pop edi
add esp, 0Ch
jmp near ptr _ZN9CPhysical15AddToMovingListEv
db 090h,090h
.text ends
end
