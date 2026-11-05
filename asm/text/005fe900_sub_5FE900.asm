.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5FE900
public loc_5fe90a
public loc_5fe91c
.text segment byte public use32 'CODE'
_sub_5FE900:
mov edx, dword ptr [ecx]
xor al, al
test edx, edx
jne short loc_5fe90a
mov al, 1
loc_5fe90a:
push esi
mov esi, dword ptr [ecx + 4]
inc edx
cmp edx, esi
mov dword ptr [ecx], edx
pop esi
jle short loc_5fe91c
mov dword ptr [ecx], 0
loc_5fe91c:
ret
db 090h,090h,090h
.text ends
end
