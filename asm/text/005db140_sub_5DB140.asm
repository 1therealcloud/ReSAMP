.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CPPTriPlantBuffer5FlushEv:near
public _sub_5DB140
public loc_5db155
.text segment byte public use32 'CODE'
_sub_5DB140:
mov edx, dword ptr [esp + 4]
push esi
mov esi, ecx
mov eax, dword ptr [esi]
add eax, edx
cmp eax, 020h
jle short loc_5db155
call near ptr _ZN17CPPTriPlantBuffer5FlushEv
loc_5db155:
mov ecx, dword ptr [esi]
imul ecx, ecx, 05Ch
lea eax, [ecx + esi*1 + 4]
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
