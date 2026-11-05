.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_826c49:near
extern sub_826d59:near
extern sub_826dc1:near
public __cfltcvt
public loc_826e89
public loc_826e9c
public loc_826ead
.text segment byte public use32 'CODE'
__cfltcvt:
push ebp
mov ebp, esp
cmp dword ptr [ebp + 010h], 065h
je short loc_826e9c
cmp dword ptr [ebp + 010h], 045h
je short loc_826e9c
cmp dword ptr [ebp + 010h], 066h
jne short loc_826e89
push dword ptr [ebp + 014h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr sub_826d59
add esp, 0Ch
pop ebp
ret
loc_826e89:
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr sub_826dc1
jmp short loc_826ead
loc_826e9c:
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr sub_826c49
loc_826ead:
add esp, 010h
pop ebp
ret
.text ends
end
