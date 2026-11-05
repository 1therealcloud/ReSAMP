.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __callnewh:near
extern __heap_alloc:near
public __nh_malloc
public loc_824232
public loc_824254
public loc_824256
.text segment byte public use32 'CODE'
__nh_malloc:
cmp dword ptr [esp + 4], -020h
ja short loc_824254
loc_824232:
push dword ptr [esp + 4]
call near ptr __heap_alloc
test eax, eax
pop ecx
jne short loc_824256
cmp dword ptr [esp + 8], eax
je short loc_824256
push dword ptr [esp + 4]
call near ptr __callnewh
test eax, eax
pop ecx
jne short loc_824232
loc_824254:
xor eax, eax
loc_824256:
ret
.text ends
end
