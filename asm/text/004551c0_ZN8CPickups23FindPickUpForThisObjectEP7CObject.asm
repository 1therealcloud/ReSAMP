.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPickups8aPickUpsE:byte
extern unk_9788c4:byte
extern unk_97d644:byte
public _ZN8CPickups23FindPickUpForThisObjectEP7CObject
public loc_4551cf
public loc_4551da
public loc_4551ed
.text segment byte public use32 'CODE'
_ZN8CPickups23FindPickUpForThisObjectEP7CObject:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov ecx, offset unk_9788c4
push ebx
lea esp, [esp]
loc_4551cf:
mov bl, byte ptr [ecx + 018h]
test bl, bl
je short loc_4551da
cmp dword ptr [ecx], edx
je short loc_4551ed
loc_4551da:
add ecx, 020h
inc eax
cmp ecx, offset unk_97d644
jl short loc_4551cf
mov eax, offset _ZN8CPickups8aPickUpsE
pop ebx
ret
loc_4551ed:
shl eax, 5
add eax, offset _ZN8CPickups8aPickUpsE
pop ebx
ret
db 04Ah,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
