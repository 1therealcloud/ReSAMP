.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrix7RotateXEf:near
extern _ZN7CMatrix7RotateYEf:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _eh_handler_68a8e0:near
extern sub_411a80:near
extern sub_5fddb0:near
public sub_68a8e0
public loc_68a93e
public loc_68a940
.text segment byte public use32 'CODE'
sub_68a8e0:
push -1
push offset _eh_handler_68a8e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 098h
push ebx
push esi
push edi
mov edi, dword ptr [esp + 0B4h]
mov esi, ecx
mov eax, dword ptr [esi + 030h]
mov ecx, dword ptr [esi + 02Ch]
xor ebx, ebx
push ebx
lea edx, [esp + 010h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [edi + 048Ch]
push edx
mov dword ptr [esp + 018h], ecx
push eax
lea ecx, [edi + 050Ch]
call near ptr sub_5fddb0
mov eax, dword ptr [edi + 018h]
cmp eax, ebx
je short loc_68a93e
mov eax, dword ptr [eax + 4]
add eax, 010h
jmp short loc_68a940
loc_68a93e:
xor eax, eax
loc_68a940:
push ebx
push eax
lea ecx, [esp + 064h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
mov dword ptr [esp + 0ACh], ebx
mov dword ptr [esp + 054h], ebx
mov dword ptr [esp + 058h], ebx
push ebx
push ebx
push ebx
lea ecx, [esp + 020h]
mov byte ptr [esp + 0B8h], 1
call near ptr _ZN7CMatrix12SetTranslateEfff
mov ecx, dword ptr [esi + 028h]
push ecx
lea ecx, [esp + 018h]
call near ptr _ZN7CMatrix7RotateYEf
mov edx, dword ptr [esi + 024h]
push edx
lea ecx, [esp + 018h]
call near ptr _ZN7CMatrix7RotateXEf
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 060h]
call near ptr sub_411a80
lea ecx, [esp + 05Ch]
call near ptr _ZNK7CMatrix8UpdateRWEv
mov ecx, edi
call near ptr _ZN7CEntity13UpdateRwFrameEv
lea ecx, [esp + 014h]
mov byte ptr [esp + 0ACh], bl
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 05Ch]
mov dword ptr [esp + 0ACh], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 0A4h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0A4h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
