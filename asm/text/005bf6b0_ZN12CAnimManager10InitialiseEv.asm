.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager16ms_numAnimationsE:byte
extern _ZN12CAnimManager17RegisterAnimBlockEPKc:near
extern _ZN12CAnimManager30ReadAnimAssociationDefinitionsEv:near
extern _Znaj:near
extern _animationStyleCount:byte
extern _ifpFilesAllocated:byte
extern aPed_0:byte
extern unk_b5eb20:byte
extern unk_b5eb28:byte
extern unk_b5eb2c:byte
extern unk_b5eb30:byte
extern unk_b5eb38:byte
extern unk_b5eb40:byte
extern unk_b5eb44:byte
extern unk_b5eb48:byte
extern unk_b5eb50:byte
public _ZN12CAnimManager10InitialiseEv
public loc_5bf710
.text segment byte public use32 'CODE'
_ZN12CAnimManager10InitialiseEv:
xor eax, eax
push 0258h
mov dword ptr ds:[_ZN12CAnimManager16ms_numAnimationsE], eax
mov dword ptr ds:[_ifpFilesAllocated], eax
mov dword ptr ds:[_animationStyleCount], 076h
call near ptr _Znaj
mov edx, offset unk_b5eb44
add esp, 4
mov dword ptr ds:[unk_b5eb50], eax
mov dword ptr ds:[unk_b5eb28], offset unk_b5eb2c
mov dword ptr ds:[unk_b5eb30], offset unk_b5eb20
mov dword ptr ds:[unk_b5eb40], edx
mov dword ptr ds:[unk_b5eb48], offset unk_b5eb38
mov ecx, 0258h
jmp short loc_5bf710
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_5bf710:
mov eax, dword ptr ds:[unk_b5eb50]
sub ecx, 0Ch
lea eax, [ecx + eax*1]
mov dword ptr [eax + 8], edx
mov edx, dword ptr ds:[unk_b5eb40]
mov dword ptr [edx + 4], eax
mov edx, eax
mov dword ptr [eax + 4], offset unk_b5eb38
mov dword ptr ds:[unk_b5eb40], edx
jne short loc_5bf710
call near ptr _ZN12CAnimManager30ReadAnimAssociationDefinitionsEv
push offset aPed_0
call near ptr _ZN12CAnimManager17RegisterAnimBlockEPKc
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
