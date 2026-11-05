.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _ZN18CVisibilityPlugins21RenderAtomicWithAlphaEP8RpAtomici:near
public _ZN18CVisibilityPlugins18RenderFadingAtomicEP14CBaseModelInfoP8RpAtomici
public loc_73262a
public loc_732653
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins18RenderFadingAtomicEP14CBaseModelInfoP8RpAtomici:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi + 012h], 4
je short loc_73262a
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [eax + 020h]
add esp, 8
loc_73262a:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
push ecx
push edx
call near ptr _ZN18CVisibilityPlugins21RenderAtomicWithAlphaEP8RpAtomici
mov al, byte ptr [esi + 012h]
add esp, 8
test al, 4
pop esi
je short loc_732653
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
add esp, 8
loc_732653:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
