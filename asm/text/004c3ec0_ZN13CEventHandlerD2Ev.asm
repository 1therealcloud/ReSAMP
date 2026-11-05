.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN13CEventHandlerD2Ev
public loc_4c3ed0
public loc_4c3ee4
public loc_4c3eff
.text segment byte public use32 'CODE'
_ZN13CEventHandlerD2Ev:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_4c3ed0
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4c3ed0:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
mov dword ptr [esi + 0Ch], 0
je short loc_4c3ee4
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4c3ee4:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov dword ptr [esi + 8], 0
je short loc_4c3eff
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi + 010h], 0
loc_4c3eff:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
