.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86DAC4__m20
public loc_622ca8
.text segment byte public use32 'CODE'
CTask_86DAC4__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0CBh
jne short loc_622ca8
xor eax, eax
pop esi
ret 4
loc_622ca8:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
