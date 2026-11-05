.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ac68:byte
public __callnewh
public loc_826a6f
.text segment byte public use32 'CODE'
__callnewh:
mov eax, dword ptr ds:[unk_c9ac68]
test eax, eax
je short loc_826a6f
push dword ptr [esp + 4]
call eax
test eax, eax
pop ecx
je short loc_826a6f
xor eax, eax
inc eax
ret
loc_826a6f:
xor eax, eax
ret
.text ends
end
