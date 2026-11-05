.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?ExFilterRethrow@@YAHPAU_EXCEPTION_POINTERS@@@Z
public loc_82708b
.text segment byte public use32 'CODE'
?ExFilterRethrow@@YAHPAU_EXCEPTION_POINTERS@@@Z:
mov eax, dword ptr [eax]
cmp dword ptr [eax], 0E06D7363h
jne short loc_82708b
cmp dword ptr [eax + 010h], 3
jne short loc_82708b
cmp dword ptr [eax + 014h], 019930520h
jne short loc_82708b
cmp dword ptr [eax + 01Ch], 0
jne short loc_82708b
xor eax, eax
inc eax
ret
loc_82708b:
xor eax, eax
ret
.text ends
end
