.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5DF000
public loc_5df02c
.text segment byte public use32 'CODE'
_sub_5DF000:
mov eax, dword ptr [ecx + 0530h]
cmp eax, 026h
jg short loc_5df02c
cmp eax, 016h
je short loc_5df02c
cmp eax, 010h
je short loc_5df02c
cmp eax, 011h
je short loc_5df02c
cmp eax, 01Fh
je short loc_5df02c
cmp eax, 0Ch
je short loc_5df02c
cmp eax, 2
je short loc_5df02c
mov al, 1
ret
loc_5df02c:
xor al, al
ret
db 090h
.text ends
end
