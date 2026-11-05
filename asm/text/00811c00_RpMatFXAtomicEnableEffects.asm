.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpMatFXPipelineAtomicSetup:near
extern unk_c9ab84:byte
public _RpMatFXAtomicEnableEffects
public loc_811c25
public loc_811c2b
.text segment byte public use32 'CODE'
_RpMatFXAtomicEnableEffects:
mov eax, dword ptr ds:[unk_c9ab84]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea esi, [eax + edi*1]
mov eax, dword ptr [eax + edi*1]
test eax, eax
jne short loc_811c2b
push edi
call near ptr __rpMatFXPipelineAtomicSetup
add esp, 4
test eax, eax
jne short loc_811c25
pop edi
pop esi
ret
loc_811c25:
mov dword ptr [esi], 1
loc_811c2b:
mov eax, edi
pop edi
pop esi
ret
.text ends
end
