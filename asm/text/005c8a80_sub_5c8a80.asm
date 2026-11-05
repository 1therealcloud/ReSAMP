.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22jpeg_resync_to_restartP22jpeg_decompress_structi:near
extern nullsub_96:near
extern sub_5c89a0:near
extern sub_5c89b0:near
extern sub_5c8a30:near
public sub_5c8a80
public loc_5c8ab0
.text segment byte public use32 'CODE'
sub_5c8a80:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 018h]
test eax, eax
jne short loc_5c8ab0
mov eax, dword ptr [esi + 4]
push edi
push 028h
push 0
push esi
call dword ptr [eax]
mov ecx, dword ptr [esi + 4]
push 01000h
mov edi, eax
push 0
push esi
mov dword ptr [esi + 018h], edi
call dword ptr [ecx]
add esp, 018h
mov dword ptr [edi + 020h], eax
pop edi
loc_5c8ab0:
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 8], offset sub_5c89a0
mov dword ptr [eax + 0Ch], offset sub_5c89b0
mov dword ptr [eax + 010h], offset sub_5c8a30
mov dword ptr [eax + 014h], offset _Z22jpeg_resync_to_restartP22jpeg_decompress_structi
mov dword ptr [eax + 018h], offset nullsub_96
mov dword ptr [eax + 01Ch], edx
mov dword ptr [eax + 4], 0
mov dword ptr [eax], 0
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
