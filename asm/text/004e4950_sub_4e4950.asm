.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern unk_b61414:byte
public sub_4e4950
public loc_4e4960
public loc_4e4986
public loc_4e4993
.text segment byte public use32 'CODE'
sub_4e4950:
push esi
push edi
movsx edi, word ptr ds:[unk_b61414]
xor ecx, ecx
jmp short loc_4e4960
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4e4960:
movsx eax, cx
add eax, edi
cdq
mov esi, 5
idiv esi
mov esi, edx
movsx eax, si
imul eax, eax, 01Ch
cmp word ptr [eax + _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE], 0
je short loc_4e4986
inc ecx
cmp cx, 5
jl short loc_4e4960
loc_4e4986:
cmp cx, 5
jne short loc_4e4993
pop edi
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop esi
ret
loc_4e4993:
movsx eax, si
inc eax
cdq
mov ecx, 5
idiv ecx
pop edi
mov ax, si
pop esi
mov word ptr ds:[unk_b61414], dx
ret
db 090h,090h,090h,090h
.text ends
end
