.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_564970:near
public sub_568ad0
public loc_568afc
public loc_568b1a
public loc_568b21
public loc_568b3d
public loc_568b5c
public loc_568b78
.text segment byte public use32 'CODE'
sub_568ad0:
mov al, byte ptr [esp + 010h]
test al, al
push ebp
mov ebp, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esp + 030h]
je short loc_568afc
push 0
push edi
push esi
push ebp
call near ptr sub_564970
add esp, 010h
test al, al
jne short loc_568afc
pop edi
pop esi
pop ebp
ret
loc_568afc:
mov al, byte ptr [esp + 020h]
test al, al
push ebx
mov ebx, dword ptr [esp + 018h]
je short loc_568b21
push 0
push edi
push esi
push ebx
call near ptr sub_564970
add esp, 010h
test al, al
jne short loc_568b21
loc_568b1a:
pop ebx
pop edi
pop esi
xor al, al
pop ebp
ret
loc_568b21:
mov al, byte ptr [esp + 028h]
test al, al
je short loc_568b3d
push 0
push edi
lea eax, [ebx + 4]
push esi
push eax
call near ptr sub_564970
add esp, 010h
test al, al
je short loc_568b1a
loc_568b3d:
mov al, byte ptr [esp + 02Ch]
test al, al
je short loc_568b5c
mov ecx, dword ptr [esp + 038h]
push ecx
push edi
push esi
add ebx, 8
push ebx
call near ptr sub_564970
add esp, 010h
test al, al
je short loc_568b1a
loc_568b5c:
mov al, byte ptr [esp + 030h]
test al, al
je short loc_568b78
push 0
push edi
push esi
add ebp, 4
push ebp
call near ptr sub_564970
add esp, 010h
test al, al
je short loc_568b1a
loc_568b78:
pop ebx
pop edi
pop esi
mov al, 1
pop ebp
ret
db 090h
.text ends
end
