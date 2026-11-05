.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff:near
extern _ZTV26CPedTriggerScriptAttractor:byte
extern a10:byte
extern a11:byte
extern a12:byte
extern unk_86c490:byte
extern unk_86c494:byte
extern unk_86c498:byte
extern unk_86c49c:byte
public _ZN26CPedTriggerScriptAttractorC2EP9C2dEffectP7CEntityi
.text segment byte public use32 'CODE'
_ZN26CPedTriggerScriptAttractorC2EP9C2dEffectP7CEntityi:
mov eax, dword ptr ds:[a12]
mov edx, dword ptr ds:[a10]
push esi
push eax
mov eax, dword ptr ds:[unk_86c49c]
mov esi, ecx
mov ecx, dword ptr ds:[a11]
push ecx
mov ecx, dword ptr ds:[unk_86c498]
push edx
mov edx, dword ptr ds:[unk_86c494]
push eax
mov eax, dword ptr ds:[unk_86c490]
push ecx
mov ecx, dword ptr [esp + 024h]
push edx
mov edx, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [esp + 024h]
push 1
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff
mov dword ptr [esi], offset _ZTV26CPedTriggerScriptAttractor
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
