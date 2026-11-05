.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN9CPhysical11SkipPhysicsEv:near
extern _ZN9CPhysical14CheckCollisionEv:near
extern _eh_handler_6b6620:near
extern sub_542dd0:near
extern sub_542e20:near
extern unk_871284:byte
public _ZN5CBike28ProcessControlCollisionCheckEb
public loc_6b66b0
public loc_6b66e2
public loc_6b6705
.text segment byte public use32 'CODE'
_ZN5CBike28ProcessControlCollisionCheckEb:
push -1
push offset _eh_handler_6b6620
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 048h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
push edi
push eax
lea ecx, [esp + 010h]
call near ptr _ZN7CMatrixC2ERKS_
mov edx, dword ptr [esi + 01Ch]
and edx, 0FFFFFFEFh
xor ebx, ebx
mov ecx, esi
mov dword ptr [esp + 05Ch], ebx
mov dword ptr [esi + 01Ch], edx
call near ptr _ZN9CPhysical11SkipPhysicsEv
mov ecx, dword ptr [esi + 040h]
mov eax, dword ptr ds:[unk_871284]
and ecx, 0FFFF6FFFh
mov dword ptr [esi + 040h], ecx
mov dword ptr [esi + 0D4h], ebx
mov dword ptr [esi + 0710h], eax
mov dword ptr [esi + 0714h], eax
mov dword ptr [esi + 0718h], eax
mov dword ptr [esi + 071Ch], eax
cmp byte ptr [esp + 064h], bl
mov ecx, esi
je short loc_6b66e2
call near ptr sub_542dd0
mov ecx, esi
call near ptr sub_542e20
mov ecx, esi
xor edi, edi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
je short loc_6b6705
loc_6b66b0:
mov cx, di
inc edi
cmp cx, 5
jae short loc_6b6705
mov ecx, dword ptr [esi + 014h]
lea edx, [esp + 0Ch]
push edx
call near ptr _ZN7CMatrixaSERKS_
mov ecx, esi
call near ptr sub_542dd0
mov ecx, esi
call near ptr sub_542e20
mov ecx, esi
call near ptr _ZN9CPhysical14CheckCollisionEv
test al, al
jne short loc_6b66b0
jmp short loc_6b6705
loc_6b66e2:
mov edi, dword ptr [esi + 01Ch]
mov bl, byte ptr [esi + 01Ch]
and edi, 0FFFFFFFEh
and bl, 1
mov dword ptr [esi + 01Ch], edi
call near ptr _ZN9CPhysical14CheckCollisionEv
mov edx, dword ptr [esi + 01Ch]
xor ebx, edx
and ebx, 1
mov eax, edx
xor eax, ebx
mov dword ptr [esi + 01Ch], eax
loc_6b6705:
mov eax, dword ptr [esi + 01Ch]
and eax, 0FFFFFFEFh
or eax, 020h
lea ecx, [esp + 0Ch]
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esp + 05Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 054h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 054h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
