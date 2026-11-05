.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff:near
extern _ZTV17CPedSeatAttractor:byte
extern unk_86c40c:byte
extern unk_86c410:byte
extern unk_86c414:byte
extern unk_86c418:byte
extern unk_86c41c:byte
extern unk_86c420:byte
extern unk_86c424:byte
public _ZN17CPedSeatAttractorC2EP9C2dEffectP7CEntityi
.text segment byte public use32 'CODE'
_ZN17CPedSeatAttractorC2EP9C2dEffectP7CEntityi:
mov eax, dword ptr ds:[unk_86c424]
mov edx, dword ptr ds:[unk_86c41c]
push esi
push eax
mov eax, dword ptr ds:[unk_86c418]
mov esi, ecx
mov ecx, dword ptr ds:[unk_86c420]
push ecx
mov ecx, dword ptr ds:[unk_86c414]
push edx
mov edx, dword ptr ds:[unk_86c410]
push eax
mov eax, dword ptr ds:[unk_86c40c]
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
mov dword ptr [esi], offset _ZTV17CPedSeatAttractor
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
