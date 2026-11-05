.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_509970
.text segment byte public use32 'CODE'
_sub_509970:
mov eax, dword ptr [esp + 4]
mov dl, byte ptr [esp + 8]
mov dword ptr [ecx + 030h], eax
mov byte ptr [ecx + 014h], dl
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
