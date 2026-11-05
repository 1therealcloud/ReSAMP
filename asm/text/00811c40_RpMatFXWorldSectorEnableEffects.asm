.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpMatFXPipelineWorldSectorSetup:near
extern unk_c9ab88:byte
public _RpMatFXWorldSectorEnableEffects
public loc_811c65
public loc_811c6b
.text segment byte public use32 'CODE'
_RpMatFXWorldSectorEnableEffects:
mov eax, dword ptr ds:[unk_c9ab88]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea esi, [eax + edi*1]
mov eax, dword ptr [eax + edi*1]
test eax, eax
jne short loc_811c6b
push edi
call near ptr __rpMatFXPipelineWorldSectorSetup
add esp, 4
test eax, eax
jne short loc_811c65
pop edi
pop esi
ret
loc_811c65:
mov dword ptr [esi], 1
loc_811c6b:
mov eax, edi
pop edi
pop esi
ret
.text ends
end
