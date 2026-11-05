.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexJump__createJumpSubtask:near
public ?createNextSubTask@CTaskComplexJump@@UAEPAVCTask@@PAVCPed@@@Z
public loc_67fc36
public loc_67fc66
public loc_67fc8b
public loc_67fca3
public loc_67fcc6
public loc_67fcd7
public loc_67fcde
public loc_67fcf4
public loc_67fd03
.text segment byte public use32 'CODE'
?createNextSubTask@CTaskComplexJump@@UAEPAVCTask@@PAVCPed@@@Z:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0FEh
jg near ptr loc_67fcd7
je near ptr loc_67fca3
sub eax, 0D2h
je short loc_67fc36
sub eax, 01Eh
je near ptr loc_67fcde
mov eax, edi
pop edi
pop esi
ret 4
loc_67fc36:
mov eax, dword ptr [esi + 8]
mov cl, byte ptr [eax + 023h]
test cl, cl
je near ptr loc_67fcde
mov cl, byte ptr [eax + 021h]
test cl, cl
je short loc_67fc66
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax + 046Ch]
push eax
or edx, 0400h
push 01F4h
jmp near ptr loc_67fcf4
loc_67fc66:
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
je short loc_67fc8b
cmp dword ptr [esi + 0Ch], -1
je short loc_67fc8b
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax + 046Ch]
push eax
or edx, 0200h
push 0FEh
jmp short loc_67fcf4
loc_67fc8b:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax + 046Ch]
push eax
or edx, 0200h
push 0F0h
jmp short loc_67fcf4
loc_67fca3:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
test ch, 2
push eax
mov ecx, esi
je short loc_67fcc6
push 0F0h
call near ptr CTaskComplexJump__createJumpSubtask
mov edi, eax
pop edi
pop esi
ret 4
loc_67fcc6:
push 0516h
call near ptr CTaskComplexJump__createJumpSubtask
mov edi, eax
pop edi
pop esi
ret 4
loc_67fcd7:
cmp eax, 01F4h
jne short loc_67fd03
loc_67fcde:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax + 046Ch]
push eax
and edx, 0FFFFFBFFh
push 0516h
loc_67fcf4:
mov ecx, esi
mov dword ptr [eax + 046Ch], edx
call near ptr CTaskComplexJump__createJumpSubtask
mov edi, eax
loc_67fd03:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
