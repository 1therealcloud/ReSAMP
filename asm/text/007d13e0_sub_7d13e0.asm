.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d13e0
public loc_7d140b
public loc_7d140e
public loc_7d1423
public loc_7d1437
.text segment byte public use32 'CODE'
sub_7d13e0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 070h]
or ch, 080h
mov dword ptr [eax + 070h], ecx
movzx cx, byte ptr [esp + 8]
mov word ptr [eax + 012Eh], cx
mov ecx, dword ptr [esp + 0Ch]
cmp ecx, 1
mov ecx, dword ptr [eax + 06Ch]
jne short loc_7d140b
or cl, 080h
jmp short loc_7d140e
loc_7d140b:
and cl, 07Fh
loc_7d140e:
mov dword ptr [eax + 06Ch], ecx
mov cl, byte ptr [eax + 0126h]
cmp cl, 2
jne short loc_7d1423
mov byte ptr [eax + 012Bh], 4
loc_7d1423:
test cl, cl
jne short loc_7d1437
cmp byte ptr [eax + 0127h], 8
jb short loc_7d1437
mov byte ptr [eax + 012Bh], 2
loc_7d1437:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
