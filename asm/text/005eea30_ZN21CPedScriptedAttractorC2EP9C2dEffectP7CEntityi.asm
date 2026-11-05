.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff:near
extern _ZTV21CPedScriptedAttractor:byte
extern unk_86c4d0:byte
extern unk_86c4d4:byte
extern unk_86c4d8:byte
extern unk_86c4dc:byte
extern unk_86c4e0:byte
extern unk_86c4e4:byte
extern unk_86c4e8:byte
public _ZN21CPedScriptedAttractorC2EP9C2dEffectP7CEntityi
.text segment byte public use32 'CODE'
_ZN21CPedScriptedAttractorC2EP9C2dEffectP7CEntityi:
mov eax, dword ptr ds:[unk_86c4e8]
mov edx, dword ptr ds:[unk_86c4e0]
push esi
push eax
mov eax, dword ptr ds:[unk_86c4dc]
mov esi, ecx
mov ecx, dword ptr ds:[unk_86c4e4]
push ecx
mov ecx, dword ptr ds:[unk_86c4d8]
push edx
mov edx, dword ptr ds:[unk_86c4d4]
push eax
mov eax, dword ptr ds:[unk_86c4d0]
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
mov dword ptr [esi], offset _ZTV21CPedScriptedAttractor
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
