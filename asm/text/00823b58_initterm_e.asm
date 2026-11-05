.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __initterm_e
public loc_823b5f
public loc_823b6b
public loc_823b6e
public loc_823b74
.text segment byte public use32 'CODE'
__initterm_e:
push esi
mov esi, eax
xor eax, eax
jmp short loc_823b6e
loc_823b5f:
test eax, eax
jne short loc_823b74
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_823b6b
call ecx
loc_823b6b:
add esi, 4
loc_823b6e:
cmp esi, dword ptr [esp + 8]
jb short loc_823b5f
loc_823b74:
pop esi
ret
.text ends
end
