.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern AESoundManager:byte
extern _ZN16CAEAudioHardware13LoadSoundBankEts:near
extern sub_4efc60:near
extern unk_b6b998:byte
extern unk_b6b9a0:byte
extern unk_b6b9a2:byte
public _ZN21CAEVehicleAudioEntity15RequestBankSlotEs
public loc_4f4d20
public loc_4f4d3b
public loc_4f4d4e
public loc_4f4d5f
public loc_4f4d70
public loc_4f4d96
public loc_4f4db3
.text segment byte public use32 'CODE'
_ZN21CAEVehicleAudioEntity15RequestBankSlotEs:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
or ebx, 0FFFFFFFFh
xor ecx, ecx
jmp short loc_4f4d20
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4f4d20:
movsx eax, cx
shl eax, 2
cmp word ptr [eax + unk_b6b9a0], bp
je short loc_4f4d4e
cmp word ptr [eax + unk_b6b9a2], 0
jg short loc_4f4d3b
mov ebx, ecx
loc_4f4d3b:
inc ecx
cmp cx, 0Ah
jl short loc_4f4d20
cmp bx, -1
jne short loc_4f4d5f
pop ebp
or ax, bx
pop ebx
ret
loc_4f4d4e:
movsx eax, cx
inc word ptr [eax*4 + unk_b6b9a2]
pop ebp
add eax, 7
pop ebx
ret
loc_4f4d5f:
push esi
push edi
movsx edi, word ptr ds:[unk_b6b998]
xor esi, esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4f4d70:
movsx eax, si
add eax, edi
cdq
mov ecx, 0Ah
idiv ecx
mov ecx, edx
movsx edx, cx
cmp word ptr [edx*4 + unk_b6b9a2], 0
jle short loc_4f4d96
inc esi
cmp si, 0Ah
jl short loc_4f4d70
jmp short loc_4f4db3
loc_4f4d96:
movsx eax, cx
inc word ptr [eax*4 + unk_b6b9a2]
inc eax
cdq
mov esi, 0Ah
idiv esi
mov ebx, ecx
mov word ptr ds:[unk_b6b998], dx
loc_4f4db3:
push 1
lea esi, [ebx + 7]
push esi
mov ecx, offset AESoundManager
call near ptr sub_4efc60
push esi
push ebp
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware13LoadSoundBankEts
movsx eax, bx
pop edi
pop esi
mov word ptr [eax*4 + unk_b6b9a0], bp
pop ebp
mov word ptr [eax*4 + unk_b6b9a2], 1
add eax, 7
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
