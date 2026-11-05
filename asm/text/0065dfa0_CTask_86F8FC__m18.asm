.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86F8FC__m18
public loc_65dfd0
public loc_65dfd6
.text segment byte public use32 'CODE'
CTask_86F8FC__m18:
mov ecx, dword ptr [ecx + 8]
test ecx, ecx
push esi
je short loc_65dfd6
mov edx, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [ecx]
push edx
mov edx, dword ptr [esp + 010h]
push edx
push esi
call dword ptr [eax + 018h]
test al, al
je short loc_65dfd0
and dword ptr [esi + 0474h], 0FFBFFFFFh
mov al, 1
pop esi
ret 0Ch
loc_65dfd0:
xor al, al
pop esi
ret 0Ch
loc_65dfd6:
mov eax, dword ptr [esp + 8]
and dword ptr [eax + 0474h], 0FFBFFFFFh
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
