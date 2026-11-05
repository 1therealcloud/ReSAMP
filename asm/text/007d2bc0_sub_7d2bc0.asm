.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d2bc0
public loc_7d2bde
.text segment byte public use32 'CODE'
sub_7d2bc0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d2bde
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d2bde
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax + 8]
not ecx
and edx, ecx
mov dword ptr [eax + 8], edx
loc_7d2bde:
ret
db 090h
.text ends
end
