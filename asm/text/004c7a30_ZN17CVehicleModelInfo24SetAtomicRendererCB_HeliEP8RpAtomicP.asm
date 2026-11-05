.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16GetFrameNodeNameP7RwFrame:near
extern _ZN18CVisibilityPlugins22RenderHeliRotorAlphaCBEP8RpAtomic:near
extern _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E:near
extern _ZN18CVisibilityPlugins26RenderHeliTailRotorAlphaCBEP8RpAtomic:near
extern aRearrotor:byte
extern aToprotor:byte
extern strncmp:near
public _ZN17CVehicleModelInfo24SetAtomicRendererCB_HeliEP8RpAtomicPv
public loc_4c7a68
public loc_4c7a8f
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo24SetAtomicRendererCB_HeliEP8RpAtomicPv:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 4]
push edi
push eax
call near ptr _Z16GetFrameNodeNameP7RwFrame
push 8
mov edi, eax
push offset aToprotor
push edi
call near ptr strncmp
add esp, 010h
test eax, eax
jne short loc_4c7a68
push offset _ZN18CVisibilityPlugins22RenderHeliRotorAlphaCBEP8RpAtomic
push esi
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
add esp, 8
pop edi
mov eax, esi
pop esi
ret
loc_4c7a68:
push 9
push offset aRearrotor
push edi
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_4c7a8f
push offset _ZN18CVisibilityPlugins26RenderHeliTailRotorAlphaCBEP8RpAtomic
push esi
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
add esp, 8
pop edi
mov eax, esi
pop esi
ret
loc_4c7a8f:
push 0
push esi
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
add esp, 8
pop edi
mov eax, esi
pop esi
ret
db 090h
.text ends
end
