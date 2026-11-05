.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedAcquaintance__destructor:near
extern _ZdaPv:near
extern _ZdlPv:near
extern __vector_destructor:near
public _sub_608A90
public loc_608ac0
public loc_608ac8
public loc_608ad6
.text segment byte public use32 'CODE'
_sub_608A90:
push ebx
mov bl, byte ptr [esp + 8]
test bl, 2
push esi
mov esi, ecx
je short loc_608ac8
mov eax, dword ptr [esi - 4]
push edi
push offset CPedAcquaintance__destructor
lea edi, [esi - 4]
push eax
push 014h
push esi
call near ptr __vector_destructor
test bl, 1
je short loc_608ac0
push edi
call near ptr _ZdaPv
add esp, 4
loc_608ac0:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
loc_608ac8:
test bl, 1
je short loc_608ad6
push esi
call near ptr _ZdlPv
add esp, 4
loc_608ad6:
mov eax, esi
pop esi
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
