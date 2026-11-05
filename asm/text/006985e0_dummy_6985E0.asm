.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_6985E0
public loc_698609
.text segment byte public use32 'CODE'
dummy_6985E0:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
mov byte ptr [esi], 0
mov byte ptr [eax], 0
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 03FBh
jl short loc_698609
cmp eax, 03FDh
jg short loc_698609
mov byte ptr [esi], 1
loc_698609:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
