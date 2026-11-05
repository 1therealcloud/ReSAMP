.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK11CEventGroup8HasEventEPK6CEvent
public loc_4ab6b1
public loc_4ab6bd
public loc_4ab6c3
.text segment byte public use32 'CODE'
_ZNK11CEventGroup8HasEventEPK6CEvent:
mov edx, dword ptr [ecx + 8]
push esi
xor eax, eax
test edx, edx
jle short loc_4ab6bd
mov esi, dword ptr [esp + 8]
add ecx, 0Ch
loc_4ab6b1:
cmp dword ptr [ecx], esi
je short loc_4ab6c3
inc eax
add ecx, 4
cmp eax, edx
jl short loc_4ab6b1
loc_4ab6bd:
xor al, al
pop esi
ret 4
loc_4ab6c3:
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
