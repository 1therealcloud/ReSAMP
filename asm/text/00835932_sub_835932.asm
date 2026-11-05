.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __lock:near
extern __unlock:near
extern sub_83537e:near
extern unk_c9b06c:byte
public sub_835932
public loc_835957
public loc_83595f
.text segment byte public use32 'CODE'
sub_835932:
cmp dword ptr ds:[unk_c9b06c], 0
jne short loc_83595f
push 6
call near ptr __lock
cmp dword ptr ds:[unk_c9b06c], 0
pop ecx
jne short loc_835957
call near ptr sub_83537e
inc dword ptr ds:[unk_c9b06c]
loc_835957:
push 6
call near ptr __unlock
pop ecx
loc_83595f:
ret
.text ends
end
