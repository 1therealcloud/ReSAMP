.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN18CVisibilityPlugins23RenderAtomicWithAlphaCBEP8RpAtomicPv:near
public _ZN18CVisibilityPlugins17RenderFadingClumpEP14CBaseModelInfoP7RpClumpi
public loc_73269a
public loc_7326c8
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins17RenderFadingClumpEP14CBaseModelInfoP7RpClumpi:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi + 012h], 4
je short loc_73269a
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 0Bh
call dword ptr [eax + 020h]
add esp, 8
loc_73269a:
mov edx, dword ptr [esp + 0Ch]
lea ecx, [esp + 010h]
push ecx
push offset _ZN18CVisibilityPlugins23RenderAtomicWithAlphaCBEP8RpAtomicPv
push edx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov al, byte ptr [esi + 012h]
add esp, 0Ch
test al, 4
pop esi
je short loc_7326c8
mov eax, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [eax + 020h]
add esp, 8
loc_7326c8:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
