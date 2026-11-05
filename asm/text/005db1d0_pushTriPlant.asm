.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CGrassRenderer___triPlantBuffer:byte
extern _ZN17CPPTriPlantBuffer5FlushEv:near
extern unk_c02dec:byte
extern unk_c0396c:byte
public pushTriPlant_
public loc_5db1f0
public loc_5db205
public loc_5db245
.text segment byte public use32 'CODE'
pushTriPlant_:
mov eax, dword ptr ds:[unk_c0396c]
push ebx
mov ebx, dword ptr [esp + 0Ch]
cmp eax, ebx
push esi
push edi
je short loc_5db1f0
mov ecx, offset CGrassRenderer___triPlantBuffer
call near ptr _ZN17CPPTriPlantBuffer5FlushEv
mov dword ptr ds:[unk_c0396c], ebx
loc_5db1f0:
mov eax, dword ptr ds:[CGrassRenderer___triPlantBuffer]
inc eax
cmp eax, 020h
jle short loc_5db205
mov ecx, offset CGrassRenderer___triPlantBuffer
call near ptr _ZN17CPPTriPlantBuffer5FlushEv
loc_5db205:
mov edi, dword ptr ds:[CGrassRenderer___triPlantBuffer]
mov esi, dword ptr [esp + 010h]
imul edi, edi, 05Ch
add edi, offset unk_c02dec
mov ecx, 017h
rep movsd
mov eax, dword ptr ds:[unk_c0396c]
pop edi
pop esi
cmp eax, ebx
pop ebx
jne short loc_5db245
mov eax, dword ptr ds:[CGrassRenderer___triPlantBuffer]
inc eax
cmp eax, 020h
mov dword ptr ds:[CGrassRenderer___triPlantBuffer], eax
jl short loc_5db245
mov ecx, offset CGrassRenderer___triPlantBuffer
jmp near ptr _ZN17CPPTriPlantBuffer5FlushEv
loc_5db245:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
