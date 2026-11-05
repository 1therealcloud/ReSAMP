.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager11SetupAtomicEP8RpAtomic:near
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN14CBaseModelInfo19AddTexDictionaryRefEv:near
extern _ZN14CCarFXRenderer22IsCCPCPipelineAttachedEP8RpAtomic:near
extern _ZN14CCarFXRenderer37SetCustomFXAtomicRenderPipelinesVMICBEP8RpAtomicPv:near
extern _ZN23CCustomBuildingRenderer11AtomicSetupEP8RpAtomic:near
extern _ZN23CCustomBuildingRenderer22IsCBPCPipelineAttachedEP8RpAtomic:near
extern g2dEffectPluginOffset:byte
public _ZN16CAtomicModelInfo9SetAtomicEP8RpAtomic
public loc_4c437f
public loc_4c4381
public loc_4c4384
public loc_4c439f
public loc_4c43a1
public loc_4c43cc
public loc_4c43e4
public loc_4c43fb
public loc_4c441a
.text segment byte public use32 'CODE'
_ZN16CAtomicModelInfo9SetAtomicEP8RpAtomic:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 01Ch]
test eax, eax
push edi
je short loc_4c4384
mov eax, dword ptr [eax + 018h]
mov ecx, dword ptr ds:[g2dEffectPluginOffset]
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_4c437f
mov eax, dword ptr [eax]
jmp short loc_4c4381
loc_4c437f:
xor eax, eax
loc_4c4381:
sub byte ptr [esi + 0Dh], al
loc_4c4384:
mov edi, dword ptr [esp + 0Ch]
mov dword ptr [esi + 01Ch], edi
mov eax, dword ptr [edi + 018h]
mov edx, dword ptr ds:[g2dEffectPluginOffset]
mov eax, dword ptr [edx + eax*1]
test eax, eax
je short loc_4c439f
mov eax, dword ptr [eax]
jmp short loc_4c43a1
loc_4c439f:
xor eax, eax
loc_4c43a1:
mov dl, byte ptr [esi + 0Dh]
add dl, al
mov ecx, esi
mov byte ptr [esi + 0Dh], dl
call near ptr _ZN14CBaseModelInfo19AddTexDictionaryRefEv
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 038h]
cmp eax, -1
je short loc_4c43cc
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 038h]
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
loc_4c43cc:
push edi
call near ptr _ZN23CCustomBuildingRenderer22IsCBPCPipelineAttachedEP8RpAtomic
add esp, 4
test eax, eax
push edi
je short loc_4c43e4
call near ptr _ZN23CCustomBuildingRenderer11AtomicSetupEP8RpAtomic
add esp, 4
jmp short loc_4c43fb
loc_4c43e4:
call near ptr _ZN14CCarFXRenderer22IsCCPCPipelineAttachedEP8RpAtomic
add esp, 4
test eax, eax
je short loc_4c43fb
push 0
push edi
call near ptr _ZN14CCarFXRenderer37SetCustomFXAtomicRenderPipelinesVMICBEP8RpAtomicPv
add esp, 8
loc_4c43fb:
xor eax, eax
mov ax, word ptr [esi + 012h]
test ah, ah
js short loc_4c441a
and eax, 07800h
cmp eax, 03000h
jne short loc_4c441a
push edi
call near ptr _ZN11CTagManager11SetupAtomicEP8RpAtomic
add esp, 4
loc_4c441a:
or byte ptr [esi + 012h], 1
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
