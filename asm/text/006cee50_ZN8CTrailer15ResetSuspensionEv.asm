.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile15ResetSuspensionEv:near
extern unk_859948:byte
public _ZN8CTrailer15ResetSuspensionEv
public loc_6cee92
.text segment byte public use32 'CODE'
_ZN8CTrailer15ResetSuspensionEv:
push esi
mov esi, ecx
call near ptr _ZN11CAutomobile15ResetSuspensionEv
mov eax, dword ptr [esi + 04C4h]
test eax, eax
mov ecx, 03F800000h
mov dword ptr [esi + 09E0h], ecx
mov dword ptr [esi + 09E4h], ecx
je short loc_6cee92
fld dword ptr [esi + 09ECh]
fcomp dword ptr ds:[unk_859948]
fnstsw ax
test ah, 041h
jne short loc_6cee92
mov dword ptr [esi + 09ECh], 0
pop esi
ret
loc_6cee92:
mov dword ptr [esi + 09ECh], ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
