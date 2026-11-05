.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern unk_858c80:byte
public sub_4f4f70
public loc_4f4fb8
.text segment byte public use32 'CODE'
sub_4f4f70:
xor eax, eax
mov ax, word ptr [ecx + 0DEh]
push 028h
mov ecx, offset AEAudioHardware
push eax
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je short loc_4f4fb8
mov ecx, dword ptr [esp + 4]
cmp word ptr [ecx + 022h], 0
jg short loc_4f4fb8
mov al, byte ptr [ecx + 039h]
test al, al
jne short loc_4f4fb8
fld dword ptr [ecx + 040h]
fcomp dword ptr ds:[unk_858c80]
fnstsw ax
test ah, 041h
je short loc_4f4fb8
mov al, byte ptr [ecx + 046h]
test al, al
je short loc_4f4fb8
xor al, al
ret 4
loc_4f4fb8:
mov al, 1
ret 4
db 090h,090h,090h
.text ends
end
