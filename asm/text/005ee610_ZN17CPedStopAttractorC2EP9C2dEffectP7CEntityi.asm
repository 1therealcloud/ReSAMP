.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff:near
extern _ZTV17CPedStopAttractor:byte
extern unk_86c42c:byte
extern unk_86c430:byte
extern unk_86c434:byte
extern unk_86c438:byte
extern unk_86c43c:byte
extern unk_86c440:byte
extern unk_86c444:byte
public _ZN17CPedStopAttractorC2EP9C2dEffectP7CEntityi
.text segment byte public use32 'CODE'
_ZN17CPedStopAttractorC2EP9C2dEffectP7CEntityi:
mov eax, dword ptr ds:[unk_86c444]
mov edx, dword ptr ds:[unk_86c43c]
push esi
push eax
mov eax, dword ptr ds:[unk_86c438]
mov esi, ecx
mov ecx, dword ptr ds:[unk_86c440]
push ecx
mov ecx, dword ptr ds:[unk_86c434]
push edx
mov edx, dword ptr ds:[unk_86c430]
push eax
mov eax, dword ptr ds:[unk_86c42c]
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
mov dword ptr [esi], offset _ZTV17CPedStopAttractor
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
