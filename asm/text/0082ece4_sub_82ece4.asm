.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
public sub_82ece4
public loc_82ece9
public loc_82ecfc
public loc_82ed0d
public loc_82ed0f
.text segment byte public use32 'CODE'
sub_82ece4:
push dword ptr [ebp + 8]
call edi
loc_82ece9:
pop ecx
mov eax, dword ptr [ebp + 8]
cmp eax, 8
je short loc_82ecfc
cmp eax, 0Bh
je short loc_82ecfc
cmp eax, 4
jne short loc_82ed0d
loc_82ecfc:
mov ecx, dword ptr [ebp - 028h]
mov dword ptr [ebx + 058h], ecx
cmp eax, 8
jne short loc_82ed0d
mov eax, dword ptr [ebp - 02Ch]
mov dword ptr [ebx + 05Ch], eax
loc_82ed0d:
xor eax, eax
loc_82ed0f:
call near ptr __SEH_epilog
ret
.text ends
end
