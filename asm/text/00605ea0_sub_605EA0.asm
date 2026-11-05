.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_602A90:near
public _sub_605EA0
.text segment byte public use32 'CODE'
_sub_605EA0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [ecx]
push esi
mov esi, eax
sar esi, 8
imul esi, esi, 0294h
push eax
add esi, edx
call near ptr _sub_602A90
mov eax, esi
pop esi
ret 4
.text ends
end
