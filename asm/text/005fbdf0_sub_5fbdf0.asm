.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed:near
extern sub_5fa130:near
extern sub_5fb590:near
public sub_5fbdf0
public loc_5fbe34
public loc_5fbe4b
public loc_5fbe60
.text segment byte public use32 'CODE'
sub_5fbdf0:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 014h]
xor eax, eax
test ecx, ecx
je short loc_5fbe60
mov dl, byte ptr [ecx + 036h]
and dl, 7
cmp dl, 3
jne short loc_5fbe60
movsx edx, word ptr [esi + 0Eh]
sub edx, 05DEh
je short loc_5fbe4b
sub edx, 3
je short loc_5fbe34
sub edx, 5
jne short loc_5fbe60
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
push eax
push ecx
push esi
call near ptr _ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed
add esp, 0Ch
pop esi
ret
loc_5fbe34:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
push 0
push edx
push ecx
push eax
call near ptr sub_5fa130
add esp, 010h
pop esi
ret
loc_5fbe4b:
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 0Ch]
push 0
push edx
push ecx
push eax
call near ptr sub_5fb590
add esp, 010h
loc_5fbe60:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
