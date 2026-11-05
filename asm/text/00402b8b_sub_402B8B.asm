.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_402A36:near
extern unk_c9e872:byte
extern unk_c9e8a2:byte
extern unk_c9e8b4:byte
extern unk_c9e8c5:byte
extern unk_c9e8e2:byte
extern unk_c9e9ae:byte
extern unk_c9e9b2:byte
extern unk_c9e9b6:byte
public _sub_402B8B
public loc_402ba8
public loc_402bb3
public loc_402bcf
public loc_402be1
public loc_402bf1
public loc_402c13
public loc_402c19
.text segment byte public use32 'CODE'
_sub_402B8B:
cmp dword ptr ds:[unk_c9e9ae], 2
je short loc_402bcf
cmp dword ptr ds:[unk_c9e9ae], 1
je short loc_402bb3
cmp dword ptr ds:[unk_c9e9ae], 0Ah
je short loc_402ba8
jmp short loc_402c13
loc_402ba8:
cmp dword ptr ds:[unk_c9e8e2], 0Ah
je short loc_402c13
jmp short loc_402c19
loc_402bb3:
call near ptr _sub_402A36
cmp eax, 0
jne short loc_402be1
lea eax, ds:[unk_c9e8b4]
mov dword ptr ds:[unk_c9e8a2], 09C402800h
jmp short loc_402bf1
loc_402bcf:
lea eax, ds:[unk_c9e9b6]
mov dword ptr ds:[unk_c9e8a2], 09C402800h
jmp short loc_402bf1
loc_402be1:
lea eax, ds:[unk_c9e8c5]
mov dword ptr ds:[unk_c9e8a2], 2
loc_402bf1:
push 0
push 0
push 3
push 0
push 3
push 0C0000000h
push eax
call dword ptr ds:[unk_c9e872]
cmp eax, -1
je short loc_402c19
mov esi, offset unk_c9e9b2
mov dword ptr [esi], eax
loc_402c13:
mov eax, 0
ret
loc_402c19:
mov eax, 0FFFFFF9Ch
ret
.text ends
end
