.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_40374C:near
extern _sub_403902:near
extern _sub_403C14:near
extern _sub_403C70:near
extern _sub_403C88:near
extern unk_c9e0b8:byte
extern unk_c9e0ba:byte
extern unk_c9e0bb:byte
extern unk_c9e0bc:byte
extern unk_c9e0be:byte
extern unk_c9e0c0:byte
public _sub_403B03
public loc_403b53
public loc_403b67
public loc_403b7b
public loc_403b7c
.text segment byte public use32 'CODE'
_sub_403B03:
call near ptr _sub_403C88
jb short loc_403b7b
call near ptr _sub_403C70
jae short loc_403b7c
call near ptr _sub_403C14
jb short loc_403b7b
mov word ptr ds:[unk_c9e0b8], di
mov byte ptr ds:[unk_c9e0ba], bh
mov byte ptr ds:[unk_c9e0bb], bl
mov word ptr ds:[unk_c9e0bc], cx
mov word ptr ds:[unk_c9e0be], dx
mov byte ptr ds:[unk_c9e0ba], bh
cmp bh, 03Ch
je short loc_403b53
cmp bh, 058h
je short loc_403b53
cmp bh, 03Dh
je short loc_403b67
cmp bh, 059h
je short loc_403b67
loc_403b53:
mov dword ptr ds:[unk_c9e0c0], esp
push esi
push eax
call near ptr _sub_40374C
add esp, 8
xor ecx, ecx
jmp short loc_403b7b
loc_403b67:
mov dword ptr ds:[unk_c9e0c0], esp
push esi
push eax
call near ptr _sub_403902
add esp, 8
xor ecx, ecx
jmp short loc_403b7b
loc_403b7b:
stc
loc_403b7c:
ret
.text ends
end
