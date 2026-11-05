.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed7IsAliveEv:near
public dummy_4AF100
public loc_4af11d
.text segment byte public use32 'CODE'
dummy_4AF100:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_4af11d
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_4af11d
mov al, 1
pop esi
ret 4
loc_4af11d:
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
