.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
extern aOutOfMemory:byte
extern aOutOfMemory_0:byte
extern sub_7d34f0:near
public sub_7debd0
public loc_7dec07
public loc_7dec0c
public loc_7dec2d
.text segment byte public use32 'CODE'
sub_7debd0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
test edi, edi
je short loc_7dec2d
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je short loc_7dec2d
mov eax, dword ptr [edi + 01ECh]
push ecx
test eax, eax
je short loc_7dec0c
push edi
call eax
mov esi, eax
add esp, 8
test esi, esi
jne short loc_7dec07
push offset aOutOfMemory
push edi
call near ptr sub_7d34f0
add esp, 8
loc_7dec07:
mov eax, esi
pop edi
pop esi
ret
loc_7dec0c:
call near ptr _malloc
mov esi, eax
add esp, 4
test esi, esi
jne short loc_7dec07
push offset aOutOfMemory_0
push edi
call near ptr sub_7d34f0
add esp, 8
mov eax, esi
pop edi
pop esi
ret
loc_7dec2d:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
