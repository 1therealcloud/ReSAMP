.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CHandShaker11SetDefaultsEv:near
public _ZN11CHandShakerC2Ev
.text segment byte public use32 'CODE'
_ZN11CHandShakerC2Ev:
push esi
mov esi, ecx
xor eax, eax
mov dword ptr [esi + 07Ch], eax
mov dword ptr [esi + 080h], eax
call near ptr _ZN11CHandShaker11SetDefaultsEv
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
