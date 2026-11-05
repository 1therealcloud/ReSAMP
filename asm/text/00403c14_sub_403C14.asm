.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4027CD:near
extern unk_c9e0c4:byte
public _sub_403C14
public loc_403c25
public loc_403c2e
public loc_403c3c
public loc_403c65
public loc_403c6e
public loc_403c6f
.text segment byte public use32 'CODE'
_sub_403C14:
cmp esi, 8
jae short loc_403c3c
cmp bh, 058h
je short loc_403c25
cmp bh, 059h
je short loc_403c25
jmp short loc_403c2e
loc_403c25:
mov word ptr ds:[unk_c9e0c4], 018h
loc_403c2e:
xor eax, eax
xor ebx, ebx
xor edx, edx
mov ecx, 0FFFFFFF9h
stc
jmp short loc_403c6f
loc_403c3c:
push eax
push edx
push ecx
push edi
mov edx, eax
mov ecx, esi
mov eax, 3
call near ptr _sub_4027CD
pop edi
pop ecx
pop edx
pop eax
jae short loc_403c6f
mov ecx, 0FFFFFFF7h
cmp bh, 058h
je short loc_403c65
cmp bh, 059h
je short loc_403c65
jmp short loc_403c6e
loc_403c65:
mov word ptr ds:[unk_c9e0c4], 018h
loc_403c6e:
stc
loc_403c6f:
ret
.text ends
end
