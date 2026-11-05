.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN12FxSystemBP_c6RenderEP8RwCamerafh:near
extern _ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE:byte
extern fOne:byte
extern unk_858cc8:byte
extern unk_858ee8:byte
public _ZN11FxManager_c6RenderEP8RwCamerah
public loc_4a9305
public loc_4a9319
.text segment byte public use32 'CODE'
_ZN11FxManager_c6RenderEP8RwCamerah:
push ecx
fld dword ptr ds:[fOne]
push esi
fsub dword ptr ds:[_ZN25CCustomBuildingDNPipeline17m_fDNBalanceParamE]
mov esi, ecx
mov byte ptr [esi + 0B8h], 0
mov eax, dword ptr ds:[_RwEngineInstance]
fmul dword ptr ds:[unk_858cc8]
push 1
push 6
fadd dword ptr ds:[unk_858ee8]
fstp dword ptr [esp + 0Ch]
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 01Eh
call dword ptr [edx + 020h]
mov esi, dword ptr [esi]
add esp, 018h
test esi, esi
je short loc_4a9319
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
mov ebp, dword ptr [esp + 018h]
push edi
mov edi, dword ptr [esp + 018h]
loc_4a9305:
push ebp
push ebx
push edi
mov ecx, esi
call near ptr _ZN12FxSystemBP_c6RenderEP8RwCamerafh
mov esi, dword ptr [esi + 4]
test esi, esi
jne short loc_4a9305
pop edi
pop ebp
pop ebx
loc_4a9319:
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [ecx + 020h]
add esp, 010h
pop esi
pop ecx
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
