.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ac299:near
extern sub_7ac317:near
extern sub_7ac3b6:near
extern sub_7ac5e2:near
public sub_7ac5af
public loc_7ac5cc
.text segment byte public use32 'CODE'
sub_7ac5af:
call near ptr sub_7ac299
test eax, eax
db 074h,027h ; je 0x7ac5df
call near ptr sub_7ac317
test eax, eax
je short loc_7ac5cc
push dword ptr [esp + 4]
call near ptr sub_7ac5e2
db 0EBh,012h ; jmp 0x7ac5de
loc_7ac5cc:
call near ptr sub_7ac3b6
test eax, eax
db 074h,0Ah ; je 0x7ac5df
.text ends
end
