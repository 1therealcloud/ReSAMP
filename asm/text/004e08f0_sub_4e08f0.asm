.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEBankLoader16LoadBankSlotFileEv:near
extern _ZN13CAEBankLoader18LoadBankLookupFileEv:near
extern _ZN13CAEBankLoader20LoadSFXPakLookupFileEv:near
extern sub_4dfb60:near
public sub_4e08f0
public loc_4e0917
public loc_4e091b
.text segment byte public use32 'CODE'
sub_4e08f0:
push esi
mov esi, ecx
call near ptr sub_4dfb60
call near ptr _ZN13CAEBankLoader16LoadBankSlotFileEv
test al, al
je short loc_4e0917
mov ecx, esi
call near ptr _ZN13CAEBankLoader18LoadBankLookupFileEv
test al, al
je short loc_4e0917
mov ecx, esi
call near ptr _ZN13CAEBankLoader20LoadSFXPakLookupFileEv
test al, al
jne short loc_4e091b
loc_4e0917:
xor al, al
pop esi
ret
loc_4e091b:
mov al, 1
mov byte ptr [esi + 014h], al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
