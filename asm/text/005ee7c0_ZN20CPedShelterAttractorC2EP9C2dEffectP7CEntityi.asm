.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff:near
extern _ZTV20CPedShelterAttractor:byte
extern unk_86c470:byte
extern unk_86c474:byte
extern unk_86c478:byte
extern unk_86c47c:byte
extern unk_86c480:byte
extern unk_86c484:byte
extern unk_86c488:byte
public _ZN20CPedShelterAttractorC2EP9C2dEffectP7CEntityi
.text segment byte public use32 'CODE'
_ZN20CPedShelterAttractorC2EP9C2dEffectP7CEntityi:
mov eax, dword ptr ds:[unk_86c488]
mov edx, dword ptr ds:[unk_86c480]
push esi
push eax
mov eax, dword ptr ds:[unk_86c47c]
mov esi, ecx
mov ecx, dword ptr ds:[unk_86c484]
push ecx
mov ecx, dword ptr ds:[unk_86c478]
push edx
mov edx, dword ptr ds:[unk_86c474]
push eax
mov eax, dword ptr ds:[unk_86c470]
push ecx
mov ecx, dword ptr [esp + 024h]
push edx
mov edx, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [esp + 024h]
push 5
push ecx
push edx
push eax
mov ecx, esi
call near ptr _ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff
mov dword ptr [esi], offset _ZTV20CPedShelterAttractor
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
