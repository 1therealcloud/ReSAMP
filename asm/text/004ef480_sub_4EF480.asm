.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern __vector_destructor:near
extern nullsub_23:near
public _sub_4EF480
public loc_4ef4b0
public loc_4ef4b8
public loc_4ef4c6
.text segment byte public use32 'CODE'
_sub_4EF480:
push ebx
mov bl, byte ptr [esp + 8]
test bl, 2
push esi
mov esi, ecx
je short loc_4ef4b8
mov eax, dword ptr [esi - 4]
push edi
push offset nullsub_23
lea edi, [esi - 4]
push eax
push 2
push esi
call near ptr __vector_destructor
test bl, 1
je short loc_4ef4b0
push edi
call near ptr _ZdlPv
add esp, 4
loc_4ef4b0:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
loc_4ef4b8:
test bl, 1
je short loc_4ef4c6
push esi
call near ptr _ZdlPv
add esp, 4
loc_4ef4c6:
mov eax, esi
pop esi
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
