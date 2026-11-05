.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff:near
extern _ZTV19CPedLookAtAttractor:byte
extern unk_86c4b0:byte
extern unk_86c4b4:byte
extern unk_86c4b8:byte
extern unk_86c4bc:byte
extern unk_86c4c0:byte
extern unk_86c4c4:byte
extern unk_86c4c8:byte
public _ZN19CPedLookAtAttractorC2EP9C2dEffectP7CEntityi
.text segment byte public use32 'CODE'
_ZN19CPedLookAtAttractorC2EP9C2dEffectP7CEntityi:
mov eax, dword ptr ds:[unk_86c4c8]
mov edx, dword ptr ds:[unk_86c4c0]
push esi
push eax
mov eax, dword ptr ds:[unk_86c4bc]
mov esi, ecx
mov ecx, dword ptr ds:[unk_86c4c4]
push ecx
mov ecx, dword ptr ds:[unk_86c4b8]
push edx
mov edx, dword ptr ds:[unk_86c4b4]
push eax
mov eax, dword ptr ds:[unk_86c4b0]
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
mov dword ptr [esi], offset _ZTV19CPedLookAtAttractor
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
