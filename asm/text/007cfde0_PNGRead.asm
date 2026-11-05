.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern sub_7d34f0:near
public PNGRead
public loc_7cfdf4
.text segment byte public use32 'CODE'
PNGRead:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 054h]
test eax, eax
je short loc_7cfdf4
mov dword ptr [esp + 4], eax
jmp near ptr _Z12RwStreamReadP8RwStreamPvj
loc_7cfdf4:
push 0
push ecx
call near ptr sub_7d34f0
add esp, 8
ret
.text ends
end
