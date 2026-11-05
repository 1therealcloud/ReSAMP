.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxPipelineFindNodeByIndex
public loc_806bdd
.text segment byte public use32 'CODE'
_RxPipelineFindNodeByIndex:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_806bdd
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [ecx + 4]
cmp eax, edx
jae short loc_806bdd
mov ecx, dword ptr [ecx + 8]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*8]
ret
loc_806bdd:
xor eax, eax
ret
.text ends
end
