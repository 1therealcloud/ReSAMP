.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
public ?makeAbortable@CTaskComplexEvasiveDiveAndGetUp@@UAE_NPAVCPed@@IPAVCEvent@@@Z
public loc_6537de
.text segment byte public use32 'CODE'
?makeAbortable@CTaskComplexEvasiveDiveAndGetUp@@UAE_NPAVCPed@@IPAVCEvent@@@Z:
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 014h]
push edx
push edi
push esi
call dword ptr [eax + 018h]
mov bl, al
test bl, bl
je short loc_6537de
cmp edi, 2
jne short loc_6537de
mov eax, dword ptr [esi + 018h]
push 07Fh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_6537de
mov dword ptr [eax + 01Ch], 0C47A0000h
loc_6537de:
pop edi
pop esi
mov al, bl
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
