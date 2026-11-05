.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _SimpleBuffer__free:near
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
extern _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c:near
extern _ZN6List_c9RemoveAllEv:near
extern _ZN9CTxdStore13RemoveTxdSlotEi:near
public _ZN11FxManager_c4ExitEv
public loc_4a9a20
public loc_4a9a31
public loc_4a9a60
.text segment byte public use32 'CODE'
_ZN11FxManager_c4ExitEv:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
je short loc_4a9a31
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4a9a20:
mov edi, dword ptr [eax + 4]
push eax
mov ecx, esi
call near ptr _ZN11FxManager_c15DestroyFxSystemEP10FxSystem_c
test edi, edi
mov eax, edi
jne short loc_4a9a20
loc_4a9a31:
mov ecx, esi
call near ptr _ZN6List_c9RemoveAllEv
lea ecx, [esi + 01Ch]
mov dword ptr [esi + 018h], 0
call near ptr _ZN6List_c9RemoveAllEv
mov eax, dword ptr [esi + 028h]
push eax
call near ptr _ZN9CTxdStore13RemoveTxdSlotEi
add esp, 4
lea edi, [esi + 08Ch]
mov ebx, 8
mov edi, edi
loc_4a9a60:
mov ecx, dword ptr [edi]
push ecx
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 4
add edi, 4
dec ebx
jne short loc_4a9a60
pop edi
lea ecx, [esi + 0ACh]
pop esi
pop ebx
jmp near ptr _SimpleBuffer__free
db 090h
.text ends
end
