.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxClusterGetAttributes
public loc_8056ee
.text segment byte public use32 'CODE'
_RxClusterGetAttributes:
mov ecx, dword ptr [esp + 4]
or eax, 0FFFFFFFFh
test ecx, ecx
je short loc_8056ee
mov eax, dword ptr [ecx + 018h]
loc_8056ee:
ret
db 090h
.text ends
end
