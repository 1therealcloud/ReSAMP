.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_600500
public loc_60051b
.text segment byte public use32 'CODE'
_sub_600500:
mov ecx, dword ptr [esp + 4]
cmp byte ptr [ecx + 0484h], 2
mov al, 1
je short loc_60051b
mov edx, dword ptr [ecx + 046Ch]
db 084h,0F0h ; test al, dh
je short loc_60051b
xor al, al
loc_60051b:
ret 4
db 090h,090h
.text ends
end
