.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem16num_menus_in_useE:byte
public _sub_558DC0
.text segment byte public use32 'CODE'
_sub_558DC0:
mov al, byte ptr ds:[_ZN11CMenuSystem16num_menus_in_useE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
