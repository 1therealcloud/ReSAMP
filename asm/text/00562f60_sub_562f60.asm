.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_562300:near
extern sub_562b00:near
public sub_562f60
public loc_562f78
public loc_562f97
public loc_562f9b
public loc_562fa2
.text segment byte public use32 'CODE'
sub_562f60:
push ebx
mov bl, byte ptr [esp + 0Ch]
test bl, bl
je short loc_562f97
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov edi, dword ptr [esp + 020h]
loc_562f78:
cmp byte ptr [edi], bl
jb short loc_562f9b
push esi
push ebp
call near ptr sub_562b00
add esp, 8
test eax, eax
je short loc_562fa2
push edi
push esi
push eax
call near ptr sub_562300
add esp, 0Ch
jmp short loc_562f78
loc_562f97:
xor al, al
pop ebx
ret
loc_562f9b:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret
loc_562fa2:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
