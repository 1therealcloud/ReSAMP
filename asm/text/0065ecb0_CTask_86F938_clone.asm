.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86F938__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_65ecb0:near
public CTask_86F938_clone
public loc_65ed17
public loc_65ed19
.text segment byte public use32 'CODE'
CTask_86F938_clone:
push -1
push offset _eh_handler_65ecb0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push edi
push 04Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_65ed17
mov ecx, dword ptr [esi + 038h]
push ecx
sub esp, 0Ch
mov ecx, esp
lea edx, [esi + 020h]
mov edi, dword ptr [edx]
mov dword ptr [ecx], edi
mov edi, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 4], edi
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esi + 010h]
xor ecx, ecx
mov cl, byte ptr [esi + 03Ch]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86F938__constructor
jmp short loc_65ed19
loc_65ed17:
xor eax, eax
loc_65ed19:
mov cl, byte ptr [eax + 03Dh]
mov dl, byte ptr [esi + 03Dh]
xor dl, cl
and dl, 4
xor cl, dl
mov byte ptr [eax + 03Dh], cl
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
