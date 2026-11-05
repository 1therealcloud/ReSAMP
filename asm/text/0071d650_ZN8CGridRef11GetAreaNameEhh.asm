.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gta_empty_string:byte
public _ZN8CGridRef11GetAreaNameEhh
public loc_71d666
.text segment byte public use32 'CODE'
_ZN8CGridRef11GetAreaNameEhh:
mov cl, byte ptr [esp + 4]
mov al, 0Ah
db 03Ah,0C8h ; cmp cl, al
jae short loc_71d666
cmp byte ptr [esp + 8], al
jae short loc_71d666
mov eax, offset gta_empty_string
ret
loc_71d666:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
