.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESoundD2Ev:near
extern _eh_handler_4e2a90:near
extern sub_4f28a0:near
extern sub_4f29a0:near
extern sub_4f2cb0:near
public sub_4e2a90
public loc_4e2aff
public loc_4e2b02
public loc_4e2b3c
public loc_4e2b4e
public loc_4e2b51
public loc_4e2b81
.text segment byte public use32 'CODE'
sub_4e2a90:
push -1
push offset _eh_handler_4e2a90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 074h
push esi
push edi
mov esi, ecx
mov dword ptr [esp + 010h], 0
mov ax, word ptr [esi + 0130h]
test ax, ax
mov dword ptr [esp + 084h], 0
jne short loc_4e2b3c
push -1
push -1
push 03E8h
push 0C8h
push esi
push 014h
push 013h
lea edi, [esi + 0A8h]
push 5
mov ecx, edi
call near ptr sub_4f28a0
mov esi, dword ptr [esi + 094h]
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4e2aff
add eax, 030h
jmp short loc_4e2b02
loc_4e2aff:
lea eax, [esi + 4]
loc_4e2b02:
mov ecx, dword ptr [esp + 090h]
mov edx, dword ptr [esp + 08Ch]
push 0
push 03F800000h
push 040000000h
push ecx
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, edi
call near ptr sub_4f2cb0
jmp short loc_4e2b81
loc_4e2b3c:
mov eax, dword ptr [esi + 094h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4e2b4e
lea eax, [ecx + 030h]
jmp short loc_4e2b51
loc_4e2b4e:
add eax, 4
loc_4e2b51:
mov ecx, dword ptr [esp + 090h]
mov edx, dword ptr [esp + 08Ch]
push ecx
push edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [esi + 0A8h]
call near ptr sub_4f29a0
loc_4e2b81:
lea ecx, [esp + 8]
mov dword ptr [esp + 084h], 0FFFFFFFFh
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 07Ch]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 080h
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
