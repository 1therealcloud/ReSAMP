.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d1f30
public loc_7d1f5e
.text segment byte public use32 'CODE'
sub_7d1f30:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d1f5e
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d1f5e
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 064h], ecx
mov cl, byte ptr [esp + 014h]
mov byte ptr [eax + 06Ch], cl
mov ecx, dword ptr [eax + 8]
or ch, 1
mov dword ptr [eax + 068h], edx
mov dword ptr [eax + 8], ecx
loc_7d1f5e:
ret
db 090h
.text ends
end
