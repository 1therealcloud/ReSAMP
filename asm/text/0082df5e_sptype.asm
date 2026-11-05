.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __sptype
public loc_82df76
public loc_82df88
public loc_82df9b
public loc_82dfb0
public loc_82dfb2
public loc_82dfb5
.text segment byte public use32 'CODE'
__sptype:
push ebp
mov ebp, esp
xor edx, edx
cmp dword ptr [ebp + 0Ch], 07FF00000h
jne short loc_82df76
cmp dword ptr [ebp + 8], edx
jne short loc_82df88
xor eax, eax
inc eax
pop ebp
ret
loc_82df76:
cmp dword ptr [ebp + 0Ch], 0FFF00000h
jne short loc_82df88
cmp dword ptr [ebp + 8], edx
jne short loc_82df88
push 2
jmp short loc_82dfb2
loc_82df88:
mov ecx, dword ptr [ebp + 0Eh]
mov eax, 07FF8h
and ecx, eax
cmp cx, ax
jne short loc_82df9b
push 3
jmp short loc_82dfb2
loc_82df9b:
cmp cx, 07FF0h
jne short loc_82dfb5
test dword ptr [ebp + 0Ch], 07FFFFh
jne short loc_82dfb0
cmp dword ptr [ebp + 8], edx
je short loc_82dfb5
loc_82dfb0:
push 4
loc_82dfb2:
pop eax
pop ebp
ret
loc_82dfb5:
xor eax, eax
pop ebp
ret
.text ends
end
