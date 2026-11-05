.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAnimBlendAssocGroupD2Ev:near
extern _ZdlPv:near
extern __vector_destructor:near
public _sub_4D38E0
public loc_4d3910
public loc_4d3918
public loc_4d392d
.text segment byte public use32 'CODE'
_sub_4D38E0:
push ebx
mov bl, byte ptr [esp + 8]
test bl, 2
push esi
mov esi, ecx
je short loc_4d3918
mov eax, dword ptr [esi - 4]
push edi
push offset _ZN20CAnimBlendAssocGroupD2Ev
lea edi, [esi - 4]
push eax
push 014h
push esi
call near ptr __vector_destructor
test bl, 1
je short loc_4d3910
push edi
call near ptr _ZdlPv
add esp, 4
loc_4d3910:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
loc_4d3918:
mov ecx, esi
call near ptr _ZN20CAnimBlendAssocGroupD2Ev
test bl, 1
je short loc_4d392d
push esi
call near ptr _ZdlPv
add esp, 4
loc_4d392d:
mov eax, esi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
