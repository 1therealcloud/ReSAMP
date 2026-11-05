.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_40f590:near
public _sub_40FA30
public loc_40fa3c
.text segment byte public use32 'CODE'
_sub_40FA30:
mov ecx, dword ptr [ecx + 02Ch]
test ecx, ecx
je short loc_40fa3c
jmp near ptr sub_40f590
loc_40fa3c:
ret
db 090h,090h,090h
.text ends
end
