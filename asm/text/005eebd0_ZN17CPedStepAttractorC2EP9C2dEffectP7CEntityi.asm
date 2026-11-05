.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff:near
extern _ZTV17CPedStepAttractor:byte
extern unk_86c510:byte
extern unk_86c514:byte
extern unk_86c518:byte
extern unk_86c51c:byte
extern unk_86c520:byte
extern unk_86c524:byte
extern unk_86c528:byte
public _ZN17CPedStepAttractorC2EP9C2dEffectP7CEntityi
.text segment byte public use32 'CODE'
_ZN17CPedStepAttractorC2EP9C2dEffectP7CEntityi:
mov eax, dword ptr ds:[unk_86c528]
mov edx, dword ptr ds:[unk_86c520]
push esi
push eax
mov eax, dword ptr ds:[unk_86c51c]
mov esi, ecx
mov ecx, dword ptr ds:[unk_86c524]
push ecx
mov ecx, dword ptr ds:[unk_86c518]
push edx
mov edx, dword ptr ds:[unk_86c514]
push eax
mov eax, dword ptr ds:[unk_86c510]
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
mov dword ptr [esi], offset _ZTV17CPedStepAttractor
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
