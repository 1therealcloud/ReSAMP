.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
public _ZN18CVisibilityPlugins23ResetRenderFadingAtomicEP14CBaseModelInfo
public loc_73260a
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins23ResetRenderFadingAtomicEP14CBaseModelInfo:
mov eax, dword ptr [esp + 4]
test byte ptr [eax + 012h], 4
je short loc_73260a
mov ecx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [ecx + 020h]
add esp, 8
loc_73260a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
