.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CAEStreamingChannel__RemoveFX
public loc_4f1c38
public loc_4f1c5a
.text segment byte public use32 'CODE'
CAEStreamingChannel__RemoveFX:
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 05Ch]
xor bl, bl
test al, 1
je short loc_4f1c38
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
mov bl, 1
loc_4f1c38:
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax]
push 0
push 0
push 0
push eax
call dword ptr [edx + 054h]
test bl, bl
je short loc_4f1c5a
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push 1
push 0
push 0
push eax
call dword ptr [ecx + 030h]
loc_4f1c5a:
mov byte ptr [esi + 065h], 0
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
