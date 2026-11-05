.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9259c:byte
public __rpTieDestroy
public loc_75003b
.text segment byte public use32 'CODE'
__rpTieDestroy:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_75003b
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_75003b
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [eax + 0Ch]
push eax
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 010h]
mov dword ptr [ecx + 4], edx
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9259c]
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0148h]
add esp, 8
loc_75003b:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
