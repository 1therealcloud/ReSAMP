.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _x64toa@20:near
public __i64toa
public loc_835c73
public loc_835c76
.text segment byte public use32 'CODE'
__i64toa:
push ebp
mov ebp, esp
xor eax, eax
cmp dword ptr [ebp + 014h], 0Ah
jne short loc_835c76
cmp dword ptr [ebp + 0Ch], eax
jg short loc_835c76
jl short loc_835c73
cmp dword ptr [ebp + 8], eax
jae short loc_835c76
loc_835c73:
xor eax, eax
inc eax
loc_835c76:
push eax
push dword ptr [ebp + 014h]
mov eax, dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr _x64toa@20
mov eax, dword ptr [ebp + 010h]
pop ebp
ret
.text ends
end
