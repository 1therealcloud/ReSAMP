.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4BC550
public loc_4bc560
public loc_4bc574
.text segment byte public use32 'CODE'
dummy_4BC550:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_4bc560
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4bc560:
mov ecx, dword ptr [esi + 4]
test ecx, ecx
mov dword ptr [esi + 8], 0
je short loc_4bc574
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4bc574:
mov dword ptr [esi + 4], 0
pop esi
ret
db 090h,090h,090h
.text ends
end
