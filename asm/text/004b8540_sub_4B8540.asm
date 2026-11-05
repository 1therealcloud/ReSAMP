.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4B8540
.text segment byte public use32 'CODE'
_sub_4B8540:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 010h], eax
mov al, byte ptr [esp + 0Ch]
mov dword ptr [ecx + 014h], edx
mov byte ptr [ecx + 0Dh], al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
