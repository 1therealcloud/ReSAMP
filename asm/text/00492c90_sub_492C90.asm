.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_492C90
.text segment byte public use32 'CODE'
_sub_492C90:
mov al, byte ptr [esp + 4]
mov ecx, dword ptr [ecx + 0480h]
test al, al
setne al
mov byte ptr [ecx + 084h], al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
