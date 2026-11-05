.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera15SetWideScreenOnEv
.text segment byte public use32 'CODE'
_ZN7CCamera15SetWideScreenOnEv:
mov byte ptr [ecx + 03Dh], 1
mov byte ptr [ecx + 03Ch], 0
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
