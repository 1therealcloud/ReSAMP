.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_82d520:near
extern unk_8e2eb4:byte
extern unk_c9ac58:byte
extern unk_c9add0:byte
public __FF_MSGBANNER
public loc_82d6d8
public loc_82d6ee
public loc_82d6f9
.text segment byte public use32 'CODE'
__FF_MSGBANNER:
mov eax, dword ptr ds:[unk_c9ac58]
cmp eax, 1
je short loc_82d6d8
test eax, eax
jne short loc_82d6f9
cmp dword ptr ds:[unk_8e2eb4], 1
jne short loc_82d6f9
loc_82d6d8:
push 0FCh
call near ptr sub_82d520
mov eax, dword ptr ds:[unk_c9add0]
test eax, eax
pop ecx
je short loc_82d6ee
call eax
loc_82d6ee:
push 0FFh
call near ptr sub_82d520
pop ecx
loc_82d6f9:
ret
.text ends
end
