.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CPedAttractorC2EP9C2dEffectP7CEntityiifffffff:near
extern _ZTV16CPedAtmAttractor:byte
extern unk_86c3ec:byte
extern unk_86c3f0:byte
extern unk_86c3f4:byte
extern unk_86c3f8:byte
extern unk_86c3fc:byte
extern unk_86c400:byte
extern unk_86c404:byte
public _ZN16CPedAtmAttractorC2EP9C2dEffectP7CEntityi
.text segment byte public use32 'CODE'
_ZN16CPedAtmAttractorC2EP9C2dEffectP7CEntityi:
mov eax, dword ptr ds:[unk_86c404]
mov edx, dword ptr ds:[unk_86c3fc]
push esi
push eax
mov eax, dword ptr ds:[unk_86c3f8]
mov esi, ecx
mov ecx, dword ptr ds:[unk_86c400]
push ecx
mov ecx, dword ptr ds:[unk_86c3f4]
push edx
mov edx, dword ptr ds:[unk_86c3f0]
push eax
mov eax, dword ptr ds:[unk_86c3ec]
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
mov dword ptr [esi], offset _ZTV16CPedAtmAttractor
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
