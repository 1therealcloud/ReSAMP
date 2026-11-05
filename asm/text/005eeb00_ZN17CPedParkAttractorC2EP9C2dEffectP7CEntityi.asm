.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff:near
extern _ZTV17CPedParkAttractor:byte
extern unk_86c4f0:byte
extern unk_86c4f4:byte
extern unk_86c4f8:byte
extern unk_86c4fc:byte
extern unk_86c500:byte
extern unk_86c504:byte
extern unk_86c508:byte
public _ZN17CPedParkAttractorC2EP9C2dEffectP7CEntityi
.text segment byte public use32 'CODE'
_ZN17CPedParkAttractorC2EP9C2dEffectP7CEntityi:
mov eax, dword ptr ds:[unk_86c508]
mov edx, dword ptr ds:[unk_86c500]
push esi
push eax
mov eax, dword ptr ds:[unk_86c4fc]
mov esi, ecx
mov ecx, dword ptr ds:[unk_86c504]
push ecx
mov ecx, dword ptr ds:[unk_86c4f8]
push edx
mov edx, dword ptr ds:[unk_86c4f4]
push eax
mov eax, dword ptr ds:[unk_86c4f0]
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
mov dword ptr [esi], offset _ZTV17CPedParkAttractor
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
