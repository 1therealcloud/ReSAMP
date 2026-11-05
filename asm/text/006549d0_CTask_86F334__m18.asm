.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86F334__m18
public loc_6549f3
.text segment byte public use32 'CODE'
CTask_86F334__m18:
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
push esi
mov esi, dword ptr [esp + 8]
push edx
mov edx, dword ptr [esp + 010h]
push edx
push esi
call dword ptr [eax + 018h]
test al, al
je short loc_6549f3
and dword ptr [esi + 0478h], 0FFFFFFBFh
loc_6549f3:
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
