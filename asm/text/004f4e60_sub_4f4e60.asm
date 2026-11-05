.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CAEVehicleAudioEntity15RequestBankSlotEs:near
extern unk_b6b9a2:byte
public sub_4f4e60
public loc_4f4e83
public loc_4f4e99
public loc_4f4e9b
public loc_4f4eb2
.text segment byte public use32 'CODE'
sub_4f4e60:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
jne short loc_4f4eb2
mov cx, word ptr ds:[unk_b6b9a2]
xor edx, edx
mov eax, 1
push edi
loc_4f4e83:
movsx edi, ax
cmp word ptr [edi*4 + unk_b6b9a2], cx
jl short loc_4f4e99
inc eax
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jl short loc_4f4e83
jmp short loc_4f4e9b
loc_4f4e99:
mov edx, eax
loc_4f4e9b:
movsx eax, dx
push esi
mov word ptr [eax*4 + unk_b6b9a2], 0
call near ptr _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
add esp, 4
pop edi
loc_4f4eb2:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
