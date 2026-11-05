.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern unk_b7cb8c:byte
public _ZN7CWanted15UpdateEachFrameEv
public loc_562381
public loc_562388
.text segment byte public use32 'CODE'
_ZN7CWanted15UpdateEachFrameEv:
push -1
call near ptr _Z16FindPlayerWantedi
mov cl, byte ptr [eax + 01Eh]
add esp, 4
test cl, 7
jne short loc_562381
mov eax, dword ptr [eax + 02Ch]
cmp eax, 3
je short loc_562388
jle short loc_562381
cmp eax, 6
jle short loc_562388
loc_562381:
mov byte ptr ds:[unk_b7cb8c], 1
loc_562388:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
