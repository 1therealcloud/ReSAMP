.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK12CTaskManager15GetSimplestTaskEi
public loc_681a10
public loc_681a20
.text segment byte public use32 'CODE'
_ZNK12CTaskManager15GetSimplestTaskEi:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + eax*4]
xor eax, eax
test ecx, ecx
je short loc_681a20
push esi
mov edi, edi
loc_681a10:
mov edx, dword ptr [ecx]
mov esi, ecx
call dword ptr [edx + 8]
mov ecx, eax
test ecx, ecx
jne short loc_681a10
mov eax, esi
pop esi
loc_681a20:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
