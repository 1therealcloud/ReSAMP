.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
extern aOutOfMemory_0:byte
extern sub_7d34f0:near
public sub_7dec40
public loc_7dec66
.text segment byte public use32 'CODE'
sub_7dec40:
mov eax, dword ptr [esp + 8]
push esi
push eax
call near ptr _malloc
mov esi, eax
add esp, 4
test esi, esi
jne short loc_7dec66
mov ecx, dword ptr [esp + 8]
push offset aOutOfMemory_0
push ecx
call near ptr sub_7d34f0
add esp, 8
loc_7dec66:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
