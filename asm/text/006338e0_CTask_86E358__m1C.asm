.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86E358__m1C
public loc_6338ec
public loc_633900
public loc_63391c
public loc_633924
public loc_633926
.text segment byte public use32 'CODE'
CTask_86E358__m1C:
mov al, byte ptr [ecx + 018h]
test al, al
je short loc_6338ec
mov al, 1
ret 4
loc_6338ec:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov bl, 1
lea esi, [ecx + 8]
mov edi, 4
mov edi, edi
loc_633900:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_633926
mov eax, dword ptr [ecx]
push ebp
call dword ptr [eax + 01Ch]
test al, al
je short loc_633924
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_63391c
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_63391c:
mov dword ptr [esi], 0
jmp short loc_633926
loc_633924:
xor bl, bl
loc_633926:
add esi, 4
dec edi
jne short loc_633900
pop edi
pop esi
test bl, bl
pop ebp
setne al
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
