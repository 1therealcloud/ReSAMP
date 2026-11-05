.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPad23ConversationYesJustDownEv
public loc_5411dd
public loc_5411f1
.text segment byte public use32 'CODE'
_ZN4CPad23ConversationYesJustDownEv:
cmp word ptr [ecx + 010Eh], 0
je short loc_5411dd
xor al, al
ret
loc_5411dd:
cmp word ptr [ecx + 016h], 0
je short loc_5411f1
cmp word ptr [ecx + 046h], 0
jne short loc_5411f1
mov eax, 1
ret
loc_5411f1:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
