.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4e52a0:near
public CTask_8707C4__m18
public loc_682c95
public loc_682c9b
.text segment byte public use32 'CODE'
CTask_8707C4__m18:
mov edx, dword ptr [esp + 0Ch]
push esi
push edx
mov edx, dword ptr [esp + 010h]
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edx
mov edx, dword ptr [esp + 010h]
push edx
call dword ptr [eax + 018h]
test al, al
je short loc_682c9b
mov al, byte ptr [esi + 074h]
test al, al
je short loc_682c95
mov al, byte ptr [esi + 076h]
test al, al
je short loc_682c95
call near ptr sub_4e52a0
mov byte ptr [esi + 076h], 0
loc_682c95:
mov al, 1
pop esi
ret 0Ch
loc_682c9b:
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
