.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern unk_c278e4:byte
extern unk_c278e8:byte
extern unk_c278ec:byte
extern unk_c278f0:byte
public sub_6eab50
public loc_6eab66
public loc_6eab69
public loc_6eab9a
.text segment byte public use32 'CODE'
sub_6eab50:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 014h]
add esp, 4
test ecx, ecx
je short loc_6eab66
lea eax, [ecx + 030h]
jmp short loc_6eab69
loc_6eab66:
add eax, 4
loc_6eab69:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
push ebx
mov bl, byte ptr ds:[unk_c278f0]
push esi
mov esi, dword ptr [eax + 8]
mov eax, 1
db 084h,0D8h ; test al, bl
jne short loc_6eab9a
or dword ptr ds:[unk_c278f0], eax
mov dword ptr ds:[unk_c278e4], ecx
mov dword ptr ds:[unk_c278e8], edx
mov dword ptr ds:[unk_c278ec], esi
loc_6eab9a:
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
