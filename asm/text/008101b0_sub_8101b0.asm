.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwResHeapAlloc:near
public sub_8101b0
public loc_8101e2
.text segment byte public use32 'CODE'
sub_8101b0:
push esi
mov esi, dword ptr [esp + 0Ch]
imul esi, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 8]
push esi
push eax
call near ptr __rwResHeapAlloc
mov edx, eax
add esp, 8
test edx, edx
je short loc_8101e2
mov ecx, esi
push edi
xor eax, eax
mov edi, edx
shr ecx, 2
rep stosd
mov ecx, esi
and ecx, 3
rep stosb
pop edi
loc_8101e2:
mov eax, edx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
