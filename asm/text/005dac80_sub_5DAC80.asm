.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5DAC80
public loc_5dac8e
.text segment byte public use32 'CODE'
_sub_5DAC80:
mov eax, dword ptr [esp + 4]
cmp eax, 4
jb short loc_5dac8e
xor al, al
ret 8
loc_5dac8e:
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + eax*4 + 0B88h], edx
mov al, 1
ret 8
db 090h,090h
.text ends
end
