.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPed23CanStrafeOrMouseControlEv
public loc_5df0c5
.text segment byte public use32 'CODE'
_ZN4CPed23CanStrafeOrMouseControlEv:
mov eax, dword ptr [ecx + 0530h]
cmp eax, 1
je short loc_5df0c5
cmp eax, 9
je short loc_5df0c5
cmp eax, 8
je short loc_5df0c5
test eax, eax
je short loc_5df0c5
cmp eax, 016h
je short loc_5df0c5
cmp eax, 010h
je short loc_5df0c5
cmp eax, 011h
je short loc_5df0c5
cmp eax, 029h
je short loc_5df0c5
cmp eax, 024h
je short loc_5df0c5
xor al, al
ret
loc_5df0c5:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
