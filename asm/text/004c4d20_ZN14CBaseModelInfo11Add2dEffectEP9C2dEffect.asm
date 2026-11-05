.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16Get2dEffectStoreEv:near
public _ZN14CBaseModelInfo11Add2dEffectEP9C2dEffect
public loc_4c4d47
.text segment byte public use32 'CODE'
_ZN14CBaseModelInfo11Add2dEffectEP9C2dEffect:
push esi
mov esi, ecx
cmp word ptr [esi + 0Eh], 0
jge short loc_4c4d47
call near ptr _ZN10CModelInfo16Get2dEffectStoreEv
mov ecx, dword ptr [esp + 8]
sub ecx, eax
sub ecx, 4
sar ecx, 6
mov word ptr [esi + 0Eh], cx
mov byte ptr [esi + 0Dh], 1
pop esi
ret 4
loc_4c4d47:
inc byte ptr [esi + 0Dh]
pop esi
ret 4
db 090h,090h
.text ends
end
