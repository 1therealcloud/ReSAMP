.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PlayerSniperBulletStart:byte
extern unk_c88740:byte
public _ZN11CBulletInfo10InitialiseEv
public loc_735fe0
.text segment byte public use32 'CODE'
_ZN11CBulletInfo10InitialiseEv:
mov eax, offset unk_c88740
xor ecx, ecx
jmp short loc_735fe0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_735fe0:
mov byte ptr [eax + 0Ch], cl
mov dword ptr [eax], 016h
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 4], ecx
add eax, 02Ch
cmp eax, offset PlayerSniperBulletStart
jl short loc_735fe0
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
