.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern dwClumpAnimExtOffset:byte
extern sub_4cf100:near
extern sub_4d6c00:near
public _gtaHAnimDestruct
public loc_4d6148
.text segment byte public use32 'CODE'
_gtaHAnimDestruct:
mov eax, dword ptr ds:[dwClumpAnimExtOffset]
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [eax + esi*1]
test edi, edi
je short loc_4d6148
push esi
call near ptr sub_4d6c00
add esp, 4
mov ecx, edi
call near ptr sub_4cf100
push edi
call near ptr _ZdlPv
mov ecx, dword ptr ds:[dwClumpAnimExtOffset]
add esp, 4
mov dword ptr [ecx + esi*1], 0
loc_4d6148:
pop edi
mov eax, esi
pop esi
ret
db 090h,090h,090h
.text ends
end
