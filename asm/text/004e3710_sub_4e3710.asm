.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_4d8ef0:near
extern unk_b613e4:byte
public sub_4e3710
public loc_4e3720
public loc_4e374d
public loc_4e3753
public loc_4e376a
public loc_4e3779
public loc_4e3782
public loc_4e379a
.text segment byte public use32 'CODE'
sub_4e3710:
push ebx
push esi
push edi
xor bl, bl
xor edi, edi
mov esi, offset _ZN23CAEPedSpeechAudioEntity16s_PedSpeechSlotsE
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4e3720:
cmp word ptr [esi], 1
jne short loc_4e374d
xor eax, eax
mov ax, word ptr [esi + 0Ch]
xor ecx, ecx
mov cx, word ptr [esi + 0Eh]
lea edx, [edi + 014h]
push edx
push eax
push ecx
mov ecx, offset AEAudioHardware
call near ptr sub_4d8ef0
test al, al
je short loc_4e374d
mov word ptr [esi], 2
jmp short loc_4e3753
loc_4e374d:
cmp word ptr [esi], 2
jne short loc_4e376a
loc_4e3753:
mov eax, dword ptr [esi + 010h]
cmp eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
ja short loc_4e376a
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_4e379a
mov edx, dword ptr [ecx]
call dword ptr [edx + 0Ch]
loc_4e376a:
mov ax, word ptr [esi]
db 066h,03Dh,05h,00h ; cmp ax, 5
je short loc_4e3779
db 066h,03Dh,03h,00h ; cmp ax, 3
jne short loc_4e3782
loc_4e3779:
mov al, byte ptr [esi + 018h]
test al, al
je short loc_4e3782
mov bl, 1
loc_4e3782:
inc edi
add esi, 01Ch
cmp di, 6
jl short loc_4e3720
test bl, bl
pop edi
setne al
pop esi
mov byte ptr ds:[unk_b613e4], al
pop ebx
ret
loc_4e379a:
mov word ptr [esi], 0
jmp short loc_4e3782
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
