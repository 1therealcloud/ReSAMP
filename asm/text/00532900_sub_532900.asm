.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_532900
public loc_53290d
.text segment byte public use32 'CODE'
_sub_532900:
mov al, byte ptr [ecx + 0Ch]
cmp al, 0EFh
jae short loc_53290d
add al, 010h
mov byte ptr [ecx + 0Ch], al
ret
loc_53290d:
mov byte ptr [ecx + 0Ch], 0FFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
