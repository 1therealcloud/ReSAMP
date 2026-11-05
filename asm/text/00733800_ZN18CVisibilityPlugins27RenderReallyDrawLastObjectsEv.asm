.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z17SetAmbientColoursv:near
extern _Z21DeActivateDirectionalv:near
extern _ZN18CVisibilityPlugins25m_alphaReallyDrawLastListE:byte
extern unk_c881f0:byte
public _ZN18CVisibilityPlugins27RenderReallyDrawLastObjectsEv
public loc_733881
public loc_733899
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins27RenderReallyDrawLastObjectsEv:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push 0
push 1
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Eh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 014h
call dword ptr [ecx + 020h]
add esp, 040h
call near ptr _Z17SetAmbientColoursv
call near ptr _Z21DeActivateDirectionalv
mov esi, dword ptr ds:[unk_c881f0]
cmp esi, offset _ZN18CVisibilityPlugins25m_alphaReallyDrawLastListE
je short loc_733899
loc_733881:
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [esi]
push edx
push eax
call dword ptr [esi + 4]
mov esi, dword ptr [esi + 0Ch]
add esp, 8
cmp esi, offset _ZN18CVisibilityPlugins25m_alphaReallyDrawLastListE
jne short loc_733881
loc_733899:
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [ecx + 020h]
add esp, 8
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
