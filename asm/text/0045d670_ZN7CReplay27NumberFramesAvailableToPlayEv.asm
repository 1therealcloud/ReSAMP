.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay16FindSizeOfPacketEh:near
extern _ZN7CReplay4ModeE:byte
extern _ZN7CReplay7BuffersE:byte
extern unk_97fb7c:byte
public _ZN7CReplay27NumberFramesAvailableToPlayEv
public loc_45d680
public loc_45d694
public loc_45d699
public loc_45d6ab
.text segment byte public use32 'CODE'
_ZN7CReplay27NumberFramesAvailableToPlayEv:
push esi
push edi
xor edi, edi
xor esi, esi
mov ecx, offset _ZN7CReplay7BuffersE
jmp short loc_45d680
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_45d680:
mov al, byte ptr [esi + unk_97fb7c]
test al, al
je short loc_45d6ab
xor eax, eax
mov al, byte ptr [ecx]
xor edx, edx
test al, al
je short loc_45d6ab
loc_45d694:
cmp al, 8
jne short loc_45d699
inc edi
loc_45d699:
push eax
call near ptr _ZN7CReplay16FindSizeOfPacketEh
add edx, eax
mov al, byte ptr [ecx + edx*1]
add esp, 4
test al, al
jne short loc_45d694
loc_45d6ab:
add ecx, 0186A0h
inc esi
cmp ecx, offset _ZN7CReplay4ModeE
jl short loc_45d680
mov eax, edi
pop edi
pop esi
ret
db 090h
.text ends
end
