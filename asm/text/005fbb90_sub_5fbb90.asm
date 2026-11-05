.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed:near
extern sub_5f7a00:near
extern sub_5f9bd0:near
extern sub_5f9d50:near
extern sub_5fa130:near
extern sub_5fb590:near
public sub_5fbb90
public loc_5fbbb2
public loc_5fbbc4
public loc_5fbbcb
public loc_5fbbe4
public loc_5fbbfa
public loc_5fbc10
public loc_5fbc2b
public loc_5fbc3c
public loc_5fbc41
public loc_5fbc57
public loc_5fbc6b
public loc_5fbc7c
public loc_5fbc9c
.text segment byte public use32 'CODE'
sub_5fbb90:
push ebx
mov ebx, dword ptr [esp + 8]
mov ecx, dword ptr [ebx + 014h]
push ebp
movsx ebp, word ptr [ebx + 0Eh]
push esi
xor eax, eax
test ecx, ecx
push edi
db 0Fh,084h,093h,00h,00h,00h ; je 0x5fbc3c
mov edx, dword ptr [esp + 018h]
xor esi, esi
lea edi, [edx + 0Ch]
loc_5fbbb2:
cmp dword ptr [edi], ecx
je short loc_5fbbc4
inc esi
add edi, 4
cmp esi, 7
jl short loc_5fbbb2
cmp dword ptr [edx + 028h], ecx
jne short loc_5fbbcb
loc_5fbbc4:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
loc_5fbbcb:
lea esi, [ebp - 05DEh]
cmp esi, 0Fh
db 077h,066h ; ja 0x5fbc3c
db 0Fh,0B6h,0B6h ; movzx esi, byte ptr [esi + 0x5fbc9c]
dd offset loc_5fbc9c
db 0FFh,024h,0B5h ; jmp dword ptr [esi*4 + 0x5fbc7c]
dd offset loc_5fbc7c
loc_5fbbe4:
mov eax, dword ptr [esp + 01Ch]
push 0
push eax
push ecx
push edx
call near ptr sub_5fb590
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
ret
loc_5fbbfa:
mov eax, dword ptr [esp + 01Ch]
push 0
push eax
push ecx
push edx
call near ptr sub_5fa130
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
ret
loc_5fbc10:
mov eax, dword ptr [esp + 01Ch]
push 0
push 05F5E0FFh
push eax
push ecx
push edx
call near ptr sub_5f9bd0
add esp, 014h
pop edi
pop esi
pop ebp
pop ebx
ret
loc_5fbc2b:
mov eax, dword ptr [esp + 01Ch]
push 1
push eax
push ecx
push edx
call near ptr sub_5f9d50
add esp, 010h
loc_5fbc3c:
pop edi
pop esi
pop ebp
pop ebx
ret
loc_5fbc41:
mov eax, dword ptr [esp + 01Ch]
push 0
push eax
push ecx
push edx
call near ptr sub_5f9d50
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
ret
loc_5fbc57:
mov ecx, dword ptr [esp + 01Ch]
push ecx
push edx
push ebx
call near ptr _ZN18CGroupEventHandler22ComputeMemberResponsesERK6CEventP9CPedGroupP4CPed
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
ret
loc_5fbc6b:
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr [esp + 8], ecx
mov dword ptr [esp + 4], edx
jmp near ptr sub_5f7a00
loc_5fbc7c:
dd offset loc_5fbbe4
dd offset loc_5fbc10
dd offset loc_5fbbfa
dd offset loc_5fbc2b
dd offset loc_5fbc57
dd offset loc_5fbc6b
dd offset loc_5fbc41
dd offset loc_5fbc3c
loc_5fbc9c:
db 00h,07h,01h,02h,07h,07h,07h,03h,04h,07h,07h,07h,07h,07h,05h,06h
db 090h,090h,090h,090h
.text ends
end
