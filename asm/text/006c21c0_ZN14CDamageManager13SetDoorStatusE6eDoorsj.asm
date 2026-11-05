.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CDamageManager13SetDoorStatusE6eDoorsj
public loc_6c21d5
.text segment byte public use32 'CODE'
_ZN14CDamageManager13SetDoorStatusE6eDoorsj:
mov eax, dword ptr [esp + 4]
test eax, eax
jl short loc_6c21d5
cmp eax, 6
jge short loc_6c21d5
mov dl, byte ptr [esp + 8]
mov byte ptr [eax + ecx*1 + 9], dl
loc_6c21d5:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
