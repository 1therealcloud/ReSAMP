.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B1990
public loc_5b19a5
.text segment byte public use32 'CODE'
_sub_5B1990:
mov al, byte ptr [esp + 4]
test al, al
mov eax, dword ptr [ecx + 010h]
mov cl, byte ptr [eax]
je short loc_5b19a5
or cl, 010h
mov byte ptr [eax], cl
ret 4
loc_5b19a5:
and cl, 0EFh
mov byte ptr [eax], cl
ret 4
db 090h,090h,090h
.text ends
end
