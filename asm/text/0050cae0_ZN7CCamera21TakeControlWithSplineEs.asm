.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera21TakeControlWithSplineEs
.text segment byte public use32 'CODE'
_ZN7CCamera21TakeControlWithSplineEs:
xor al, al
mov byte ptr [ecx + 02Bh], al
mov byte ptr [ecx + 02Ch], al
mov byte ptr [ecx + 01Dh], al
mov ax, word ptr [esp + 4]
mov word ptr [ecx + 0C38h], 011h
mov word ptr [ecx + 0C3Ch], ax
mov byte ptr [ecx + 032h], 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
