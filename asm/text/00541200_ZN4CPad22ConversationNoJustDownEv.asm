.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad22ConversationNoJustDownEv
public loc_54120d
public loc_541221
.text segment byte public use32 'CODE'
_ZN4CPad22ConversationNoJustDownEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_54120d
xor al, al
ret
loc_54120d:
cmp word ptr [ecx + 014h], 0
je short loc_541221
cmp word ptr [ecx + 044h], 0
jne short loc_541221
mov eax, 1
ret
loc_541221:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
