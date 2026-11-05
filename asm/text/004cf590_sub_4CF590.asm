.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CAnimBlendSequenceD2Ev:near
extern _ZdlPv:near
extern __vector_destructor:near
public _sub_4CF590
public loc_4cf5c0
public loc_4cf5c8
public loc_4cf5dd
.text segment byte public use32 'CODE'
_sub_4CF590:
push ebx
mov bl, byte ptr [esp + 8]
test bl, 2
push esi
mov esi, ecx
je short loc_4cf5c8
mov eax, dword ptr [esi - 4]
push edi
push offset _ZN18CAnimBlendSequenceD2Ev
lea edi, [esi - 4]
push eax
push 0Ch
push esi
call near ptr __vector_destructor
test bl, 1
je short loc_4cf5c0
push edi
call near ptr _ZdlPv
add esp, 4
loc_4cf5c0:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
loc_4cf5c8:
mov ecx, esi
call near ptr _ZN18CAnimBlendSequenceD2Ev
test bl, 1
je short loc_4cf5dd
push esi
call near ptr _ZdlPv
add esp, 4
loc_4cf5dd:
mov eax, esi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
