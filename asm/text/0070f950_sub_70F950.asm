.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_70F950
public loc_70f986
public loc_70f98c
.text segment byte public use32 'CODE'
_sub_70F950:
mov eax, dword ptr [esp + 4]
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 4
jne short loc_70f98c
mov edx, dword ptr [eax + 01Ch]
shr edx, 7
not dl
test dl, 1
jne short loc_70f986
mov eax, dword ptr [eax + 0140h]
mov ecx, eax
shr ecx, 6
test cl, 1
jne short loc_70f986
shr eax, 0Ah
test al, 1
jne short loc_70f986
xor eax, eax
ret
loc_70f986:
mov eax, 1
ret
loc_70f98c:
xor al, al
ret
db 090h
.text ends
end
