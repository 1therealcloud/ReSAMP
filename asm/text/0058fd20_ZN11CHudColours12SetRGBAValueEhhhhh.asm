.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CHudColours12SetRGBAValueEhhhhh
.text segment byte public use32 'CODE'
_ZN11CHudColours12SetRGBAValueEhhhhh:
movzx eax, byte ptr [esp + 4]
mov dl, byte ptr [esp + 0Ch]
lea eax, [ecx + eax*4]
mov cl, byte ptr [esp + 8]
mov byte ptr [eax], cl
mov cl, byte ptr [esp + 010h]
mov byte ptr [eax + 1], dl
mov dl, byte ptr [esp + 014h]
mov byte ptr [eax + 2], cl
mov byte ptr [eax + 3], dl
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
