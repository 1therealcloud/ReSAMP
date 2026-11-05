.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z21SetBaseModelInfoFlagsP14CBaseModelInfoj
public loc_5b3ae5
public loc_5b3ae8
public loc_5b3af2
public loc_5b3af5
public loc_5b3aff
public loc_5b3b02
public loc_5b3b0b
public loc_5b3b0e
public loc_5b3b1c
.text segment byte public use32 'CODE'
_Z21SetBaseModelInfoFlagsP14CBaseModelInfoj:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
add eax, 012h
test cl, 0Ch
je short loc_5b3ae5
or byte ptr [eax], 2
jmp short loc_5b3ae8
loc_5b3ae5:
and byte ptr [eax], 0FDh
loc_5b3ae8:
test cl, 8
je short loc_5b3af2
or byte ptr [eax], 4
jmp short loc_5b3af5
loc_5b3af2:
and byte ptr [eax], 0FBh
loc_5b3af5:
test cl, 040h
je short loc_5b3aff
or byte ptr [eax], 8
jmp short loc_5b3b02
loc_5b3aff:
and byte ptr [eax], 0F7h
loc_5b3b02:
test cl, cl
jns short loc_5b3b0b
or byte ptr [eax], 010h
jmp short loc_5b3b0e
loc_5b3b0b:
and byte ptr [eax], 0EFh
loc_5b3b0e:
shr ecx, 015h
not ecx
test cl, 1
je short loc_5b3b1c
or byte ptr [eax], 040h
ret
loc_5b3b1c:
and byte ptr [eax], 0BFh
ret
.text ends
end
