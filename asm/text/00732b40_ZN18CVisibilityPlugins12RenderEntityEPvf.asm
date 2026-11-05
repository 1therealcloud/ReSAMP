.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN18CVisibilityPlugins17RenderFadingClumpEP14CBaseModelInfoP7RpClumpi:near
extern _ZN18CVisibilityPlugins18RenderFadingAtomicEP14CBaseModelInfoP8RpAtomici:near
extern _ZN18CVisibilityPlugins26CalculateFadingAtomicAlphaEP14CBaseModelInfoP7CEntityf:near
extern _ZN5CGame8currAreaE:byte
extern _ZN9CRenderer16RenderOneNonRoadEP7CEntity:near
public _ZN18CVisibilityPlugins12RenderEntityEPvf
public loc_732b72
public loc_732bc1
public loc_732bde
public loc_732be3
public loc_732c1a
public loc_732c37
public loc_732c44
public loc_732c50
public loc_732c71
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins12RenderEntityEPvf:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 018h]
test eax, eax
je near ptr loc_732c71
movsx eax, word ptr [esi + 022h]
push edi
mov edi, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test byte ptr [edi + 012h], 8
je short loc_732b72
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [ecx + 020h]
add esp, 8
loc_732b72:
mov eax, dword ptr [esi + 01Ch]
test ah, ah
jns near ptr loc_732c1a
mov edx, dword ptr ds:[_RwEngineInstance]
push ebp
push 0
push 01Eh
call dword ptr [edx + 020h]
mov eax, dword ptr [esp + 01Ch]
push eax
push esi
push edi
call near ptr _ZN18CVisibilityPlugins26CalculateFadingAtomicAlphaEP14CBaseModelInfoP7CEntityf
mov edx, dword ptr [esi + 01Ch]
or edx, 02000h
mov ebp, eax
mov eax, edx
add esp, 014h
test eax, 08000000h
mov dword ptr [esi + 01Ch], edx
jne short loc_732bc1
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 014h
call dword ptr [ecx + 020h]
add esp, 8
loc_732bc1:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 04Ch]
mov byte ptr [esp + 010h], al
mov eax, dword ptr [esi + 018h]
cmp byte ptr [eax], 1
push ebp
push eax
push edi
jne short loc_732bde
call near ptr _ZN18CVisibilityPlugins18RenderFadingAtomicEP14CBaseModelInfoP8RpAtomici
jmp short loc_732be3
loc_732bde:
call near ptr _ZN18CVisibilityPlugins17RenderFadingClumpEP14CBaseModelInfoP7RpClumpi
loc_732be3:
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi]
add esp, 0Ch
push ecx
mov ecx, esi
call dword ptr [eax + 050h]
mov ecx, dword ptr [esi + 01Ch]
and ecx, 0FFFFDFFFh
mov eax, ecx
test eax, 08000000h
mov dword ptr [esi + 01Ch], ecx
pop ebp
jne short loc_732c50
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 014h
call dword ptr [edx + 020h]
add esp, 8
jmp short loc_732c50
loc_732c1a:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_732c37
test byte ptr [edi + 012h], 8
jne short loc_732c37
mov eax, dword ptr ds:[_RwEngineInstance]
push 064h
push 01Eh
call dword ptr [eax + 020h]
jmp short loc_732c44
loc_732c37:
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 01Eh
call dword ptr [ecx + 020h]
loc_732c44:
add esp, 8
push esi
call near ptr _ZN9CRenderer16RenderOneNonRoadEP7CEntity
add esp, 4
loc_732c50:
test byte ptr [edi + 012h], 8
pop edi
je short loc_732c71
pop esi
mov dword ptr [esp + 8], 1
mov dword ptr [esp + 4], 8
mov edx, dword ptr ds:[_RwEngineInstance]
jmp dword ptr [edx + 020h]
loc_732c71:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
