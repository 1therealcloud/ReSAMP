.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
public loc_7c51b9
public loc_7c51c8
public loc_7c51ca
.text segment byte public use32 'CODE'
_Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:
mov edx, dword ptr [esp + 4]
push esi
or eax, 0FFFFFFFFh
mov esi, dword ptr [edx + 010h]
mov edx, dword ptr [edx + 4]
xor ecx, ecx
push edi
test edx, edx
jle short loc_7c51ca
mov edi, dword ptr [esp + 010h]
loc_7c51b9:
cmp edi, dword ptr [esi]
je short loc_7c51c8
inc ecx
add esi, 010h
cmp ecx, edx
jl short loc_7c51b9
pop edi
pop esi
ret
loc_7c51c8:
mov eax, ecx
loc_7c51ca:
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end
