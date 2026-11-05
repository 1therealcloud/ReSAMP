.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CRGBAC2Ehhhh
.text segment byte public use32 'CODE'
_ZN5CRGBAC2Ehhhh:
mov dl, byte ptr [esp + 8]
mov eax, ecx
mov cl, byte ptr [esp + 4]
mov byte ptr [eax], cl
mov cl, byte ptr [esp + 0Ch]
mov byte ptr [eax + 1], dl
mov dl, byte ptr [esp + 010h]
mov byte ptr [eax + 2], cl
mov byte ptr [eax + 3], dl
ret 010h
.text ends
end
