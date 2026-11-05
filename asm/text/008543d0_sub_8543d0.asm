.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13cTransmissionC2Ev:near
extern mod_HandlingManager:byte
extern unk_c2ba08:byte
public sub_8543d0
public loc_8543e0
.text segment byte public use32 'CODE'
sub_8543d0:
push esi
push edi
mov esi, offset unk_c2ba08
mov edi, 0D2h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_8543e0:
mov ecx, esi
call near ptr _ZN13cTransmissionC2Ev
add esi, 0E0h
dec edi
jne short loc_8543e0
mov ecx, 03189h
xor eax, eax
mov edi, offset mod_HandlingManager
rep stosd
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
