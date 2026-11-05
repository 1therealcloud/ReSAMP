.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff:near
extern _ZTV18CPedPizzaAttractor:byte
extern unk_86c44c:byte
extern unk_86c450:byte
extern unk_86c454:byte
extern unk_86c458:byte
extern unk_86c45c:byte
extern unk_86c460:byte
extern unk_86c464:byte
public _ZN18CPedPizzaAttractorC2EP9C2dEffectP7CEntityi
.text segment byte public use32 'CODE'
_ZN18CPedPizzaAttractorC2EP9C2dEffectP7CEntityi:
mov eax, dword ptr ds:[unk_86c464]
mov edx, dword ptr ds:[unk_86c45c]
push esi
push eax
mov eax, dword ptr ds:[unk_86c458]
mov esi, ecx
mov ecx, dword ptr ds:[unk_86c460]
push ecx
mov ecx, dword ptr ds:[unk_86c454]
push edx
mov edx, dword ptr ds:[unk_86c450]
push eax
mov eax, dword ptr ds:[unk_86c44c]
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
mov dword ptr [esi], offset _ZTV18CPedPizzaAttractor
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
