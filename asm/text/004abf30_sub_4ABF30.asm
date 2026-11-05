.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4ABF30
.text segment byte public use32 'CODE'
_sub_4ABF30:
mov al, byte ptr [ecx + 0Dh]
shl al, 2
movsx eax, al
sar eax, 4
ret
db 090h,090h,090h
.text ends
end
