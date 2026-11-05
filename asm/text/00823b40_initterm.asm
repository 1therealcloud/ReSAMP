.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __initterm
public loc_823b45
public loc_823b4d
public loc_823b50
.text segment byte public use32 'CODE'
__initterm:
push esi
mov esi, eax
jmp short loc_823b50
loc_823b45:
mov eax, dword ptr [esi]
test eax, eax
je short loc_823b4d
call eax
loc_823b4d:
add esi, 4
loc_823b50:
cmp esi, dword ptr [esp + 8]
jb short loc_823b45
pop esi
ret
.text ends
end
