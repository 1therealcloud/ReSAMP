.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpHAnimHierarchyDetach
public loc_7c5000
public loc_7c5017
.text segment byte public use32 'CODE'
_RpHAnimHierarchyDetach:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
mov edx, dword ptr [eax + 4]
test edx, edx
jle short loc_7c5017
xor edx, edx
push edi
loc_7c5000:
mov edi, dword ptr [eax + 010h]
inc ecx
mov dword ptr [edi + edx*1 + 0Ch], 0
mov edi, dword ptr [eax + 4]
add edx, 010h
cmp ecx, edi
jl short loc_7c5000
pop edi
loc_7c5017:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
