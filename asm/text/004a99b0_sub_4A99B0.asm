.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern __vector_destructor:near
extern j_nullsub_19_0:near
public _sub_4A99B0
public loc_4a99e0
public loc_4a99e8
public loc_4a99fd
.text segment byte public use32 'CODE'
_sub_4A99B0:
push ebx
mov bl, byte ptr [esp + 8]
test bl, 2
push esi
mov esi, ecx
je short loc_4a99e8
mov eax, dword ptr [esi - 4]
push edi
push offset j_nullsub_19_0
lea edi, [esi - 4]
push eax
push 03Ch
push esi
call near ptr __vector_destructor
test bl, 1
je short loc_4a99e0
push edi
call near ptr _ZdlPv
add esp, 4
loc_4a99e0:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
loc_4a99e8:
mov ecx, esi
call near ptr j_nullsub_19_0
test bl, 1
je short loc_4a99fd
push esi
call near ptr _ZdlPv
add esp, 4
loc_4a99fd:
mov eax, esi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
