.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed3SayEtjfhhh:near
extern _rand:near
public _ZN5CBike11PlayCarHornEv
public loc_6b70a2
public loc_6b70c0
public loc_6b7103
public loc_6b710f
public loc_6b7127
.text segment byte public use32 'CODE'
_ZN5CBike11PlayCarHornEv:
push esi
mov esi, ecx
mov ax, word ptr [esi + 045Ch]
test ax, ax
je short loc_6b70a2
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_6b70a2
mov al, byte ptr [esi + 036h]
and al, 0F8h
cmp al, 028h
jne near ptr loc_6b7127
loc_6b70a2:
mov eax, dword ptr [esi + 0514h]
test eax, eax
jne short loc_6b7127
mov al, byte ptr [esi + 0519h]
test al, al
jbe short loc_6b70c0
dec al
mov byte ptr [esi + 0519h], al
pop esi
ret
loc_6b70c0:
call near ptr _rand
and al, 07Fh
sub al, 06Ah
mov byte ptr [esi + 0519h], al
and eax, 7
cmp eax, 2
jb short loc_6b7103
cmp eax, 4
mov ecx, dword ptr [esi + 0460h]
jae short loc_6b710f
test ecx, ecx
je short loc_6b7103
test byte ptr [esi + 03DBh], 1
je short loc_6b7103
push 0
push 0
push 0
push 03F800000h
push 0
push 016h
call near ptr _ZN4CPed3SayEtjfhhh
loc_6b7103:
mov dword ptr [esi + 0514h], 02Dh
pop esi
ret
loc_6b710f:
test ecx, ecx
je short loc_6b7127
push 0
push 0
push 0
push 03F800000h
push 0
push 016h
call near ptr _ZN4CPed3SayEtjfhhh
loc_6b7127:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
