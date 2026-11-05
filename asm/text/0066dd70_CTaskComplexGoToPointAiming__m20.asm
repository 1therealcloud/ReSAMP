.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6688d0:near
public CTaskComplexGoToPointAiming__m20
public loc_66dd8a
public loc_66dd9b
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAiming__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 0387h
je short loc_66dd8a
sub eax, 075h
jne short loc_66dd9b
loc_66dd8a:
push 0516h
mov ecx, esi
call near ptr sub_6688d0
pop edi
pop esi
ret 4
loc_66dd9b:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
