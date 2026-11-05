.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern LightsCache:byte
extern MaxNumLights:byte
extern __rwD3D9LightsEqual:near
public __rwD3D9FindSimilarLight
public loc_7fa9ca
public loc_7fa9e0
public loc_7fa9e8
.text segment byte public use32 'CODE'
__rwD3D9FindSimilarLight:
push ebx
mov ebx, dword ptr ds:[MaxNumLights]
push ebp
push esi
xor esi, esi
push edi
test ebx, ebx
jle short loc_7fa9e0
mov edi, dword ptr ds:[LightsCache]
mov ebp, dword ptr [esp + 014h]
loc_7fa9ca:
push edi
push ebp
call near ptr __rwD3D9LightsEqual
add esp, 8
test eax, eax
jne short loc_7fa9e8
inc esi
add edi, 06Ch
cmp esi, ebx
jl short loc_7fa9ca
loc_7fa9e0:
pop edi
pop esi
pop ebp
or eax, 0FFFFFFFFh
pop ebx
ret
loc_7fa9e8:
cmp esi, ebx
jge short loc_7fa9e0
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
