.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_5636A0:near
public _sub_564420
public loc_56445c
public loc_56447e
public loc_5644a3
public loc_5644c8
public loc_5644ea
public loc_5644ee
.text segment byte public use32 'CODE'
_sub_564420:
push ecx
mov al, byte ptr [esp + 018h]
test al, al
push ebx
mov ebx, dword ptr [esp + 030h]
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
mov esi, dword ptr [esp + 03Ch]
push edi
mov edi, dword ptr [esp + 024h]
mov byte ptr [esp + 013h], 0
je short loc_56445c
mov eax, dword ptr [esp + 018h]
push esi
push ebx
push edi
push ebp
push eax
call near ptr _sub_5636A0
add esp, 014h
test al, al
je short loc_56445c
mov byte ptr [esp + 013h], 1
loc_56445c:
mov al, byte ptr [esp + 02Ch]
test al, al
je short loc_56447e
mov ecx, dword ptr [esp + 01Ch]
push esi
push ebx
push edi
push ebp
push ecx
call near ptr _sub_5636A0
add esp, 014h
test al, al
je short loc_56447e
mov byte ptr [esp + 013h], 1
loc_56447e:
mov al, byte ptr [esp + 030h]
test al, al
je short loc_5644a3
mov edx, dword ptr [esp + 01Ch]
push esi
push ebx
push edi
add edx, 4
push ebp
push edx
call near ptr _sub_5636A0
add esp, 014h
test al, al
je short loc_5644a3
mov byte ptr [esp + 013h], 1
loc_5644a3:
mov al, byte ptr [esp + 034h]
test al, al
je short loc_5644c8
mov eax, dword ptr [esp + 01Ch]
push esi
push ebx
push edi
add eax, 8
push ebp
push eax
call near ptr _sub_5636A0
add esp, 014h
test al, al
je short loc_5644c8
mov byte ptr [esp + 013h], 1
loc_5644c8:
mov al, byte ptr [esp + 038h]
test al, al
je short loc_5644ea
mov ecx, dword ptr [esp + 018h]
push esi
push ebx
push edi
add ecx, 4
push ebp
push ecx
call near ptr _sub_5636A0
add esp, 014h
test al, al
mov al, 1
jne short loc_5644ee
loc_5644ea:
mov al, byte ptr [esp + 013h]
loc_5644ee:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
