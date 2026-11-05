.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CTaskManager15GetSimplestTaskEP5CTask
public loc_681980
public loc_681990
.text segment byte public use32 'CODE'
_ZN12CTaskManager15GetSimplestTaskEP5CTask:
mov ecx, dword ptr [esp + 4]
xor eax, eax
test ecx, ecx
je short loc_681990
push esi
jmp short loc_681980
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_681980:
mov eax, dword ptr [ecx]
mov esi, ecx
call dword ptr [eax + 8]
mov ecx, eax
test ecx, ecx
jne short loc_681980
mov eax, esi
pop esi
loc_681990:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
