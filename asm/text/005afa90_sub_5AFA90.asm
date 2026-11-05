.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5AFA90
public loc_5afa94
public loc_5afaa0
public loc_5afaa3
public loc_5afaac
public loc_5afab5
public loc_5afaca
.text segment byte public use32 'CODE'
_sub_5AFA90:
mov eax, dword ptr [esp + 4]
loc_5afa94:
mov cl, byte ptr [eax]
cmp cl, 0Ah
je short loc_5afaa0
cmp cl, 0Dh
jne short loc_5afaa3
loc_5afaa0:
inc eax
jmp short loc_5afa94
loc_5afaa3:
mov cl, byte ptr [eax]
test cl, cl
jne short loc_5afaac
xor eax, eax
ret
loc_5afaac:
cmp cl, 0Ah
mov edx, dword ptr [esp + 8]
je short loc_5afaca
loc_5afab5:
cmp cl, 0Dh
je short loc_5afaca
test cl, cl
je short loc_5afaca
mov byte ptr [edx], cl
mov cl, byte ptr [eax + 1]
inc edx
inc eax
cmp cl, 0Ah
jne short loc_5afab5
loc_5afaca:
mov byte ptr [edx], 0
ret
db 090h,090h
.text ends
end
