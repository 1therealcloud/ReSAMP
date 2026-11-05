.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?AdjustPointer@@YAPAXPAXABUPMD@@@Z
public loc_8270ee
.text segment byte public use32 'CODE'
?AdjustPointer@@YAPAXPAXABUPMD@@@Z:
mov edx, dword ptr [ecx + 4]
push esi
mov esi, eax
mov eax, dword ptr [ecx]
add eax, esi
test edx, edx
jl short loc_8270ee
mov ecx, dword ptr [ecx + 8]
mov esi, dword ptr [edx + esi*1]
mov ecx, dword ptr [esi + ecx*1]
add ecx, edx
add eax, ecx
loc_8270ee:
pop esi
ret
.text ends
end
