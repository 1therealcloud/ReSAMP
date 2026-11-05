.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed3SayEtjfhhh:near
extern _rand:near
public _ZN11CAutomobile11PlayCarHornEv
public loc_6a3792
public loc_6a37b0
public loc_6a37f3
public loc_6a37ff
public loc_6a3817
.text segment byte public use32 'CODE'
_ZN11CAutomobile11PlayCarHornEv:
push esi
mov esi, ecx
mov ax, word ptr [esi + 045Ch]
test ax, ax
je short loc_6a3792
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_6a3792
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 028h
jne near ptr loc_6a3817
loc_6a3792:
mov eax, dword ptr [esi + 0514h]
test eax, eax
jne short loc_6a3817
mov al, byte ptr [esi + 0519h]
test al, al
jbe short loc_6a37b0
dec al
mov byte ptr [esi + 0519h], al
pop esi
ret
loc_6a37b0:
call near ptr _rand
and al, 07Fh
sub al, 06Ah
mov byte ptr [esi + 0519h], al
and eax, 7
cmp eax, 2
jb short loc_6a37f3
cmp eax, 4
mov ecx, dword ptr [esi + 0460h]
jae short loc_6a37ff
test ecx, ecx
je short loc_6a37f3
test byte ptr [esi + 03DBh], 1
je short loc_6a37f3
push 0
push 0
push 0
push 03F800000h
push 0
push 016h
call near ptr _ZN4CPed3SayEtjfhhh
loc_6a37f3:
mov dword ptr [esi + 0514h], 02Dh
pop esi
ret
loc_6a37ff:
test ecx, ecx
je short loc_6a3817
push 0
push 0
push 0
push 03F800000h
push 0
push 016h
call near ptr _ZN4CPed3SayEtjfhhh
loc_6a3817:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
