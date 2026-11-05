.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86E358__m18
public loc_6338b1
public loc_6338c3
public loc_6338d0
.text segment byte public use32 'CODE'
CTask_86E358__m18:
cmp dword ptr [esp + 8], 2
jne short loc_6338d0
push esi
push edi
lea esi, [ecx + 8]
mov edi, 4
loc_6338b1:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_6338c3
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi], 0
loc_6338c3:
add esi, 4
dec edi
jne short loc_6338b1
pop edi
mov al, 1
pop esi
ret 0Ch
loc_6338d0:
mov byte ptr [ecx + 018h], 1
xor al, al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
