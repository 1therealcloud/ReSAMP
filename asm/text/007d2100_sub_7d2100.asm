.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d2100
public loc_7d212e
.text segment byte public use32 'CODE'
sub_7d2100:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d212e
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d212e
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 070h], ecx
mov cl, byte ptr [esp + 014h]
mov byte ptr [eax + 078h], cl
mov ecx, dword ptr [eax + 8]
or cl, 080h
mov dword ptr [eax + 074h], edx
mov dword ptr [eax + 8], ecx
loc_7d212e:
ret
db 090h
.text ends
end
