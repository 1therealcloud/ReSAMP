.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15GetFirstTextureP15RwTexDictionary:near
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z20RpAnimBlendClumpInitP7RpClump:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z35RwTexDictionaryFindHashNamedTextureP15RwTexDictionaryj:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CEntity13SetModelIndexEj:near
extern _ZN7CEntity13UpdateRpHAnimEv:near
extern _ZN7CObject11SetIsStaticEb:near
extern _ZN7CObjectC2Ev:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _ZTV11CHandObject:byte
extern _eh_handler_59eeb0:near
public _ZN11CHandObjectC2EiP4CPedb
public loc_59ef0d
public loc_59ef0f
public loc_59ef58
public loc_59ef60
public loc_59ef88
.text segment byte public use32 'CODE'
_ZN11CHandObjectC2EiP4CPedb:
push -1
push offset _eh_handler_59eeb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN7CObjectC2Ev
mov edi, dword ptr [esp + 024h]
mov dword ptr [esi], offset _ZTV11CHandObject
mov eax, dword ptr [edi + 018h]
push eax
mov dword ptr [esp + 01Ch], 0
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
add esp, 4
mov ecx, edi
mov ebx, eax
mov dword ptr [esi + 017Ch], edi
call near ptr _ZN7CEntity13UpdateRpHAnimEv
mov al, byte ptr [esp + 028h]
test al, al
je short loc_59ef0d
push 021h
jmp short loc_59ef0f
loc_59ef0d:
push 017h
loc_59ef0f:
push ebx
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
mov ebx, dword ptr [esp + 028h]
add esp, 8
push ebx
mov ecx, esi
mov dword ptr [esi + 0180h], eax
call near ptr _ZN7CEntity13SetModelIndexEj
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _Z20RpAnimBlendClumpInitP7RpClump
movsx ecx, word ptr [edi + 022h]
mov ecx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx eax, word ptr [ecx + 0Ah]
mov edx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edi, dword ptr [edx + 4]
add esp, 4
test byte ptr [eax + edi*1], 080h
je short loc_59ef58
xor eax, eax
jmp short loc_59ef60
loc_59ef58:
mov edx, dword ptr [edx]
lea eax, [eax + eax*2]
lea eax, [edx + eax*4]
loc_59ef60:
mov ecx, dword ptr [ecx + 4]
mov edi, dword ptr [eax]
push ecx
push edi
call near ptr _Z35RwTexDictionaryFindHashNamedTextureP15RwTexDictionaryj
add esp, 8
test eax, eax
mov dword ptr [esi + 0184h], eax
jne short loc_59ef88
push edi
call near ptr _Z15GetFirstTextureP15RwTexDictionary
add esp, 4
mov dword ptr [esi + 0184h], eax
loc_59ef88:
mov ecx, dword ptr [esi + 01Ch]
mov al, byte ptr [esi + 036h]
and ecx, 0FFFFFFFEh
or ecx, 010000400h
and al, 7
or al, 010h
mov dword ptr [esi + 01Ch], ecx
push 0
mov ecx, esi
mov byte ptr [esi + 036h], al
mov byte ptr [esi + 013Ch], 5
call near ptr _ZN7CObject11SetIsStaticEb
mov edx, dword ptr [ebx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [esp + 010h]
mov byte ptr [edx + 0Ch], 0FFh
pop edi
mov byte ptr [esi + 0188h], 1
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
