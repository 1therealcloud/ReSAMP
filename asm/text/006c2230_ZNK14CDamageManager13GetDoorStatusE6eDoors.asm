.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK14CDamageManager13GetDoorStatusE6eDoors
public loc_6c2245
.text segment byte public use32 'CODE'
_ZNK14CDamageManager13GetDoorStatusE6eDoors:
mov eax, dword ptr [esp + 4]
test eax, eax
jl short loc_6c2245
cmp eax, 6
jge short loc_6c2245
movzx eax, byte ptr [ecx + eax*1 + 9]
ret 4
loc_6c2245:
mov eax, 4
ret 4
db 090h,090h,090h
.text ends
end
