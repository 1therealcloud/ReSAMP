.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5A6F50
.text segment byte public use32 'CODE'
_sub_5A6F50:
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 4]
mov dl, byte ptr [eax + ecx*1]
add eax, ecx
xor dl, byte ptr [esp + 8]
mov cl, byte ptr [eax]
and dl, 07Fh
xor cl, dl
mov byte ptr [eax], cl
ret 8
db 090h,090h,090h,090h
.text ends
end
