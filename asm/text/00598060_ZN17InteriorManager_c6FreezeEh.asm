.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17InteriorManager_c6FreezeEh
.text segment byte public use32 'CODE'
_ZN17InteriorManager_c6FreezeEh:
mov al, byte ptr [esp + 4]
mov byte ptr [ecx + 04750h], al
ret 4
db 090h,090h,090h
.text ends
end
