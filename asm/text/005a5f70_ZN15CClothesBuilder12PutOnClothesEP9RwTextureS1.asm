.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15GetFirstTextureP15RwTexDictionary:near
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming19LoadRequestedModelsEv:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN15CClothesBuilder11CopyTextureEP9RwTexture:near
extern _ZN15CClothesBuilder26PlaceTextureOnTopOfTextureEP9RwTextureS1_:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern sub_5a4220:near
public _ZN15CClothesBuilder12PutOnClothesEP9RwTextureS1_
public loc_5a5fa6
public loc_5a5fb0
public loc_5a5fc2
public loc_5a5fca
public loc_5a5fea
public loc_5a5ff4
public loc_5a6008
public loc_5a602a
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder12PutOnClothesEP9RwTextureS1_:
push edi
mov edi, dword ptr [esp + 0Ch]
cmp edi, -1
je near ptr loc_5a6008
push 1
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov eax, dword ptr [esp + 014h]
add esp, 4
test eax, eax
je short loc_5a5fa6
push eax
call near ptr sub_5a4220
mov ecx, dword ptr [esp + 018h]
add esp, 4
mov dword ptr [ecx], eax
call near ptr _ZN10CStreaming19LoadRequestedModelsEv
jmp short loc_5a5fb0
loc_5a5fa6:
mov edx, dword ptr [esp + 014h]
mov dword ptr [edx], 0FFFFFFFFh
loc_5a5fb0:
mov eax, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov ecx, dword ptr [eax + 4]
cmp byte ptr [edi + ecx*1], 0
jns short loc_5a5fc2
xor eax, eax
jmp short loc_5a5fca
loc_5a5fc2:
mov eax, dword ptr [eax]
lea edx, [edi + edi*2]
lea eax, [eax + edx*4]
loc_5a5fca:
mov eax, dword ptr [eax]
push esi
push eax
call near ptr _Z15GetFirstTextureP15RwTexDictionary
mov esi, dword ptr [esp + 010h]
add esp, 4
test esi, esi
push eax
je short loc_5a5fea
push esi
call near ptr _ZN15CClothesBuilder26PlaceTextureOnTopOfTextureEP9RwTextureS1_
add esp, 8
jmp short loc_5a5ff4
loc_5a5fea:
call near ptr _ZN15CClothesBuilder11CopyTextureEP9RwTexture
add esp, 4
mov esi, eax
loc_5a5ff4:
add edi, 04E20h
push edi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
mov eax, esi
pop esi
pop edi
ret
loc_5a6008:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_5a602a
push eax
call near ptr sub_5a4220
mov ecx, dword ptr [esp + 018h]
add esp, 4
mov dword ptr [ecx], eax
call near ptr _ZN10CStreaming19LoadRequestedModelsEv
mov eax, dword ptr [esp + 8]
pop edi
ret
loc_5a602a:
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 8]
mov dword ptr [edx], 0FFFFFFFFh
pop edi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
