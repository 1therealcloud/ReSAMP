.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CHud22GetRidOfAllHudMessagesEh:near
extern _ZN9CMessages13ClearMessagesEh:near
extern unk_c1a58c:byte
public _ZN9CMessages31ClearAllMessagesDisplayedByGameEh
public loc_69ede0
.text segment byte public use32 'CODE'
_ZN9CMessages31ClearAllMessagesDisplayedByGameEh:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN9CMessages13ClearMessagesEh
add esp, 4
mov eax, offset unk_c1a58c
mov ecx, 014h
xor edx, edx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69ede0:
mov dword ptr [eax - 01Ch], edx
mov dword ptr [eax], edx
add eax, 020h
dec ecx
jne short loc_69ede0
push esi
call near ptr _ZN4CHud22GetRidOfAllHudMessagesEh
add esp, 4
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
