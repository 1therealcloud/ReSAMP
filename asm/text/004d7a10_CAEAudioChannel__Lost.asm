.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__Sleep@4:byte
public CAEAudioChannel__Lost
public loc_4d7a20
public loc_4d7a34
.text segment byte public use32 'CODE'
CAEAudioChannel__Lost:
push esi
push edi
mov edi, dword ptr ds:[__imp__Sleep@4]
mov esi, ecx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4d7a20:
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 050h]
cmp eax, 088780096h
jne short loc_4d7a34
push 0Ah
call edi
loc_4d7a34:
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 050h]
cmp eax, 088780096h
je short loc_4d7a20
pop edi
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
