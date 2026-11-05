.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_411BB0
.text segment byte public use32 'CODE'
_sub_411BB0:
mov eax, dword ptr [esp + 4]
mov dx, word ptr [eax]
add ecx, 020h
mov word ptr [ecx], dx
mov al, byte ptr [eax + 2]
mov byte ptr [ecx + 2], al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
