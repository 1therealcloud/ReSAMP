.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4F3840
public loc_4f3857
.text segment byte public use32 'CODE'
_sub_4F3840:
cmp dword ptr [ecx + 018h], 010h
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 014h], eax
jb short loc_4f3857
mov ecx, dword ptr [ecx + 4]
mov byte ptr [ecx + eax*1], 0
ret 4
loc_4f3857:
mov byte ptr [ecx + eax*1 + 4], 0
ret 4
db 090h
.text ends
end
